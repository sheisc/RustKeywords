# `unsafe`

`unsafe` marks code where the programmer, not the compiler, guarantees memory safety. An
`unsafe { }` block permits the five "unsafe superpowers": dereferencing a raw pointer, calling an
`unsafe fn` (including most foreign functions), accessing a `static mut`, implementing an
`unsafe trait`, and accessing `union` fields. `unsafe fn` declares that callers must uphold a
contract (documented under `# Safety`). Since edition 2024, the body of an `unsafe fn` is no longer
an implicit unsafe block: unsafe operations inside it need their own `unsafe { }`
(`unsafe_op_in_unsafe_fn` warns). `unsafe` also appears in `unsafe extern` and attributes such as
`#[unsafe(no_mangle)]`. It does not turn off the borrow checker or other checks. Everyday C/C++ is
effectively one big `unsafe` block.

## Syntax and semantics of the example

```rust
/// # Safety
/// `p` must be non-null, aligned, and point to `n` initialized u32s.
#[unsafe(no_mangle)]
#[inline(never)]
pub unsafe fn sum_raw(p: *const u32, n: usize) -> u32 {
    let mut total = 0;
    for i in 0..n {
        total += unsafe { *p.add(i) };
    }
    total
}
fn main() {
    let v = std::hint::black_box([1u32, 2, 3, 4]);
    let s = unsafe { sum_raw(v.as_ptr(), v.len()) };
    println!("{s}");
}
```

| Syntax | Meaning |
|---|---|
| `/// # Safety` | Doc comment (`///`, Markdown); the `# Safety` section is the convention for an unsafe fn's contract. |
| `pub unsafe fn sum_raw(..)` | Calling it requires an `unsafe` context. |
| `p: *const u32` | Raw pointer, like `const uint32_t*`: may be null/dangling, no lifetime, not borrow-checked. |
| `n: usize` | Pointer-sized unsigned integer (`size_t`). |
| `let mut total = 0;` | Mutable local; type `u32` inferred from `+=` with a `u32`. |
| `for i in 0..n { .. }` | Loop over the half-open range `[0, n)`; desugars to an iterator calling `next()` until `None`. |
| `p.add(i)` | Pointer arithmetic `p + i` (in elements), itself an unsafe method. |
| `*ptr` | Dereference; on a raw pointer only allowed inside `unsafe`. |
| `unsafe { .. }` | An expression block; its value (the `u32` read) is added to `total`. |
| `total` (last line) | Tail expression = return value. |
| `[1u32, 2, 3, 4]` | Array `[u32; 4]` (a value, like `std::array`); the `u32` suffix types the elements. |
| `v.as_ptr()`, `v.len()` | Array auto-coerces to a slice `&[u32]`; these return its data pointer and length. |
| `"{s}"` | Format string capturing the variable `s`; prints `10`. |

Shared boilerplate (see [../README.md#common-boilerplate](../README.md#common-boilerplate)):
`#[unsafe(no_mangle)]` keeps the symbol name `sum_raw` (itself an "unsafe attribute": duplicate
symbol names would be UB); `#[inline(never)]` keeps it a separate function;
`std::hint::black_box` hides values from the optimizer; `println!` prints a formatted line.

## In HIR

HIR (High-level IR) is the crate after macro expansion, name resolution and desugaring; type
checking runs on it, but the inferred types live in side tables, so `main.hir` still looks like
untyped Rust source. `unsafe fn` and the `unsafe { }` blocks are still present (the unsafety
check runs later, on THIR). The `for` loop is already desugared:

```hir
unsafe fn sum_raw(p: *const u32, n: usize)
    ->
        u32 {
    let mut total = 0;
    {
        let _t =
            match into_iter(Range { start: 0, end: n }) {
                mut iter =>
                    loop {
                        match next(&mut iter) {
                            None {} => break,
                            Some {  0: i } => {
                                total +=
                                    unsafe {
                                        *p.add(i)
                                    }; // raw pointer arithmetic + deref: no bounds check
...
    let s = unsafe { sum_raw(v.as_ptr(), v.len()) };
```

`0..n` became `Range { start: 0, end: n }`, and the loop is `match into_iter(..) { mut iter =>
loop { match next(&mut iter) { ... } } }`. `#[unsafe(no_mangle)]` is printed as `#[attr = NoMangle]`
(the `unsafe(...)` wrapper is gone), and the expanded `println!` contains a compiler-generated
`unsafe { format_arguments::new(...) }`. In MIR, below, no `unsafe` block remains.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) The unsafety check runs even
earlier, on THIR, so MIR has no `unsafe` blocks at all. The `for` loop is visible as its desugaring:
`Iterator::next`, then `discriminant` + `switchInt` on the returned `Option` (0 = `None`, 1 =
`Some`):

```mir
    bb2: {
        _8 = &mut _6;
        _7 = <std::ops::Range<usize> as Iterator>::next(copy _8) -> [return: bb3, unwind continue];
    }

    bb3: {
        _9 = discriminant(_7);
        switchInt(move _9) -> [0: bb6, 1: bb5, otherwise: bb4];
    }
...
    bb5: {
        _10 = copy ((_7 as Some).0: usize);
        _12 = std::ptr::const_ptr::<impl *const u32>::add(copy _1, copy _10) -> [return: bb7, unwind continue];
    }
```

Before the raw deref, the debug build inserted **UB checks** as `assert`s (rustc's ub-checks, on
with debug assertions): alignment, then non-null. Only then comes the actual read `copy (*_12)`:

```mir
    bb7: {
        _14 = copy _12 as *const () (PtrToPtr);
        _15 = copy _14 as usize (Transmute);
        _16 = Sub(const <u32 as std::mem::SizedTypeProperties>::ALIGN, const 1_usize);
        _17 = BitAnd(copy _15, copy _16);
        _18 = Eq(copy _17, const 0_usize);
        assert(copy _18, "misaligned pointer dereference: address must be a multiple of {} but is {}", const <u32 as std::mem::SizedTypeProperties>::ALIGN, copy _15) -> [success: bb9, unwind unreachable];
    }
...
        assert(copy _24, "null pointer dereference occurred") -> [success: bb10, unwind unreachable];
    }

    bb10: {
        _11 = copy (*_12);
        _13 = AddWithOverflow(copy _3, copy _11);
        assert(!move (_13.1: bool), "attempt to compute `{} + {}`, which would overflow", copy _3, move _11) -> [success: bb8, unwind continue];
    }
```

`_0` is the return place, `_1` = `p`, `_2` = `n`, `_3` = `total`, `_10` = `i`. `bb8` stores the
sum and `goto -> bb2` closes the loop; `bb6` (`None`) does `_0 = copy _3; return;`.

## In LLVM IR

`unsafe` adds no instructions: a raw-pointer deref is just a `getelementptr` + `load`. The MIR UB
`assert`s became `and`/`icmp` + `br` to panic blocks (O0, `@sum_raw`), and the MIR `switchInt` on
the `Option` discriminant became a `trunc` + `br`:

```llvm
  %8 = trunc nuw i64 %_9 to i1
  br i1 %8, label %bb5, label %bb6

bb5:                                              ; preds = %bb2
  %9 = getelementptr inbounds i8, ptr %_7, i64 8
  %i = load i64, ptr %9, align 8
  %_0.i = getelementptr inbounds nuw i32, ptr %p, i64 %i
  %_15 = ptrtoint ptr %_0.i to i64
  %_17 = and i64 %_15, 3
  %_18 = icmp eq i64 %_17, 0
  br i1 %_18, label %bb9, label %panic
...
bb10:                                             ; preds = %bb9
  %_11 = load i32, ptr %_0.i, align 4
```

These checks catch only misalignment and null; there is **no bounds check** against `n` - nothing
knows how big the allocation is. That is the contract `unsafe` shifts to you. At O2 the UB checks
are gone and LLVM, trusting the contract, vectorizes the loop (8 elements per iteration using two
`<4 x i32>` loads):

```llvm
define dso_local noundef i32 @sum_raw(ptr nofree noundef readonly captures(none) %p, i64 noundef %n) unnamed_addr #3 !guid !18 {
...
vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %vector.body ]
  %0 = getelementptr inbounds nuw [4 x i8], ptr %p, i64 %index
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %wide.load = load <4 x i32>, ptr %0, align 4
  %wide.load7 = load <4 x i32>, ptr %1, align 4
  %2 = add <4 x i32> %wide.load, %vec.phi
...
middle.block:                                     ; preds = %vector.body
  %bin.rdx = add <4 x i32> %3, %2
  %5 = tail call i32 @llvm.vector.reduce.add.v4i32(<4 x i32> %bin.rdx)
```

`unsafe fn` vs. a safe fn makes no difference to the signature or attributes; it is a type-system
property only.

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
