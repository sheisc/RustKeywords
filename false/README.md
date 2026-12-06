# `false`

`false` is one of the two literals of the primitive type `bool`. A `bool` occupies one
byte; `false` is the bit pattern `0x00` (and `true` is `0x01`; other patterns are
undefined behavior). `false as u8` is `0`, and `bool::default()` is `false`.

## Example

`has_zero(xs)` starts with `let mut found = false;` and sets it to `true` if any element
is zero. `main` prints `has_zero([3,1,4]) = false, false as u8 = 0`.

## In LLVM IR

At O0, `found` is a one-byte stack slot; initializing it with `false` is `store i8 0`, and
reading it back is a load plus `trunc nuw` to `i1`:

```llvm
define dso_local zeroext i1 @has_zero(ptr align 4 %xs.0, i64 %xs.1) unnamed_addr #2 !guid !24 {
start:
  %_5 = alloca [8 x i8], align 8
  %iter = alloca [16 x i8], align 8
  %found = alloca [1 x i8], align 1
  store i8 0, ptr %found, align 1
  ...
bb6:                                              ; preds = %bb2
  %7 = load i8, ptr %found, align 1
  %_0 = trunc nuw i8 %7 to i1
  ret i1 %_0
  ...
bb7:                                              ; preds = %bb5
  store i8 1, ptr %found, align 1
  br label %bb2
```

At O2 the slot is promoted to SSA and `false` appears directly as the `i1` constant
`false` - as the initial value of the loop `phi`s and as the result for an empty slice
(the loop is also vectorized; trimmed here):

```llvm
bb5.preheader6:                                   ; preds = %bb5.preheader, %middle.block
  %found.sroa.0.03.ph = phi i1 [ false, %bb5.preheader ], [ %13, %middle.block ]
  ...
bb5:                                              ; preds = %bb5.preheader6, %bb5
  ...
  %14 = icmp eq i32 %x, 0
  %spec.select = select i1 %14, i1 true, i1 %found.sroa.0.03
  ...
bb4:                                              ; preds = %bb5, %middle.block, %start
  %found.sroa.0.0.lcssa = phi i1 [ false, %start ], [ %13, %middle.block ], [ %spec.select, %bb5 ]
  ret i1 %found.sroa.0.0.lcssa
```

## Build

    make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
    make run
