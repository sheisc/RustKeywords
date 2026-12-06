# `continue`

`continue` abandons the rest of the current loop iteration and starts the next one: in a `for` loop it
goes back to calling the iterator's `next()`, in a `while` loop it re-evaluates the condition, in a
`loop` it jumps to the top of the body. `continue 'label` does the same for a labelled outer loop. It
never carries a value, and like `break` it has type `!`.

## Example

`sum_odds(xs)` iterates `for &x in xs`; if `x` is even it `continue`s, skipping `s += x`. With
`[1..=7]` it prints `sum_odds = 16` (1+3+5+7).

## In LLVM IR

**O0**: `continue` is a branch straight back to the loop header `bb2` (the block that calls `next()`).
The header has three predecessors: entry, the normal end of the body (`bb9`), and the `continue` edge
from `bb5`:

```llvm
bb2:                                   ; preds = %bb9, %bb5, %start
; call <core::slice::iter::Iter<u32> as core::iter::traits::iterator::Iterator>::next
  %2 = call align 4 ptr @_RNvXs2J_...Iterator4next...(ptr align 8 %iter)
  ...
bb5:
  %_13 = load ptr, ptr %_5, align 8
  %x = load i32, ptr %_13, align 4
  %_10 = urem i32 %x, 2
  %_9 = icmp eq i32 %_10, 0
  br i1 %_9, label %bb2, label %bb8    ; even -> continue (back to header)
bb8:
  %7 = load i32, ptr %s, align 4
  %_12.0 = add i32 %7, %x              ; s += x  (with u32 overflow check)
  %_12.1 = icmp ult i32 %_12.0, %7
  br i1 %_12.1, label %panic, label %bb9
bb9:
  store i32 %_12.0, ptr %s, align 4
  br label %bb2
```

**O2**: the `continue` branch is gone entirely. Skipping `s += x` is the same as adding 0, so LLVM
if-converts it into a `select` (`x % 2` became `and x, 1`), and that branch-free body is then vectorised:

```llvm
bb5:
  %x = load i32, ptr %iter.sroa.0.03, align 4, !noundef !12
  %_5 = and i32 %x, 1
  %17 = icmp eq i32 %_5, 0
  %18 = select i1 %17, i32 0, i32 %x          ; continue == "add nothing"
  %spec.select = add i32 %18, %s.sroa.0.04
...
vector.body:
  %7 = and <4 x i32> %wide.load, splat (i32 1)
  %9 = icmp eq <4 x i32> %7, zeroinitializer
  %11 = select <4 x i1> %9, <4 x i32> zeroinitializer, <4 x i32> %wide.load
  %13 = add <4 x i32> %11, %vec.phi
```

## Build

    make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
    make run
