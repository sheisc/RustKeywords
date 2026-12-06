# `crate`

`crate` is a path keyword that names the root module of the current crate, so `crate::a::b` is an
absolute path that means the same thing from any module, however deeply nested (compare `self::`
= current module, `super::` = parent). The same keyword appears in the visibility `pub(crate)`
(visible anywhere inside this crate, but not to other crates) and in `$crate` inside
`macro_rules!` (the crate where the macro was defined). It only affects name resolution.

## Example

- `pub(crate) const SCALE: u32 = 100` at the root and `mod helpers { pub fn offset() -> 7 }`.
- The demo function `deep::deeper::scaled(x)`, two modules deep, computes
  `x * crate::SCALE + crate::helpers::offset()` with absolute paths.
- `main` calls `crate::deep::deeper::scaled(3)` and prints `307`.

## In LLVM IR

Paths are resolved before codegen, so `crate::` produces nothing. The constant `SCALE` is not even
a global - it is folded into the instruction as the literal `100`, and `crate::helpers::offset`
is just a call to the function's mangled name (`main` is the crate name in the symbol):

```llvm
; main.O0.ll
define dso_local i32 @scaled(i32 %x) unnamed_addr #2 !guid !22 {
start:
  %0 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %x, i32 100)
  ...
; call main::helpers::offset
  %_4 = call i32 @_RNvNtCs5Ltv3FuYJ5K_4main7helpers6offset()
  %_5.0 = add i32 %_3.0, %_4
  %_5.1 = icmp ult i32 %_5.0, %_3.0
  br i1 %_5.1, label %panic1, label %bb3
  ...
```

At O0 each operation has the debug-profile overflow check (`umul.with.overflow`, `icmp ult` +
panic branch). At O2 the call is inlined and only the arithmetic remains:

```llvm
; main.O2.ll
define dso_local noundef i32 @scaled(i32 noundef %x) unnamed_addr #3 !guid !18 {
start:
  %_2 = mul i32 %x, 100
  %_0 = add i32 %_2, 7
  ret i32 %_0
}
```

The `pub(crate)` on `SCALE` likewise has no IR footprint.

## Build

```
make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
make run
```
