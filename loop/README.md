# `loop`

`loop { body }` repeats `body` unconditionally (C's `for (;;)`). It is an expression: its type is the type
of the values given to `break value` inside it, or `!` (never) if it has no `break`. Leaving it is only
possible with `break` (optionally labelled, `'outer: loop { .. break 'outer; }`), `return`, or a panic.
The compiler knows a `loop` without `break` never falls through, which helps definite-initialization
analysis (unlike `while true`).

## Syntax and semantics of the example

```rust
use std::hint::black_box;

#[unsafe(no_mangle)]
#[inline(never)]
pub fn next_pow2(n: u32) -> u32 {
    let mut p = 1;          // mutable binding; type u32 inferred from `p >= n` and `break p`
    loop {                  // value of this loop = value passed to `break`
        if p >= n {
            break p;        // leave the loop; the loop expression evaluates to p
        }                   // `if` without `else`: must have type ()
        p *= 2;             // compound assignment; panics on overflow in debug builds
    }                       // the loop is the tail expression => its value is returned
}

fn main() {
    let r = next_pow2(black_box(100));
    println!("next_pow2(100) = {r}");
}
```

| Syntax | Meaning |
|---|---|
| `u32` | unsigned 32-bit integer (`uint32_t`) |
| `let mut p = 1;` | a variable that may be reassigned; without `mut`, `p *= 2` is a compile error |
| `loop { .. }` | infinite loop expression, here of type `u32` |
| `break p;` | exit the loop with a value (only `loop` allows a value) |
| `p *= 2;` | statement (ends with `;`); arithmetic overflow is checked when debug assertions are on |
| `{r}` in `println!` | inline-captured variable, formatted with `Display` |

Common boilerplate (see [../README.md](../README.md#common-boilerplate)):
- `#[unsafe(no_mangle)]` - keep the plain symbol name `next_pow2`.
- `#[inline(never)]` - keep the function out-of-line.
- `std::hint::black_box(x)` - hides `100` from the optimizer.
- `println!` - type-checked formatting macro.

## In HIR

HIR (High-level IR) is the program after name resolution and desugaring; type checking runs on it,
but the inferred types live in side tables, so HIR still looks like untyped Rust. From `main.hir`:

```
fn next_pow2(n: u32)
    ->
        u32 {
    let mut p = 1;
    loop { if p >= n { break p; } p *= 2; }
}
```

`loop` is the primitive loop of HIR, so it appears unchanged (only reformatted onto one line): `while`
and `for` are themselves desugared *into* `loop` (see `../while` and `../for`). `break p;` is kept as a
`break` carrying a value, which is what gives the `loop` expression the type `u32`; that type is computed
by type checking and stored in a side table, not printed here. Note `let mut p = 1;` still has no type
annotation in HIR. In MIR below, the `loop` becomes a back edge (`goto`) between basic blocks and `break p`
becomes an assignment to `_0` followed by a jump out of the loop.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) From `main.mir`:

```
    let mut _0: u32;
    let mut _2: u32;
    ...
    scope 1 {
        debug p => _2;
    }

    bb0: {
        _2 = const 1_u32;
        goto -> bb1;
    }

    bb1: {
        _4 = copy _2;
        _3 = Ge(move _4, copy _1);
        switchInt(move _3) -> [0: bb3, otherwise: bb2];
    }

    bb2: {
        _0 = copy _2;
        return;
    }

    bb3: {
        _5 = MulWithOverflow(copy _2, const 2_u32);
        assert(!move (_5.1: bool), "attempt to compute `{} * {}`, which would overflow", copy _2, const 2_u32) -> [success: bb4, unwind continue];
    }

    bb4: {
        _2 = move (_5.0: u32);
        goto -> bb1;
    }
```

- `let mut p` is local `_2` (declared in `scope 1`). The `loop` is just the back edge `goto -> bb1`.
- `break p` is `_0 = copy _2;` (write the loop's value into the return place, since the loop is the tail
  expression) followed by `return`.
- `p *= 2` is `MulWithOverflow` producing a `(u32, bool)` pair plus an `assert` terminator: if the flag is
  set, it panics with the given message; otherwise continue at `bb4`.

## In LLVM IR

**O0**: `p` is an `alloca`; the MIR `assert` turns into an overflow intrinsic + `br` to a panic call:

```llvm
bb3:                                              ; preds = %bb1
  %0 = load i32, ptr %p, align 4
  %1 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %0, i32 2)
  %_5.0 = extractvalue { i32, i1 } %1, 0
  %_5.1 = extractvalue { i32, i1 } %1, 1
  br i1 %_5.1, label %panic, label %bb4
```

**O2**: release builds do not check overflow, so the multiply is a plain shift; `p` is a `phi`:

```llvm
bb1:                                              ; preds = %bb1, %start
  %p.sroa.0.0 = phi i32 [ 1, %start ], [ %0, %bb1 ]
  %_2.not = icmp ult i32 %p.sroa.0.0, %n
  %0 = shl i32 %p.sroa.0.0, 1
  br i1 %_2.not, label %bb1, label %bb2

bb2:                                              ; preds = %bb1
  ret i32 %p.sroa.0.0
```

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
