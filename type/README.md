# `type`

`type Name = Existing;` declares a type **alias**: another name for the same type, not a new
type (for a distinct type use a newtype struct, `struct Meters(u32);`). Aliases may be generic
(`type Result<T> = std::result::Result<T, MyError>;`). Inside traits, `type Item;` declares an
associated type, which implementors define with `type Item = ...;`.

## Example

`type Meters = u32;` and `fn double(m: Meters) -> Meters`. `main` passes a plain `u32` to it,
which compiles because `Meters` *is* `u32`.

## In LLVM IR

Nothing. Aliases are resolved during type checking; the name `Meters` does not occur anywhere
in either `.ll` file (`grep -c Meters *.ll` gives 0). The function is exactly what you'd get
writing `u32`:

```llvm
define dso_local i32 @double(i32 %m) unnamed_addr #2 !guid !21 {
start:
  %0 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %m, i32 2)
  ...
```

O2 (no overflow checks; multiply by 2 becomes a shift):

```llvm
define dso_local noundef range(i32 0, -1) i32 @double(i32 noundef %m) unnamed_addr #3 !guid !18 {
start:
  %_0 = shl i32 %m, 1
  ret i32 %_0
}
```

(`range(i32 0, -1)` = result is never 0xFFFFFFFF, since `x << 1` is always even.)

## Build

```sh
make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
make run
```
