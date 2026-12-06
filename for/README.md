# `for`

`for PAT in EXPR { body }` is Rust's only "for" loop: it is an iterator loop, not a C-style counter
loop. It is syntactic sugar for roughly:

```rust
let mut iter = IntoIterator::into_iter(EXPR);
loop {
    match iter.next() { Some(PAT) => body, None => break }
}
```

It has type `()`; `break`/`continue` work, but `break` cannot carry a value. (`for` is also used in
higher-ranked trait bounds, `for<'a> Fn(&'a T)`, and in `impl Trait for Type` - those are unrelated
compile-time uses.)

## Example

`sum_to(n)` adds `1..=n` with `for i in 1..=n { total += i; }`. `sum_to(100) = 5050`.

## In LLVM IR

**O0**: you can see the desugaring exactly. `1..=n` is built with `RangeInclusive::new`, passed through
`IntoIterator::into_iter`, then the loop header `bb3` calls `Iterator::next` each time and branches on
the `Option` discriminant (`trunc ... to i1`: 1 = `Some`, 0 = `None`):

```llvm
; call <core::ops::range::RangeInclusive<u64>>::new
  call void @_RNvMs5_...RangeInclusiveyE3new...(ptr sret([24 x i8]) align 8 %_4, i64 1, i64 %n)
; call <core::ops::range::RangeInclusive<u64> as core::iter::traits::collect::IntoIterator>::into_iter
  call void @_RNvX...IntoIterator9into_iter...(ptr sret([24 x i8]) align 8 %_3, ptr align 8 %_4)
  ...
bb3:
; call <core::ops::range::RangeInclusive<u64> as core::iter::traits::iterator::Iterator>::next
  %0 = call { i64, i64 } @_RNvXsd_...Iterator4next...(ptr align 8 %iter)
  ...
  %6 = trunc nuw i64 %_8 to i1
  br i1 %6, label %bb6, label %bb7     ; Some(i) -> body, None -> break
bb6:
  %i = load i64, ptr %7, align 8
  ...
  %_10.0 = add i64 %8, %i
  %_10.1 = icmp ult i64 %_10.0, %8     ; u64 overflow check
  br i1 %_10.1, label %panic, label %bb8
bb7:
  %_0 = load i64, ptr %total, align 8
  ret i64 %_0
```

**O2**: the iterator calls are inlined and then the whole loop is *deleted*: LLVM's scalar evolution
recognises the sum of an arithmetic series and emits a closed form (computed in `i65` to avoid
intermediate overflow). Only the "empty range" check (`n == 0`) survives:

```llvm
start:
  %_0.i.not.i7 = icmp eq i64 %n, 0
  br i1 %_0.i.not.i7, label %bb5, label %bb4.preheader
bb4.preheader:
  %0 = shl i64 %n, 1
  %1 = add i64 %n, -1
  %2 = zext i64 %1 to i65
  %3 = add i64 %n, -2
  %4 = zext i64 %3 to i65
  %5 = mul i65 %2, %4
  %6 = lshr i65 %5, 1
  ...
  %9 = add i64 %8, -1
  br label %bb5
```

The iterator abstraction is zero-cost: none of `new`/`into_iter`/`next` exist at O2.

## Build

    make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
    make run
