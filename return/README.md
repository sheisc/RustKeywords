# `return`

`return expr` exits the current function (or closure) immediately with `expr`; plain `return` means
`return ()`. The function body's final expression (written without `;`) is already returned implicitly,
so idiomatic Rust uses `return` mainly for early exits. Before leaving, all live locals are dropped
(destructors run, like C++ RAII). The `return` expression itself has type `!`.

## Syntax and semantics of the example

```rust
use std::hint::black_box;

#[unsafe(no_mangle)]
#[inline(never)]
pub fn safe_div(a: i32, b: i32) -> i32 {
    if b == 0 {
        return -1; // early exit: avoid the division by zero
    }
    a / b // implicit return of the tail expression
}

fn main() {
    let r = (safe_div(black_box(10), black_box(3)), safe_div(black_box(1), black_box(0)));
    println!("safe_div(10,3), safe_div(1,0) = {r:?}");
}
```

| Syntax | Meaning |
|---|---|
| `fn safe_div(a: i32, b: i32) -> i32` | two `i32` parameters by value, returns `i32` |
| `if b == 0 { .. }` | `if` without `else`; its block must have type `()` - fine because `return -1;` has type `!` |
| `return -1;` | leave the function now with `-1` (`-` is unary negation of the literal) |
| `a / b` (no `;`) | tail expression = return value; adding `;` would make it `()` and a type error |
| `/` on `i32` | truncating division; panics on `b == 0` and on `i32::MIN / -1` (overflow) |
| `{r:?}` | `Debug` formatting of the tuple `(3, -1)` |

Common boilerplate (see [../README.md](../README.md#common-boilerplate)):
- `#[unsafe(no_mangle)]` - keep the plain symbol name `safe_div`.
- `#[inline(never)]` - keep the function out-of-line.
- `std::hint::black_box(x)` - hides the arguments from the optimizer.
- `println!` - type-checked formatting macro.

## In HIR

HIR (High-level IR) is the program after name resolution and desugaring; type checking runs on it,
but the inferred types live in side tables, so HIR still looks like untyped Rust. From `main.hir`:

```
fn safe_div(a: i32, b: i32)
    ->
        i32 {
    if b == 0 {
        return -1; // early exit: avoid the division by zero
    }
    a / b // implicit return of the tail expression
}
```

`return` looks the same as in the source: HIR keeps `return -1;` as an expression (of type `!`) and the
tail expression `a / b` as the block's value; neither is desugared. The difference between the two only
becomes visible in MIR below, where both write the return value into `_0` and jump to the single block
that executes `return`. (The division `a / b` also gains its divide-by-zero and overflow `assert`s only
in MIR.)

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) From `main.mir`:

```
    bb0: {
        _3 = Eq(copy _2, const 0_i32);
        switchInt(move _3) -> [0: bb2, otherwise: bb1];
    }

    bb1: {
        _0 = const -1_i32;
        goto -> bb5;
    }

    bb2: {
        _4 = Eq(copy _2, const 0_i32);
        assert(!move _4, "attempt to divide `{}` by zero", copy _1) -> [success: bb3, unwind continue];
    }

    bb3: {
        _5 = Eq(copy _2, const -1_i32);
        _6 = Eq(copy _1, const i32::MIN);
        _7 = BitAnd(move _5, move _6);
        assert(!move _7, "attempt to compute `{} / {}`, which would overflow", copy _1, copy _2) -> [success: bb4, unwind continue];
    }

    bb4: {
        _0 = Div(copy _1, copy _2);
        goto -> bb5;
    }

    bb5: {
        return;
    }
```

- Both `return -1` and the implicit return are the same thing in MIR: write the return place `_0`, then
  reach the single `return` terminator in `bb5`. `return` in MIR takes no operand - the value is
  whatever is in `_0`.
- There are no locals with destructors here, so no `drop(...)` before `bb5`.
- `a / b` carries two `assert`s (divide by zero, and `i32::MIN / -1` overflow); these are checked in
  release builds too. MIR does not yet know the first one is redundant after `b == 0` was tested.

## In LLVM IR

**O0**: each MIR `assert` is an `icmp` + `br` to a panic call; the result goes through the `%_0` slot:

```llvm
bb2:                                              ; preds = %start
  %_4 = icmp eq i32 %b, 0
  br i1 %_4, label %panic, label %bb3

bb1:                                              ; preds = %start
  store i32 -1, ptr %_0, align 4
  br label %bb5
```

**O2**: the redundant divide-by-zero check is removed (the early `return` already handled `b == 0`); only
the overflow check remains, and both return paths merge into one `ret` through a `phi`:

```llvm
define dso_local noundef i32 @safe_div(i32 noundef %a, i32 noundef %b) unnamed_addr #1 !guid !29 {
start:
  %0 = icmp eq i32 %b, 0
  br i1 %0, label %bb4, label %bb2

bb2:                                              ; preds = %start
  %_3 = icmp eq i32 %b, -1
  %_4 = icmp eq i32 %a, -2147483648
  %_5 = and i1 %_4, %_3
  br i1 %_5, label %panic, label %bb3

bb4:                                              ; preds = %start, %bb3
  %_0.sroa.0.0 = phi i32 [ %1, %bb3 ], [ -1, %start ]
  ret i32 %_0.sroa.0.0
```

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
