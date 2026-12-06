# `in`

`in` has one job in expressions: it separates the pattern from the iterable in `for PATTERN in EXPR`.
`EXPR` is passed to `IntoIterator::into_iter`, and each item produced by `next()` is matched against
`PATTERN`. Which items you get depends on `EXPR`'s type: for a `Vec<T>` by value you get `T` (the vector
is consumed), for `&[T]`/`&Vec<T>` you get `&T`, for `&mut Vec<T>` you get `&mut T`. (`in` also appears
in the visibility form `pub(in path)`.)

## Syntax and semantics of the example

```rust
use std::hint::black_box;

#[unsafe(no_mangle)]
#[inline(never)]
pub fn sum_slice(xs: &[i32]) -> i32 {   // xs: shared borrow of a slice (pointer + length)
    let mut s = 0;
    for &x in xs {                      // items are &i32; pattern `&x` dereferences => x: i32
        s += x;
    }
    s
}

fn main() {
    let data = [1, 2, 3, 4, 5];               // array, type [i32; 5], on the stack
    let r = sum_slice(black_box(&data));      // &[i32; 5] coerces to &[i32]
    println!("sum_slice([1..=5]) = {r}");
}
```

| Syntax | Meaning |
|---|---|
| `&[i32]` | shared reference to a slice: a "fat pointer" `(ptr, len)`, like `std::span<const int>`; read-only |
| `[1, 2, 3, 4, 5]` | fixed-size array `[i32; 5]` (size is part of the type, like `int[5]`) |
| `&data` | borrow the array; the borrow checker guarantees `data` outlives the borrow and isn't mutated meanwhile |
| `&[i32; 5]` -> `&[i32]` | *unsized coercion*: the compiler adds the length 5 to the pointer |
| `for &x in xs` | `xs` yields `&i32`; the reference pattern `&x` matches through it and copies the `i32` into `x` |
| `s += x;` / `s` | mutate the accumulator / implicit tail-expression return |

Common boilerplate (see [../README.md](../README.md#common-boilerplate)):
- `#[unsafe(no_mangle)]` - keep the plain symbol name `sum_slice`.
- `#[inline(never)]` - keep the function out-of-line.
- `std::hint::black_box(x)` - hides the array contents from the optimizer.
- `println!` - type-checked formatting macro.

## In HIR

HIR (High-level IR) is the program after name resolution and desugaring; type checking runs on it,
but the inferred types live in side tables, so HIR still looks like untyped Rust. From `main.hir`:

```
fn sum_slice(xs: &'_ [i32])
    ->
        i32 {
    let mut s = 0;
    {
        let _t =
            match into_iter(xs) {
                mut iter =>
                    loop {
                        match next(&mut iter) {
                            None {} => break,
                            Some {  0: &x } => { s += x; }
                        }
                    },
            };
        _t
    };
    s
}
```

`in` disappears in HIR, because the whole `for` is desugared: the expression to the right of `in`
(`xs`) becomes the argument of `into_iter(xs)`, and the pattern to the left (`&x`) becomes the
`Some { 0: &x }` arm of the `match next(&mut iter)` inside a `loop`. So `in` is pure syntax that
separates "what to iterate" from "how to bind each item". Also note the elided lifetime made explicit:
`&[i32]` is printed as `&'_ [i32]`. In MIR below, the `&x` pattern becomes a dereference of the `&i32`
returned by `next`.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) From `main.mir`:

```
fn sum_slice(_1: &[i32]) -> i32 {
    debug xs => _1;
    ...
    bb0: {
        _2 = const 0_i32;
        _3 = <&[i32] as IntoIterator>::into_iter(copy _1) -> [return: bb1, unwind continue];
    }
    ...
    bb2: {
        _6 = &mut _4;
        _5 = <std::slice::Iter<'_, i32> as Iterator>::next(copy _6) -> [return: bb3, unwind continue];
    }

    bb3: {
        _7 = discriminant(_5);
        switchInt(move _7) -> [0: bb6, 1: bb5, otherwise: bb4];
    }
    ...
    bb5: {
        _10 = no_retag copy ((_5 as Some).0: &i32);
        _8 = copy (*_10);
        _9 = AddWithOverflow(copy _2, copy _8);
```

- The expression after `in` is the argument of `<&[i32] as IntoIterator>::into_iter`; the result is a
  `std::slice::Iter<'_, i32>` (`'_` is an elided lifetime tied to `xs`). `copy _1`: shared references are
  `Copy`.
- `next()` returns `Option<&i32>`; `discriminant` + `switchInt` selects `None` (0, exit) or `Some` (1).
- The pattern `&x` is `_8 = copy (*_10)`: take the `&i32` payload and dereference it.

## In LLVM IR

**O0**: the slice argument is two IR parameters (`%xs.0` pointer, `%xs.1` length). `Option<&i32>` is a
single pointer where null means `None` (niche optimization), so the discriminant is a null test:

```llvm
  store ptr %2, ptr %_5, align 8
  %3 = load ptr, ptr %_5, align 8
  %4 = ptrtoint ptr %3 to i64
  %5 = icmp eq i64 %4, 0
  %_7 = select i1 %5, i64 0, i64 1
  %6 = trunc nuw i64 %_7 to i1
  br i1 %6, label %bb5, label %bb6

bb5:                                              ; preds = %bb2
  %_10 = load ptr, ptr %_5, align 8
  %x = load i32, ptr %_10, align 4
```

**O2**: the iterator is two pointers (`%iter.sroa.0.03` walks to the end pointer `%_10`), and the loop is
vectorized with `<4 x i32>` adds; the scalar remainder loop is:

```llvm
bb3:                                              ; preds = %bb3.preheader7, %bb3
  %s.sroa.0.04 = phi i32 [ %11, %bb3 ], [ %s.sroa.0.04.ph, %bb3.preheader7 ]
  %iter.sroa.0.03 = phi ptr [ %_23, %bb3 ], [ %iter.sroa.0.03.ph, %bb3.preheader7 ]
  %_23 = getelementptr inbounds nuw i8, ptr %iter.sroa.0.03, i64 4
  %x = load i32, ptr %iter.sroa.0.03, align 4, !noundef !12
  %11 = add i32 %x, %s.sroa.0.04
  %_17 = icmp eq ptr %_23, %_10
  br i1 %_17, label %bb2, label %bb3, !llvm.loop !23
```

The `&[i32]` parameter gets `noalias ... readonly` at O2: a shared borrow guarantees nobody mutates it.

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
