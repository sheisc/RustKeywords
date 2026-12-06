# `-` (negation)

Prefix `-x` is arithmetic negation. It is built in for signed integers and floats (there is no `-`
on unsigned integers: `-5u32` is a compile error); on any other type it is a call to
`std::ops::Neg::neg(x)` (operand by value, result type `Output`). In the Reference precedence table
the unary operators `-` `!` `*` `&` `&mut` form one level, below method calls, field access, `?` and
function calls, and above `as`; being prefix operators they have no associativity (`- -x` just nests).
So `-a.abs()` is `-(a.abs())`, and `-x as u32` is `(-x) as u32`. Negating the most negative
integer overflows: `-i32::MIN` panics with debug assertions and wraps to `i32::MIN` in release builds
(C: undefined behaviour). Use `wrapping_neg` / `checked_neg` to choose explicitly. On floats `-x`
only flips the sign bit, so `-0.0` is negative zero and `-NaN` is still NaN. Binary `a - b` is a
different operator (trait `Sub`, see [sub](../sub/README.md)).

## Syntax and semantics of the example

```rust
use std::hint::black_box;
use std::ops::Neg;

#[derive(Clone, Copy)]
pub struct V(i32, i32); // a tiny 2D vector

impl Neg for V {
    type Output = V;
    fn neg(self) -> V {
        V(-self.0, -self.1) // built-in unary `-` on the i32 fields
    }
}

pub fn neg_i32(a: i32) -> i32 { -a }   // (each demo fn is #[unsafe(no_mangle)] #[inline(never)])
pub fn neg_f64(x: f64) -> f64 { -x }
pub fn neg_v(p: V) -> V { -p }         // overloaded: <V as Neg>::neg(p)

fn main() {
    let r = neg_i32(black_box(5));
    let w = neg_i32(black_box(i32::MIN)); // release build: wraps
    let f = neg_f64(black_box(0.0)); // -0.0: only the sign bit changes
    let v = neg_v(black_box(V(1, -2)));
    println!("r = {r}, -i32::MIN = {w}, -0.0 = {f}, v = ({}, {})", v.0, v.1);
}
```

| Syntax | Meaning |
|---|---|
| `use std::ops::Neg;` | bring the trait into scope so we can `impl` it |
| `#[derive(Clone, Copy)]`, `struct V(i32, i32)` | a copyable tuple struct with fields `.0`, `.1` |
| `impl Neg for V { type Output = V; fn neg(self) -> V {..} }` | overload unary `-` (C++ `V operator-(V)`); one operand, `self` |
| `-a` on `i32`, `-x` on `f64` | built-in negation |
| `-p` on `V` | rewritten by type checking into `<V as Neg>::neg(p)` |
| `#[unsafe(no_mangle)]`, `#[inline(never)]`, `black_box`, `println!`, `fn main` | see [common boilerplate](../../README.md#common-boilerplate) |

Output of `make run` (release): `r = -5, -i32::MIN = -2147483648, -0.0 = -0, v = (-1, 2)`.

## In HIR

HIR (High-level IR) is the source after name resolution and macro expansion; type checking runs
on it, but types live in side tables, so it still looks like untyped Rust. From `main.hir`:

```
fn neg_i32(a: i32) -> i32 { -a }
...
fn neg_f64(x: f64) -> f64 { -x }
...
fn neg_v(p: V) -> V { -p }
```

All three are the same `-` here; whether it is built-in or `Neg::neg` is decided by type checking.

## In MIR

In the unoptimized MIR, integer negation is guarded by a single comparison with `i32::MIN` (the
only value whose negation overflows), then the plain `Neg` rvalue. There is no `NegWithOverflow`:

```
fn neg_i32(_1: i32) -> i32 {
    debug a => _1;
    let mut _0: i32;
    let mut _2: bool;

    bb0: {
        _2 = Eq(copy _1, const i32::MIN);
        assert(!move _2, "attempt to negate `{}`, which would overflow", copy _1) -> [success: bb1, unwind continue];
    }

    bb1: {
        _0 = Neg(copy _1);
        return;
    }
}
```

The float version cannot overflow, so it is just `_0 = Neg(copy _1);` with no assert. The
overloaded operator is a call terminator to the trait method:

```
        _0 = <V as Neg>::neg(copy _1) -> [return: bb1, unwind continue];
```

## In LLVM IR

**O0**: LLVM has no integer "neg" instruction: `-a` is `sub i32 0, %a`, preceded by the `icmp`/`br`
to `panic_const_neg_overflow`. Float negation is the dedicated `fneg` (a sign-bit flip, which is
*not* the same as `0.0 - x`: that would give `+0.0` for `x = 0.0`):

```llvm
define dso_local i32 @neg_i32(i32 %a) unnamed_addr #2 !guid !28 {
start:
  %_2 = icmp eq i32 %a, -2147483648
  br i1 %_2, label %panic, label %bb1

bb1:                                              ; preds = %start
  %_0 = sub i32 0, %a
  ret i32 %_0

panic:                                            ; preds = %start
; call core::panicking::panic_const::panic_const_neg_overflow
```

```llvm
define dso_local double @neg_f64(double %x) unnamed_addr #2 !guid !27 {
start:
  %_0 = fneg double %x
  ret double %_0
}
```

`neg_v` calls the impl:

```llvm
; call <main::V as core::ops::arith::Neg>::neg
  %0 = call { i32, i32 } @_RNvXCseEUlaadLrgi_4mainNtB2_1VNtNtNtCsiNekjdl96nZ_4core3ops5arith3Neg3neg(i32 %p.0, i32 %p.1)
```

**O2** (release): the check is gone and `-i32::MIN` simply wraps; the trait call is inlined into two
`sub 0, x`:

```llvm
define dso_local noundef i32 @neg_i32(i32 noundef %a) unnamed_addr #3 !guid !19 {
start:
  %_0 = sub i32 0, %a
  ret i32 %_0
}
define dso_local { i32, i32 } @neg_v(i32 noundef %p.0, i32 noundef %p.1) unnamed_addr #3 !guid !20 {
start:
  %_2 = sub i32 0, %p.0
  %_3 = sub i32 0, %p.1
```

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
