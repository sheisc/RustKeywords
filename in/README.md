# `in`

`in` has exactly one job in Rust: it separates the pattern from the iterable in a `for` loop,
`for PATTERN in EXPR`. The expression after `in` is converted with `IntoIterator::into_iter`, and each
item produced by `next()` is matched against the irrefutable PATTERN. What gets iterated depends on the
`IntoIterator` impl chosen: `for x in v` consumes a `Vec`, `for x in &v`/`for x in slice` yields `&T`,
`for x in &mut v` yields `&mut T`. (`in` also appears in `pub(in path)` visibility, a compile-time-only
use.) `in` itself generates no code; the code comes from the `into_iter`/`next` calls it implies.

## Example

`sum_slice(xs: &[i32])` uses `for &x in xs`. Because `xs` is `&[i32]`, the item type is `&i32`, and the
pattern `&x` on the left of `in` destructures the reference so `x: i32`. Output: `sum_slice([1..=5]) = 15`.

## In LLVM IR

**O0**: the thing after `in` goes through `<&[i32] as IntoIterator>::into_iter`, which returns the
slice iterator as a pair of pointers (start, end). Each iteration calls `Iter<i32>::next`, which returns
a pointer (`Option<&i32>` uses null for `None`). The `&x` pattern is the `load i32` through that pointer:

```llvm
; call <&[i32] as core::iter::traits::collect::IntoIterator>::into_iter
  %0 = call { ptr, ptr } @_RNvXs_...IntoIterator9into_iter...(ptr align 4 %xs.0, i64 %xs.1)
  ...
bb2:
; call <core::slice::iter::Iter<i32> as core::iter::traits::iterator::Iterator>::next
  %2 = call align 4 ptr @_RNvXs2J_...Iterator4next...(ptr align 8 %iter)
  ...
  %5 = icmp eq i64 %4, 0                ; next() == None (null)?
  ...
bb5:
  %_10 = load ptr, ptr %_5, align 8
  %x = load i32, ptr %_10, align 4      ; pattern `&x`: dereference the item
  %7 = load i32, ptr %s, align 4
  %8 = call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 %7, i32 %x)
```

**O2**: the iterator becomes a bare pointer walk (`%_10` is the end pointer, `xs.0 + len*4`), and LLVM
vectorises it: 8 `i32`s per iteration in two `<4 x i32>` accumulators, then a scalar tail loop:

```llvm
  %_10.idx = shl nuw nsw i64 %xs.1, 2
  %_10 = getelementptr inbounds nuw i8, ptr %xs.0, i64 %_10.idx
...
vector.body:
  %wide.load = load <4 x i32>, ptr %next.gep, align 4
  %wide.load6 = load <4 x i32>, ptr %6, align 4
  %7 = add <4 x i32> %wide.load, %vec.phi
  %8 = add <4 x i32> %wide.load6, %vec.phi5
...
bb3:
  %_23 = getelementptr inbounds nuw i8, ptr %iter.sroa.0.03, i64 4
  %x = load i32, ptr %iter.sroa.0.03, align 4, !noundef !12
  %11 = add i32 %x, %s.sroa.0.04
  %_17 = icmp eq ptr %_23, %_10          ; iterator reached end?
  br i1 %_17, label %bb2, label %bb3
```

Because `xs` is a shared reference, the parameter is marked `noalias readonly` - the slice cannot change
during the loop, which is part of what makes vectorisation legal.

## Build

    make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
    make run
