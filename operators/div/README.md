# `/` (division)

`a / b` is division. On integers it truncates toward zero (like C99), so `-7 / 2 == -3`; `div_euclid` rounds toward negative infinity. On floats it follows IEEE 754 (`x / 0.0` gives
inf/NaN, no panic). On any other type it is a call to `std::ops::Div::div(a, b)` (operands by
value, result type `Output`). In the Reference precedence table `*`, `/` and `%` share one level,
above `+`/`-`, and are **left-associative** (`a / b / c` = `(a / b) / c`). Unlike `+ - *`,
integer `/` is checked in **every** build: a zero divisor, and the one overflowing case
`i32::MIN / -1`, panic in release builds too (in C both are undefined behaviour and usually
trap with SIGFPE). `checked_div` returns `None` instead. Compound assignment `a /= b` is `DivAssign`.

## Syntax and semantics of the example

```rust
use std::hint::black_box;
use std::ops::Div;

#[derive(Clone, Copy)]
pub struct V(i32, i32); // a tiny 2D vector

impl Div for V {
    type Output = V;
    fn div(self, o: V) -> V {
        V(self.0 / o.0, self.1 / o.1) // built-in `/` on the i32 fields
    }
}

// Built-in `/` on a primitive: a single MIR/LLVM instruction (plus checks).
#[unsafe(no_mangle)]
#[inline(never)]
pub fn div_i32(a: i32, b: i32) -> i32 {
    a / b
}

// Overloaded `/`: a call to `<V as Div>::div`.
#[unsafe(no_mangle)]
#[inline(never)]
pub fn div_v(p: V, q: V) -> V {
    p / q
}

fn main() {
    let r = div_i32(black_box(-7), black_box(2));
    let v = div_v(black_box(V(10, 20)), black_box(V(3, -6)));
    println!("r = {r}, v = ({}, {})", v.0, v.1);
    // Division by zero panics even in release builds (no silent UB like in C).
    let z = std::panic::catch_unwind(|| div_i32(black_box(1), black_box(0)));
    println!("1 / 0 panicked: {}", z.is_err());
}
```

| Syntax | Meaning |
|---|---|
| `use std::ops::Div;` | bring the trait into scope so we can `impl` it |
| `#[derive(Clone, Copy)]` | `V` is copied bitwise like a C struct |
| `pub struct V(i32, i32);` | tuple struct: fields `.0` / `.1` |
| `impl Div for V { type Output = V; fn div(self, o: V) -> V { .. } }` | overload `/` for `V` (C++ `operator/`); `Output` is the result type |
| `a / b` on `i32` | built-in, with zero/overflow checks |
| `p / q` on `V` | type checker rewrites it into `<V as Div>::div(p, q)` |
| `std::panic::catch_unwind(\|\| ..)` | run a closure and turn a panic into `Err(..)` (so the demo can continue); the default panic hook still prints the message to stderr |
| `z.is_err()` | `true` if the closure panicked |
| `#[unsafe(no_mangle)]`, `#[inline(never)]`, `black_box`, `println!`, `fn main` | see [common boilerplate](../../README.md#common-boilerplate) |

Output of `make run` (release build):

    r = -3, v = (3, -3)

    thread 'main' (..) panicked at src/main.rs:21:5:
    attempt to divide by zero
    ...
    1 / 0 panicked: true

## In HIR

HIR (High-level IR) is the source after name resolution and macro expansion; type checking
runs on it, but types live in side tables, so it still looks like untyped Rust. From `main.hir`:

```
fn div_i32(a: i32, b: i32) -> i32 { a / b }

fn div_v(p: V, q: V) -> V { p / q }
```

Unchanged from the source: the decision "built-in `/` or `Div::div`" is made by type checking
(on HIR, but not printed). MIR shows the result.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals (`_0` = return value,
`_1`.. = arguments) and basic blocks. It is built from THIR, and the borrow checker then runs on it;
`main.mir` is the final MIR, printed after borrow checking and the later MIR passes, i.e. the version
rustc turns into LLVM IR. (The MIR the borrow checker analyses is in `main.renumber.mir` and
`main.nll.mir`.) It is the unoptimized (debug) build, so it contains the debug-mode checks. For `i32 / i32` rustc emits **two** `assert`s before the plain `Div` rvalue:
divisor `== 0`, then `divisor == -1 && dividend == i32::MIN` (computed with a non-short-circuit
`BitAnd` on the two `bool`s):

```
fn div_i32(_1: i32, _2: i32) -> i32 {
    ...
    bb0: {
        _3 = Eq(copy _2, const 0_i32);
        assert(!move _3, "attempt to divide `{}` by zero", copy _1) -> [success: bb1, unwind continue];
    }

    bb1: {
        _4 = Eq(copy _2, const -1_i32);
        _5 = Eq(copy _1, const i32::MIN);
        _6 = BitAnd(move _4, move _5);
        assert(!move _6, "attempt to compute `{} / {}`, which would overflow", copy _1, copy _2) -> [success: bb2, unwind continue];
    }

    bb2: {
        _0 = Div(copy _1, copy _2);
        return;
    }
}
```

These asserts are not debug-only - they are in release MIR too. The overloaded operator is just a
call:

```
        _0 = <V as Div>::div(copy _1, copy _2) -> [return: bb1, unwind continue];
```

Inside `<V as Div>::div` (`<impl at src/main.rs:10:1: 10:15>::div`) the same pair of asserts appears
for each field.

## In LLVM IR

**O0**: each `assert` is `icmp` + `br` to a cold block calling `panic_const_div_by_zero` /
`panic_const_div_overflow`; the operation itself is `sdiv` (signed; LLVM's `sdiv` is UB on zero or overflow,
which is exactly why rustc guards it):

```llvm
define dso_local i32 @div_i32(i32 %a, i32 %b) unnamed_addr #2 !guid !47 {
start:
  %_3 = icmp eq i32 %b, 0
  br i1 %_3, label %panic, label %bb1

bb1:                                              ; preds = %start
  %_4 = icmp eq i32 %b, -1
  %_5 = icmp eq i32 %a, -2147483648
  %_6 = and i1 %_4, %_5
  br i1 %_6, label %panic1, label %bb2

panic:                                            ; preds = %start
; call core::panicking::panic_const::panic_const_div_by_zero
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const23panic_const_div_by_zero(ptr align 8 @alloc_7baa7fdb834435ebdc9a757966ff9428) #16
...

bb2:                                              ; preds = %bb1
  %_0 = sdiv i32 %a, %b
```

**O2**: `div_i32` is essentially unchanged - the checks survive optimization because `b` comes
from `black_box` and could be anything. Only the signature gained attributes:

```llvm
define dso_local noundef i32 @div_i32(i32 noundef %a, i32 noundef %b) unnamed_addr #1 !guid !49 {
start:
  %_3 = icmp eq i32 %b, 0
  br i1 %_3, label %panic, label %bb1

bb1:                                              ; preds = %start
  %_4 = icmp eq i32 %b, -1
  %_5 = icmp eq i32 %a, -2147483648
  %_6 = and i1 %_5, %_4
...
bb2:                                              ; preds = %bb1
  %_0 = sdiv i32 %a, %b
```

`div_v` has the trait method inlined: four check-and-panic branches (two per field), then both
`sdiv`s in the block named after the inlined method:

```llvm
_RNvXCs5OvbnL4e6N9_4mainNtB2_1VNtNtNtCsiNekjdl96nZ_4core3ops5arith3Div3div.exit: ; preds = %bb3.i
  %_3.i = sdiv i32 %p.0, %q.0
  %_10.i = sdiv i32 %p.1, %q.1
  %0 = insertvalue { i32, i32 } poison, i32 %_3.i, 0
  %1 = insertvalue { i32, i32 } %0, i32 %_10.i, 1
  ret { i32, i32 } %1
}
```

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
