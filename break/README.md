# `break`

`break` immediately terminates the innermost enclosing loop (`loop`, `while`, `for`); `break 'label`
terminates a labelled outer loop or labelled block. Inside a `loop` (or a labelled block) it may carry
a value, `break value`, which becomes the value of that expression; in `while`/`for` it may not. The
`break` expression itself has type `!` (never), so it fits anywhere a value is expected.

## Example

`first_neg(xs)` scans a slice with `for (i, &x) in xs.iter().enumerate()`, and on the first negative
element stores `i` and `break`s, skipping the rest of the slice. If nothing is found, `idx` keeps
`xs.len()`. Output: `first_neg = 2`.

## In LLVM IR

**O0**: `break` is just an unconditional branch to the loop's exit block. The normal exit (iterator
returned `None`) and the `break` exit both arrive at `bb9`:

```llvm
bb7:
  %i = load i64, ptr %_7, align 8
  ...
  %x = load i32, ptr %_13, align 4
  %_12 = icmp slt i32 %x, 0
  br i1 %_12, label %bb8, label %bb4     ; if x < 0 { ... } else next iteration
bb9:                                     ; preds = %bb8, %bb4  (break, None)
  %_0 = load i64, ptr %idx, align 8
  ret i64 %_0
bb8:
  store i64 %i, ptr %idx, align 8        ; idx = i;
  br label %bb9                          ; break;
```

**O2**: the loop exit `bb7` has a `phi` with one incoming edge per way out: the empty-slice guard, the
`break` edge from `bb4` (carrying the index `i`), and the normal end-of-slice edge from `bb1`
(carrying `xs.len()`):

```llvm
bb1:
  %_16.i.i = getelementptr inbounds nuw i8, ptr %iter.sroa.0.09, i64 4
  %_9.0.i = add nuw nsw i64 %iter.sroa.7.08, 1
  %_6.i.i = icmp eq ptr %_16.i.i, %_16
  br i1 %_6.i.i, label %bb7, label %bb4
bb4:
  %iter.sroa.0.09 = phi ptr [ %_16.i.i, %bb1 ], [ %xs.0, %start ]
  %iter.sroa.7.08 = phi i64 [ %_9.0.i, %bb1 ], [ 0, %start ]
  %x = load i32, ptr %iter.sroa.0.09, align 4, !noundef !12
  %_10 = icmp slt i32 %x, 0
  br i1 %_10, label %bb7, label %bb1     ; x < 0 -> break
bb7:
  %idx.sroa.0.0 = phi i64 [ %xs.1, %start ], [ %iter.sroa.7.08, %bb4 ], [ %xs.1, %bb1 ]
  ret i64 %idx.sroa.0.0
```

Note that, unlike the `in`/`continue` examples, this loop is *not* vectorised: the early exit
(`break`) makes the trip count data-dependent.

## Build

    make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
    make run
