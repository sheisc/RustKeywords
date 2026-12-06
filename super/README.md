# `super`

`super` is a relative path keyword meaning "the parent of the current module". Inside
`crate::outer::inner`, `super::bonus` is `crate::outer::bonus`, and it chains:
`super::super::base` is `crate::base`. It is commonly used as `use super::*;` in a `mod tests`
block, and in the visibility `pub(super)`. Because a child module may see all items of its
ancestors, `super::` can reach even *private* items of the parent. It is resolved at compile time.

## Example

- `fn base() -> 40` (private, crate root) and `outer::bonus() -> 2`.
- The demo function `outer::inner::total(x)` returns `x + super::bonus() + super::super::base()`.
- `main` prints `43` for `x = 1`.

## In LLVM IR

`super` is gone; the calls target the resolved absolute paths, visible in the mangled names and
in rustc's comments (main.O0.ll):

```llvm
define dso_local i32 @total(i32 %x) unnamed_addr #2 !guid !23 {
start:
; call main::outer::bonus
  %_3 = call i32 @_RNvNtCs2KnI5vFGf3I_4main5outer5bonus()
  %_4.0 = add i32 %x, %_3
  %_4.1 = icmp ult i32 %_4.0, %x
  br i1 %_4.1, label %panic, label %bb2

bb2:                                              ; preds = %start
; call main::base
  %_5 = call i32 @_RNvCs2KnI5vFGf3I_4main4base()
  ...
```

The callees are ordinary `internal` functions (`define internal i32 @_RNvCs2KnI5vFGf3I_4main4base()`):
`base` being private to the root did not stop the grandchild from calling it. At O2 both
callees are inlined and their constants folded (2 + 40):

```llvm
define dso_local noundef i32 @total(i32 noundef %x) unnamed_addr #3 !guid !18 {
start:
  %_0 = add i32 %x, 42
  ret i32 %_0
}
```

## Build

```
make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
make run
```
