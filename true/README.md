# `true`

`true` is one of the two literals of the primitive type `bool` (a keyword, not a
constant or enum variant). A `bool` is one byte whose only valid bit patterns are
`0x00` (`false`) and `0x01` (`true`); any other value is undefined behavior. `true as u8`
is `1`. Conditions in `if`/`while` must be `bool` - there's no truthiness for integers.

## Example

`is_adult(age)` returns the literal `true` when `age >= 18`, otherwise `false`. `main`
prints `is_adult(20) = true, true as u8 = 1`.

## In LLVM IR

A `bool` value in a register is `i1` (`true` = `1`); in memory it is an `i8` (`1`), and
it's converted with `trunc nuw` on load. At O0, the returned value goes through a one-byte
stack slot, so `return true` is literally `store i8 1`:

```llvm
define dso_local zeroext i1 @is_adult(i32 %age) unnamed_addr #2 !guid !21 {
start:
  %_0 = alloca [1 x i8], align 1
  %_2 = icmp uge i32 %age, 18
  br i1 %_2, label %bb1, label %bb2

bb2:                                              ; preds = %start
  store i8 0, ptr %_0, align 1
  br label %bb3

bb1:                                              ; preds = %start
  store i8 1, ptr %_0, align 1
  br label %bb3

bb3:                                              ; preds = %bb1, %bb2
  %0 = load i8, ptr %_0, align 1
  %1 = trunc nuw i8 %0 to i1
  ret i1 %1
}
```

`zeroext i1` tells the ABI the result is passed as a zero-extended byte (0 or 1).
At O2 LLVM sees "if cond then true else false" is just `cond`, so the literal disappears
into the comparison result:

```llvm
define dso_local noundef zeroext i1 @is_adult(i32 noundef %age) unnamed_addr #3 !guid !19 {
start:
  %_2 = icmp ugt i32 %age, 17
  ret i1 %_2
}
```

## Build

    make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
    make run
