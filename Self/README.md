# `Self`

`Self` (capital S) is a type alias available inside `impl` and `trait` blocks (and in type
definitions) that names the implementing type. In `impl Point`, `Self` is `Point`; in a trait,
`Self` is "whatever type implements this trait" (e.g. `fn new() -> Self`), with an implicit
`?Sized` bound. It can also be used as a constructor: `Self { .. }`, `Self(..)`, `Self::Variant`.
Not to be confused with `self`, the method receiver (see `../self`).

## Example

`impl Point { fn swapped(x: i32, y: i32) -> Self { Self { x: y, y: x } } }` - an associated
function (no receiver) that builds a `Point` via `Self`. `main` calls `Point::swapped(1, 2)`.

## In LLVM IR

`Self` is purely compile-time: it is replaced by `Point` during name resolution, so the IR is
identical to writing `-> Point` / `Point { .. }`. Neither "Self" nor "Point" appears in the
IR - the 8-byte struct of two `i32`s is returned in registers as an anonymous `{ i32, i32 }`.
O0 and O2 are the same apart from `noundef`:

```llvm
define dso_local { i32, i32 } @swapped(i32 noundef %x, i32 noundef %y) unnamed_addr #3 !guid !18 {
start:
  %0 = insertvalue { i32, i32 } poison, i32 %y, 0   ; Self.x = y
  %1 = insertvalue { i32, i32 } %0, i32 %x, 1       ; Self.y = x
  ret { i32, i32 } %1
}
```

Note there is no `%self` parameter: an associated function without a receiver is a plain
function; `Point::swapped(..)` in `main` is a direct `call { i32, i32 } @swapped(...)`.

## Build

```sh
make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
make run
```
