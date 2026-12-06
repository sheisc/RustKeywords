# `while`

`while cond { body }` evaluates the `bool` condition before each iteration and runs `body` while it is
true; the body may run zero times. A `while` loop always has type `()`, so `break` inside it cannot
carry a value (use `loop` for that). `while let PAT = expr { .. }` loops as long as a pattern matches.
There is no `do { } while` in Rust; that is written with `loop` + `if !cond { break; }`.

## Syntax and semantics of the example

```rust
use std::hint::black_box;

#[unsafe(no_mangle)]
#[inline(never)]
pub fn gcd(mut a: u32, mut b: u32) -> u32 {   // `mut` on parameters: the local copies may be reassigned
    while b != 0 {                            // test before every iteration
        let t = a % b;                        // new immutable binding per iteration; % panics if b == 0
        a = b;                                // assignment is a statement-like expression of type ()
        b = t;
    }
    a                                         // tail expression: returned
}

fn main() {
    let r = gcd(black_box(48), black_box(18));
    println!("gcd(48, 18) = {r}");
}
```

| Syntax | Meaning |
|---|---|
| `mut a: u32` (parameter) | the parameter binding is mutable; the caller is unaffected (pass by value) |
| `b != 0` | must be `bool`; `while b { .. }` would not compile (no integer truthiness) |
| `let t = a % b;` | `t` is scoped to the loop body; `%` on `u32` is unsigned remainder |
| `a = b;` | assignment; requires `a` to be `mut` |
| `a` (last line) | implicit return of the tail expression |

Common boilerplate (see [../README.md](../README.md#common-boilerplate)):
- `#[unsafe(no_mangle)]` - keep the plain symbol name `gcd`.
- `#[inline(never)]` - keep the function out-of-line.
- `std::hint::black_box(x)` - hides the arguments from the optimizer.
- `println!` - type-checked formatting macro.

## In HIR

HIR (High-level IR) is the program after name resolution and desugaring; type checking runs on it,
but the inferred types live in side tables, so HIR still looks like untyped Rust. From `main.hir`:

```
fn gcd(mut a: u32, mut b: u32)
    ->
        u32 {
    loop { if b != 0 { let t = a % b; a = b; b = t; } else { break; } }
    a
}
```

There is no `while` in HIR: `while b != 0 { body }` is desugared to
`loop { if b != 0 { body } else { break; } }`. The condition is tested at the top of each iteration and a
false condition breaks out, which is why the body can run zero times and why a `while` always has type
`()` (its only exit is a value-less `break`). MIR below lowers this `loop`/`if`/`break` the same way it
would lower hand-written code: a `switchInt` on `b` at the loop head and a `goto` back edge.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) From `main.mir`:

```
fn gcd(_1: u32, _2: u32) -> u32 {
    debug a => _1;
    debug b => _2;
    ...
    bb1: {
        _4 = copy _2;
        _3 = Ne(move _4, const 0_u32);
        switchInt(move _3) -> [0: bb4, otherwise: bb2];
    }

    bb2: {
        _6 = copy _1;
        _7 = copy _2;
        _8 = Eq(copy _7, const 0_u32);
        assert(!move _8, "attempt to calculate the remainder of `{}` with a divisor of zero", copy _6) -> [success: bb3, unwind continue];
    }

    bb3: {
        _5 = Rem(move _6, move _7);
        _9 = copy _2;
        _1 = move _9;
        _2 = copy _5;
        goto -> bb1;
    }

    bb4: {
        _0 = copy _1;
        return;
    }
```

- The mutable parameters are assigned in place (`_1 = ..`, `_2 = ..`).
- `bb1` is the loop header: the condition is a `switchInt`, false (`0`) exits to `bb4`.
- `a % b` carries a division-by-zero `assert` (always checked, even in release, unlike overflow).
- The end of the body is `goto -> bb1`; `bb4` writes the tail expression `a` into `_0` and returns.

## In LLVM IR

**O0**: parameters are spilled to `alloca`s because they are `mut`; the MIR `assert` is a `br` to a
`panic_const_rem_by_zero` call:

```llvm
bb2:                                              ; preds = %bb1
  %_6 = load i32, ptr %a, align 4
  %_7 = load i32, ptr %b, align 4
  %_8 = icmp eq i32 %_7, 0
  br i1 %_8, label %panic, label %bb3

bb3:                                              ; preds = %bb2
  %t = urem i32 %_6, %_7
  %_9 = load i32, ptr %b, align 4
  store i32 %_9, ptr %a, align 4
  store i32 %t, ptr %b, align 4
  br label %bb1
```

**O2**: the loop was rotated (condition tested at the bottom, after a guard), the zero check vanished
(`b != 0` already guarantees it) and `a`/`b` became `phi`s:

```llvm
bb3:                                              ; preds = %start, %bb3
  %a.sroa.0.05 = phi i32 [ %b.sroa.0.04, %bb3 ], [ %0, %start ]
  %b.sroa.0.04 = phi i32 [ %t, %bb3 ], [ %1, %start ]
  %t = urem i32 %a.sroa.0.05, %b.sroa.0.04
  %3 = icmp eq i32 %t, 0
  br i1 %3, label %bb4, label %bb3
```

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
