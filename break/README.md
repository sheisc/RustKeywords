# `break`

`break` immediately exits the innermost enclosing `loop`, `while` or `for`, or the one named by a label
(`break 'outer;`). Inside `loop` it may carry a value (`break v`), which becomes the value of the `loop`
expression; in `while`/`for` it may not (they have type `()`). A labelled block `'a: { .. break 'a v; }`
can also be exited with `break`. The `break` expression itself has type `!` (it never produces a value).

## Syntax and semantics of the example

```rust
use std::hint::black_box;

#[unsafe(no_mangle)]
#[inline(never)]
pub fn first_neg(xs: &[i32]) -> usize {
    let mut idx = xs.len(); // "not found"           -- method call; usize = size_t
    for (i, &x) in xs.iter().enumerate() {   // items are (usize, &i32); pattern destructures both
        if x < 0 {
            idx = i;
            break; // stop scanning at the first match
        }
    }
    idx
}

fn main() {
    let data = [4, 8, -1, 7, -3];
    let r = first_neg(black_box(&data));
    println!("first_neg = {r}");
}
```

| Syntax | Meaning |
|---|---|
| `&[i32]` | shared borrow of a slice (pointer + length) |
| `usize` | pointer-sized unsigned integer (`size_t`), the type of lengths and indices |
| `xs.len()` | method call; auto-borrows `xs` |
| `xs.iter().enumerate()` | iterator adapters: `iter()` yields `&i32`, `enumerate()` pairs each with its index |
| `(i, &x)` | tuple pattern: `i: usize`, and `&x` dereferences the `&i32` so `x: i32` |
| `break;` | leave the `for` loop; execution continues after it, at `idx` |
| `idx` | implicit tail-expression return |

Common boilerplate (see [../README.md](../README.md#common-boilerplate)):
- `#[unsafe(no_mangle)]` - keep the plain symbol name `first_neg`.
- `#[inline(never)]` - keep the function out-of-line.
- `std::hint::black_box(x)` - hides the array from the optimizer.
- `println!` - type-checked formatting macro.

## In HIR

HIR (High-level IR) is the program after name resolution and desugaring; type checking runs on it,
but the inferred types live in side tables, so HIR still looks like untyped Rust. From `main.hir`:

```
            match into_iter(xs.iter().enumerate()) {
                mut iter =>
                    loop {
                        match next(&mut iter) {
                            None {} => break,
                            Some {  0: (i, &x) } => {
                                if x < 0 {
                                    idx = i;
                                    break; // stop scanning at the first match
                                }
                            }
                        }
                    },
            };
```

The `for` loop is desugared into `match into_iter(..) { mut iter => loop { match next(&mut iter) {..} } }`,
so this HIR contains two `break`s that target the same `loop`: the compiler-generated `None {} => break`
that ends the iteration normally, and the user's `break;` inside the `Some` arm that exits early. Both
are plain value-less `break`s (in a `for` there is no way to carry a value). In MIR below, both become a
`goto` to the same block after the loop.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) From `main.mir`:

```
    bb0: {
        _2 = PtrMetadata(copy _1);
        _5 = core::slice::<impl [i32]>::iter(copy _1) -> [return: bb1, unwind continue];
    }
    ...
    bb5: {
        _9 = discriminant(_7);
        switchInt(move _9) -> [0: bb9, 1: bb7, otherwise: bb6];
    }
    ...
    bb7: {
        _10 = copy (((_7 as Some).0: (usize, &i32)).0: usize);
        _13 = no_retag copy (((_7 as Some).0: (usize, &i32)).1: &i32);
        _11 = copy (*_13);
        _12 = Lt(copy _11, const 0_i32);
        switchInt(move _12) -> [0: bb4, otherwise: bb8];
    }

    bb8: {
        _2 = copy _10;
        goto -> bb9;
    }

    bb9: {
        _0 = copy _2;
        return;
    }
```

- `xs.len()` was inlined as `PtrMetadata(copy _1)`: the length stored in the fat pointer.
- The tuple pattern `(i, &x)` is two field projections out of the `Some` payload plus a deref.
- `break` is just `goto -> bb9` - the same block the `None` edge of the loop goes to (the loop exit).
  The `if`'s false edge goes back to `bb4` (the `next()` call), i.e. the next iteration.

## In LLVM IR

**O0**: `bb8` is the `break`: store `i` and branch to the exit block `bb9`:

```llvm
bb7:                                              ; preds = %bb4
  %i = load i64, ptr %_7, align 8
  %11 = getelementptr inbounds i8, ptr %_7, i64 8
  %_13 = load ptr, ptr %11, align 8
  %x = load i32, ptr %_13, align 4
  %_12 = icmp slt i32 %x, 0
  br i1 %_12, label %bb8, label %bb4

bb9:                                              ; preds = %bb8, %bb4
  %_0 = load i64, ptr %idx, align 8
  ret i64 %_0

bb8:                                              ; preds = %bb7
  store i64 %i, ptr %idx, align 8
  br label %bb9
```

**O2**: the loop has two exits into `bb7`; the `phi` picks the result per exit: the `break` edge from
`%bb4` gives the counter, the end-of-slice edge gives `%xs.1` (the length):

```llvm
bb4:                                              ; preds = %start, %bb1
  %iter.sroa.0.09 = phi ptr [ %_16.i.i, %bb1 ], [ %xs.0, %start ]
  %iter.sroa.7.08 = phi i64 [ %_9.0.i, %bb1 ], [ 0, %start ]
  %x = load i32, ptr %iter.sroa.0.09, align 4, !noundef !12
  %_10 = icmp slt i32 %x, 0
  br i1 %_10, label %bb7, label %bb1

bb7:                                              ; preds = %bb4, %bb1, %start
  %idx.sroa.0.0 = phi i64 [ %xs.1, %start ], [ %iter.sroa.7.08, %bb4 ], [ %xs.1, %bb1 ]
  ret i64 %idx.sroa.0.0
```

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
