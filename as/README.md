# `as`

`as` is Rust's explicit primitive cast operator (`expr as Type`). It converts between
numeric types, `bool`/`char` to integers, `u8` to `char`, raw pointers to/from integers
or other raw pointers, and fieldless enums to their discriminant. It never panics:
int->narrower int truncates, int->wider int sign- or zero-extends based on the *source*
signedness, float->int rounds toward zero and *saturates* (NaN -> 0), int->float rounds
to nearest. (`as` is also used to rename imports: `use a::b as c;`, and in
`<T as Trait>::item` qualified paths - both compile-time only.) For checked conversions
use `TryFrom`/`From`.

## Example

Three tiny functions: `narrow(300i32) as u8 == 44`, `widen(-5i8) as i64 == -5`,
`to_int(1e10f64) as i32 == 2147483647` (saturated to `i32::MAX`).

## In LLVM IR

Each cast is a single LLVM instruction, identical at O0 and O2 (there is no check to
remove). From main.O0.ll:

```llvm
define dso_local i8 @narrow(i32 %x) unnamed_addr #2 !guid !23 {
start:
  %_0 = trunc i32 %x to i8
  ret i8 %_0
}

define dso_local i64 @widen(i8 %x) unnamed_addr #2 !guid !25 {
start:
  %_0 = sext i8 %x to i64
  ret i64 %_0
}

define dso_local i32 @to_int(double %f) unnamed_addr #2 !guid !24 {
start:
  %_0 = call i32 @llvm.fptosi.sat.i32.f64(double %f)
  ret i32 %_0
}
```

- `trunc` keeps the low bits (300 = 0x12C -> 0x2C = 44).
- `sext` because the source `i8` is signed (an unsigned source would give `zext`).
- Float->int uses the *saturating* intrinsic `llvm.fptosi.sat`, not plain `fptosi`
  (whose out-of-range result is poison). That's how Rust makes `as` defined for all inputs.

At O2 the instructions are the same; LLVM only adds facts such as the range of `widen`'s
result:

```llvm
define dso_local noundef range(i64 -128, 128) i64 @widen(i8 noundef %x) unnamed_addr #3 !guid !20 {
```

## Build

    make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
    make run
