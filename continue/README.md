# `continue`

`continue` skips the rest of the current iteration of the innermost `loop`/`while`/`for` (or of a
labelled one, `continue 'outer;`) and starts the next iteration: `loop` jumps back to the top, `while`
re-evaluates its condition, `for` calls `next()` again. Like `break`, it has type `!` and carries no value.

## Syntax and semantics of the example

```rust
use std::hint::black_box;

#[unsafe(no_mangle)]
#[inline(never)]
pub fn sum_odds(xs: &[u32]) -> u32 {
    let mut s = 0;
    for &x in xs {               // xs yields &u32; `&x` pattern copies the value out
        if x % 2 == 0 {
            continue; // even: skip the addition below
        }
        s += x;
    }
    s
}

fn main() {
    let data = [1, 2, 3, 4, 5, 6, 7];
    let r = sum_odds(black_box(&data));
    println!("sum_odds = {r}");
}
```

| Syntax | Meaning |
|---|---|
| `&[u32]` | shared borrow of a slice of `u32` (pointer + length) |
| `for &x in xs` | iterate by reference; the reference pattern gives `x: u32` |
| `x % 2 == 0` | `bool` condition (`%` binds tighter than `==`, as in C) |
| `continue;` | jump to the next `next()` call; `s += x` is skipped |
| `let data = [..];` / `&data` | stack array `[u32; 7]`, borrowed and coerced to `&[u32]` |
| `s` | implicit tail-expression return |

Common boilerplate (see [../README.md](../README.md#common-boilerplate)):
- `#[unsafe(no_mangle)]` - keep the plain symbol name `sum_odds`.
- `#[inline(never)]` - keep the function out-of-line.
- `std::hint::black_box(x)` - hides the array from the optimizer.
- `println!` - type-checked formatting macro.

## In HIR

HIR (High-level IR) is the program after name resolution and desugaring; type checking runs on it,
but the inferred types live in side tables, so HIR still looks like untyped Rust. From `main.hir`:

```
                    loop {
                        match next(&mut iter) {
                            None {} => break,
                            Some {  0: &x } => {
                                if x % 2 == 0 {
                                    continue; // even: skip the addition below
                                }
                                s += x;
                            }
                        }
                    },
```

The `for` loop is desugared to `loop { match next(&mut iter) { .. } }`, and `continue;` is kept as is
inside the `Some` arm. Its target is now the `loop` produced by the desugaring, so `continue` jumps back
to the top of that `loop`, i.e. to the next call of `next(&mut iter)`, skipping `s += x;`. (In a
`while`, which desugars to `loop { if cond {..} else { break } }`, `continue` likewise re-evaluates the
condition.) In MIR below, `continue` is just a `goto` back to the block that calls `next`.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) From `main.mir`:

```
    bb2: {
        _6 = &mut _4;
        _5 = <std::slice::Iter<'_, u32> as Iterator>::next(copy _6) -> [return: bb3, unwind continue];
    }
    ...
    bb5: {
        _13 = no_retag copy ((_5 as Some).0: &u32);
        _8 = copy (*_13);
        _11 = Eq(const 2_u32, const 0_u32);
        assert(!move _11, "attempt to calculate the remainder of `{}` with a divisor of zero", copy _8) -> [success: bb7, unwind continue];
    }
    ...
    bb7: {
        _10 = Rem(copy _8, const 2_u32);
        _9 = Eq(move _10, const 0_u32);
        switchInt(move _9) -> [0: bb8, otherwise: bb2];
    }

    bb8: {
        _12 = AddWithOverflow(copy _2, copy _8);
        assert(!move (_12.1: bool), "attempt to compute `{} + {}`, which would overflow", copy _2, copy _8) -> [success: bb9, unwind continue];
    }

    bb9: {
        _2 = move (_12.0: u32);
        goto -> bb2;
    }
```

- `continue` is the `otherwise` edge of the `switchInt` in `bb7`: straight back to `bb2`, the `next()`
  call. The normal end of the body (`bb9`) also jumps to `bb2`, so both are the same "next iteration"
  edge - `continue` just takes it early.
- MIR is built before constant propagation, so even `x % 2` keeps a divide-by-zero `assert` on the
  constant `2` (`Eq(const 2_u32, const 0_u32)`); it vanishes in LLVM.

## In LLVM IR

**O0**: the trivially false zero check is already gone; `br` to `%bb2` is the `continue`:

```llvm
bb5:                                              ; preds = %bb2
  %_13 = load ptr, ptr %_5, align 8
  %x = load i32, ptr %_13, align 4
  %_10 = urem i32 %x, 2
  %_9 = icmp eq i32 %_10, 0
  br i1 %_9, label %bb2, label %bb8
```

**O2**: the `continue` branch disappears: LLVM turns "skip even" into "add 0 for even" with a `select`,
which then lets it vectorize the loop (`and <4 x i32> ..., splat (i32 1)`). Scalar remainder loop:

```llvm
  %x = load i32, ptr %iter.sroa.0.03, align 4, !noundef !12
  %_5 = and i32 %x, 1
  %17 = icmp eq i32 %_5, 0
  %18 = select i1 %17, i32 0, i32 %x
  %spec.select = add i32 %18, %s.sroa.0.04
```

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
