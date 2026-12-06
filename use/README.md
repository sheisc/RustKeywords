# `use`

`use` brings a path into scope under a local name, so `use std::cmp::max;` lets you write
`max(a, b)` instead of `std::cmp::max(a, b)`. It creates a *name binding*, nothing else: no
import at runtime, no copy, no linking step. `use path as Name` renames, `use a::{b, c}` groups,
`use a::*` glob-imports, and `pub use` re-exports a name from the current module. Imports are
scoped to the module (or block) where they appear. (`use<..>` is also precise-capture syntax in
`impl Trait` bounds - a different meaning not shown here.)

## Example

- `use std::cmp::max;` and `use std::collections::HashMap as Map;` import from std, renaming
  `HashMap` to `Map`.
- `use shapes::perimeter;` imports from our own module.
- The demo function `biggest(a, b)` returns `max(a, b) + perimeter(a, b)`; `main` stores it in a
  `Map` and prints `{"result": 27}`.

## In LLVM IR

`use` itself leaves nothing. The calls resolve to the **full** paths, which you can read back in
the mangled names and the comments rustc emits (main.O0.ll):

```llvm
define dso_local i32 @biggest(i32 %a, i32 %b) unnamed_addr #6 !guid !234 {
start:
; call core::cmp::max::<u32>
  %_3 = call i32 @_RINvNtCsiNekjdl96nZ_4core3cmp3maxmECsfnerkZZtbHL_4main(i32 %a, i32 %b)
; call main::shapes::perimeter
  %_4 = call i32 @_RNvNtCsfnerkZZtbHL_4main6shapes9perimeter(i32 %a, i32 %b)
  %_5.0 = add i32 %_3, %_4
  ...
```

Note `std::cmp::max` is really `core::cmp::max` (std re-exports it with `pub use`), and the
local name `max` is gone. Likewise `Map` appears nowhere; only `HashMap` symbols exist. At O2 both
calls are inlined:

```llvm
define dso_local noundef i32 @biggest(i32 noundef %a, i32 noundef %b) unnamed_addr #8 !guid !286 {
start:
  %_3 = tail call i32 @llvm.umax.i32(i32 %a, i32 %b)
  %_5 = add i32 %b, %a
  %_4 = shl i32 %_5, 1
  %_0 = add i32 %_4, %_3
  ret i32 %_0
}
```

`max` became `@llvm.umax.i32` and `2 * (w + h)` became `shl ..., 1`. Writing the full paths
instead of `use` would produce byte-identical IR.

## Build

```
make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
make run
```
