# `raw`

`&raw const place` and `&raw mut place` (stable since Rust 1.82) produce a raw pointer
`*const T` / `*mut T` to a place *without* creating an intermediate reference. `&mut x as *mut _`
first makes a `&mut`, which must be aligned, non-null and point to valid data - otherwise it is UB
even if never used. Raw borrows have no such requirement, so they are the right tool for
`#[repr(packed)]` fields, uninitialized memory, and `static mut`. Taking the pointer is safe; only
dereferencing it is `unsafe`. `raw` is a contextual keyword: only special after `&`.

## Syntax and semantics of the example

```rust
#[repr(C, packed)]
pub struct Packed { tag: u8, val: u32 }       // size 5, val at offset 1 (unaligned)

#[unsafe(no_mangle)] #[inline(never)]
pub fn bump_packed(p: &mut Packed) {
    let ptr: *mut u32 = &raw mut p.val;        // raw pointer, no &mut u32 created
    unsafe { ptr.write_unaligned(ptr.read_unaligned() + 1) };
}
fn main() {
    let mut p = Packed { tag: 7, val: std::hint::black_box(41) };
    bump_packed(&mut p);
    let c: *const u8 = &raw const p.tag;
    let (tag, val) = (unsafe { *c }, p.val);
    println!("tag = {tag}, val = {val}");
}
```

| Syntax | Meaning |
|---|---|
| `#[repr(C, packed)]` | Attribute: C field order, no padding (like `__attribute__((packed))`). Default Rust layout may reorder fields. |
| `pub struct Packed { tag: u8, val: u32 }` | Struct with named fields, private (no `pub`) but visible in this module. |
| `p: &mut Packed` | Exclusive (mutable) reference: non-null, aligned, no other alias may be used while it lives. |
| `fn bump_packed(...)` with no `->` | Returns `()` (unit, like `void`). |
| `*mut u32` / `*const u8` | Raw pointers, like C `uint32_t *` / `const uint8_t *`: no lifetime, no aliasing rules, may dangle. |
| `&raw mut p.val` | Pointer to field `val` of `*p` (auto-deref through `p`). `&p.val` would be error E0793. |
| `unsafe { ... }` | Block where unsafe operations (raw deref, unsafe fn calls) are allowed; the programmer vouches for them. |
| `ptr.read_unaligned()` | Method call on a raw pointer; unsafe fn that does a byte-wise load. `+ 1` is overflow-checked in debug. |
| `let mut p = Packed { tag: 7, val: ... };` | Struct literal; `mut` is needed because `&mut p` is taken. |
| `bump_packed(&mut p)` | Explicit mutable borrow at the call site (C++ would pass `&p` implicitly by reference). |
| `*c` | Dereference of a raw pointer: requires `unsafe`. |
| `let (tag, val) = (a, b);` | Tuple expression destructured by a tuple pattern. `p.val` is copied out by value (allowed for packed fields). |

Boilerplate (see [../README.md#common-boilerplate](../README.md#common-boilerplate)):
`#[unsafe(no_mangle)]` keeps the symbol name `bump_packed`; `#[inline(never)]` keeps it a separate
function; `std::hint::black_box` hides `41` from the optimizer; `println!` prints formatted text.

## In HIR

HIR (High-level IR) is the crate after name resolution and desugaring; type checking runs on it,
but types are kept in side tables, so HIR still looks like untyped Rust. Raw borrows need no
desugaring, so `&raw mut` / `&raw const` look exactly as in the source:

```text
#[attr = Repr {reprs: [ReprC, ReprPacked(Align(1 bytes))]}]
struct Packed {
...
fn bump_packed(p:
        &'_ mut Packed) {
    let ptr: *mut u32 = &raw mut p.val; // no intermediate &mut u32
    unsafe { ptr.write_unaligned(ptr.read_unaligned() + 1) };
...
    let c: *const u8 = &raw const p.tag; // raw const borrow
```

- `&raw mut p.val` is its own HIR expression kind (a raw address-of), distinct from `&mut p.val`;
  that is why no `&mut u32` is ever created. The auto-deref through `p` is still implicit here -
  it becomes the explicit place `((*_1).1: u32)` only in MIR.
- `#[repr(C, packed)]` is shown as a parsed attribute: `ReprPacked(Align(1 bytes))`.
- The elided lifetime of `p: &mut Packed` is made explicit as `&'_ mut Packed`; raw pointers
  `*mut u32` have no lifetime at all.
- The `unsafe { }` block is still present (the unsafety check runs later, on THIR); in MIR it is gone.
  `println!` is already expanded into `::std::io::_print(...)`.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) Raw borrows are a distinct MIR
operation, `&raw mut`:

```text
fn bump_packed(_1: &mut Packed) -> () {
    debug p => _1;
    let mut _0: ();
    let _2: *mut u32;
    ...
    scope 1 {
        debug ptr => _2;
    }

    bb0: {
        _2 = &raw mut ((*_1).1: u32);
        _5 = std::ptr::mut_ptr::<impl *mut u32>::read_unaligned(copy _2) -> [return: bb1, unwind continue];
    }

    bb1: {
        _6 = AddWithOverflow(copy _5, const 1_u32);
        assert(!move (_6.1: bool), "attempt to compute `{} + {}`, which would overflow", move _5, const 1_u32) -> [success: bb2, unwind continue];
    }

    bb2: {
        _4 = move (_6.0: u32);
        _3 = std::ptr::mut_ptr::<impl *mut u32>::write_unaligned(copy _2, move _4) -> [return: bb3, unwind continue];
    }

    bb3: {
        return;
    }
}
```

- `_0: ()` is the (empty) return place, `_1` the argument `p`; `scope 1` is the scope of `let ptr`.
- `((*_1).1: u32)` is a MIR *place*: deref `_1`, then field #1 (`val`). `&raw mut place` takes its
  address without the alignment requirement a `&mut` would carry.
- Calls end a basic block: `-> [return: bbN, unwind continue]`. `AddWithOverflow` + `assert` is the
  debug-mode overflow check of `+ 1`.

In `main`, `&raw const` appears the same way, and the `unsafe { *c }` dereference gets a
compiler-inserted null check before the actual read `copy (*_5)`:

```text
        _5 = &raw const (_1.0: u8);
        ...
        assert(copy _28, "null pointer dereference occurred") -> [success: bb7, unwind unreachable];
    ...
    bb7: {
        _9 = copy (*_5);
        _10 = copy (_1.1: u32);
```

## In LLVM IR

The MIR place `(*_1).1` with `&raw mut` becomes a `getelementptr` to byte offset 1 - no load, no
check. O0 (main.O0.ll):

```llvm
define dso_local void @bump_packed(ptr %p) unnamed_addr #2 !guid !25 {
start:
  %_4.i = alloca [4 x i8], align 1
  %_3.i = alloca [4 x i8], align 1
  %ptr = getelementptr inbounds i8, ptr %p, i64 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %_3.i, ptr align 1 %ptr, i64 4, i1 false)
  %_0.i = load i32, ptr %_3.i, align 1
  %_6.0 = add i32 %_0.i, 1
  %_6.1 = icmp ult i32 %_6.0, %_0.i
  br i1 %_6.1, label %panic, label %bb2
```

The MIR `assert` became `icmp` + `br` to a panic block; `read_unaligned`/`write_unaligned` were
inlined into `memcpy`s with `align 1`. O2 (main.O2.ll):

```llvm
define dso_local void @bump_packed(ptr noalias nofree noundef captures(none) dereferenceable(5) %p) unnamed_addr #3 !guid !18 {
start:
  %ptr = getelementptr inbounds nuw i8, ptr %p, i64 1
  %_6.sroa.0.0.copyload = load i32, ptr %ptr, align 1
  %_3 = add i32 %_6.sroa.0.0.copyload, 1
  store i32 %_3, ptr %ptr, align 1
  ret void
}
```

Every access is `align 1`. A `&u32` would let LLVM assume `align 4`, which is the unsoundness raw
borrows avoid. `noalias ... dereferenceable(5)` comes from the `&mut Packed` parameter (size 5),
not from the raw pointer - raw pointers carry no such attributes.

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
