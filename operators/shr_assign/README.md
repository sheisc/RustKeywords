# `>>=` (right shift assignment)

`a >>= b` is the compound assignment form of `>>`: it shifts `a` right by `b` bits (logical for unsigned, arithmetic for signed) and stores the result back
into `a`, e.g. `0b1100 >> 3 = 0b0001`. Like `=` and the other compound assignments it has the lowest precedence of all operators
(below `..`/`..=`), is right-associative, and is an expression of type `()`,
so `a >>= b >>= c` doesn't type-check for integers and it can't be used as a value as in C.
The left-hand side must be a mutable place expression, which is evaluated only **once**.
It is overloadable through `std::ops::ShrAssign` (`fn shr_assign(&mut self, rhs: Rhs)`); for primitive
integers it is built in.

## Syntax and semantics of the example

```rust
pub fn shr_assign_u8(v: &mut [u8; 4], i: usize, n: u32) {
    v[i] >>= n;
}

#[derive(Clone, Copy, Debug)]
pub struct Bits(pub u8);

impl ShrAssign<u32> for Bits {
    fn shr_assign(&mut self, rhs: u32) {
        self.0 >>= rhs;
    }
}

pub fn shr_assign_bits(b: &mut Bits, n: u32) {
    *b >>= n;
}
```

| Syntax | Meaning |
|---|---|
| `v: &mut [u8; 4]` | exclusive reference to an array of 4 bytes (like `uint8_t (&v)[4]` in C++) |
| `v[i] >>= n` | built-in compound assignment on the place `v[i]`; `v[i]` is evaluated (and bounds-checked) once, like C's `v[i] >>= n` |
| `n: u32` | the shift amount may have any integer type (`impl {tr}<u32> for u8` etc. exist for all pairs); `u32` is the conventional choice |
| `struct Bits(pub u8)` | tuple struct with one public field `.0` |
| `#[derive(Clone, Copy, Debug)]` | generate trait impls (incidental; not needed for the operator) |
| `impl ShrAssign<..> for Bits` | overload `>>=` for `Bits`; the generic parameter is the right-hand-side type |
| `&mut self` | the method takes the left operand by mutable reference - it modifies in place and returns `()` |
| `*b >>= n` | `*b` is a `Bits` place; the compiler rewrites this to `ShrAssign::shr_assign(&mut *b, n)` |
| `#[unsafe(no_mangle)]`, `#[inline(never)]`, `black_box`, `println!` | see [common boilerplate](../../README.md#common-boilerplate) |

Shifting by `n >= 8` (the bit width of `u8`) is an arithmetic overflow: a debug build panics
with "attempt to shift right by `8`, which would overflow", a release build
(overflow checks off) masks the amount to `n & 7`. In C/C++ shifting by >= the width of the (promoted) type is undefined behavior.
For signed integers `>>=` is an arithmetic (sign-extending) shift, for unsigned ones logical; C++ leaves this to the implementation before C++20.

Unlike C++, an overloaded `>>=` is unrelated to `>>`: implementing `ShrAssign` doesn't give you
`Shr`, nor vice versa, and Rust never synthesizes `a = a >> b` for you.

## In HIR

HIR keeps compound assignment as its own expression kind (`AssignOp`); it is **not**
desugared to `a = a >> b`:

```
fn shr_assign_u8(v: &'_ mut [u8; 4], i: usize,
    n:
        u32) {
    // debug: panics if n >= 8 ("attempt to shift ... with overflow"); release: n is masked (n & 7)
    v[i] >>= n;
}
...
fn shr_assign_bits(b: &'_ mut Bits,
    n:
        u32) {
    *b >>= n; // same as `Bits::shr_assign(&mut *b, n)`
}
```

Both look identical here: whether `>>=` is built in or a trait call is only decided by type
checking, whose results aren't printed in HIR.

## In MIR

For `u8`, `>>=` is a primitive operation in MIR:

```
fn shr_assign_u8(_1: &mut [u8; 4], _2: usize, _3: u32) -> () {
    ...

    bb0: {
        _4 = Lt(copy _2, const 4_usize);
        assert(move _4, "index out of bounds: the length is {} but the index is {}", const 4_usize, copy _2) -> [success: bb1, unwind continue];
    }

    bb1: {
        _5 = Lt(copy _3, const 8_u32);
        assert(move _5, "attempt to shift right by `{}`, which would overflow", copy _3) -> [success: bb2, unwind continue];
    }

    bb2: {
        (*_1)[_2] = Shr(copy (*_1)[_2], copy _3);
        return;
    }
}
```

The `>>=` became a plain `Shr` rvalue written back to the same place
`(*_1)[_2]`: the index is computed and bounds-checked **once** (`Lt` + `assert`), then that
place is both read and written. A second `Lt(copy _3, const 8_u32)` + `assert` is the debug-build shift overflow check.

For `Bits`, the same syntax becomes a call to the trait method (the `&mut *b`
reborrow is just `copy _1`):

```
fn shr_assign_bits(_1: &mut Bits, _2: u32) -> () {
    ...
    bb0: {
        _3 = <Bits as ShrAssign<u32>>::shr_assign(copy _1, copy _2) -> [return: bb1, unwind continue];
    }
```

and the impl body (`fn <impl ..>::shr_assign`) is again the built-in `Shr` on the field
`((*_1).0: u8)`.

## In LLVM IR

At O0 the built-in `>>=` is load + `lshr` + store on the element pointer, after the bounds
check (`icmp ult` + `br` to `panic_bounds_check`). The place `v[i]` is evaluated once in MIR,
but at O0 rustc emits one `getelementptr` for the read and one for the write:

```llvm
define dso_local void @shr_assign_u8(ptr %v, i64 %i, i32 %n) unnamed_addr #2 !guid !26 {
start:
  %_4 = icmp ult i64 %i, 4
  br i1 %_4, label %bb1, label %panic

bb1:                                              ; preds = %start
  %_5 = icmp ult i32 %n, 8
  br i1 %_5, label %bb2, label %panic1

panic:                                            ; preds = %start
; call core::panicking::panic_bounds_check
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_bounds_check(i64 %i, i64 4, ptr align 8 @alloc_9019da78d8b73a6ff9f6d43bc7bee5a1) #8
  unreachable

bb2:                                              ; preds = %bb1
  %0 = getelementptr inbounds nuw i8, ptr %v, i64 %i
  %1 = getelementptr inbounds nuw i8, ptr %v, i64 %i
  %2 = load i8, ptr %1, align 1
  %3 = and i32 %n, 7
  %4 = trunc i32 %3 to i8
  %5 = lshr i8 %2, %4
  store i8 %5, ptr %0, align 1
  ret void

panic1:                                           ; preds = %bb1
; call core::panicking::panic_const::panic_const_shr_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_shr_overflow(ptr align 8 @alloc_9019da78d8b73a6ff9f6d43bc7bee5a1) #8
  unreachable
}
```
The `and i32 %n, 7` is LLVM's way of making the shift defined (LLVM `shl`/`lshr` by >= the bit width is poison); after the `assert` it is a no-op.

At O0 `@shr_assign_bits` is nothing but a `call void @_RNvX...shr_assign(ptr %b, ..)` to the mangled trait method.

At O2 the two `getelementptr`s are merged and the trait impl is inlined, so `>>=` on `Bits`
costs exactly what it costs on a `u8`:

```llvm
define dso_local void @shr_assign_bits(ptr noalias nofree noundef captures(none) dereferenceable(1) %b, i32 noundef %n) unnamed_addr #3 !guid !20 {
start:
  %0 = load i8, ptr %b, align 1, !noundef !14
  %1 = trunc i32 %n to i8
  %2 = and i8 %1, 7
  %3 = lshr i8 %0, %2
  store i8 %3, ptr %b, align 1
  ret void
}
```

(`@shr_assign_u8` at O2 is the same plus the `icmp ult i64 %i, 4` bounds check.)
Release builds have no shift overflow check: the amount is simply masked (`and i8 ..., 7`), so `v[i] >>= 9` acts like `>>= 1`.

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
