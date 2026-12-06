# `safe`

In edition 2024 every `extern` block must be written `unsafe extern "C" { ... }`: declaring foreign
items is an unchecked promise that the signatures match the real ABI. Inside such a block, each
item may be qualified `safe` or `unsafe` (default: `unsafe`). A `safe fn` can be called from safe
code with no `unsafe { }` block; a `safe static` can be read without one. `safe` is a contextual
keyword, only meaningful in this position (stable since Rust 1.82). It shifts the obligation: the
author of the block vouches that the function is sound for *all* argument values.

## Example

libc's `abs` has no preconditions, so it is declared `safe fn abs(x: i32) -> i32` and called
directly in `distance`. `labs` is declared `unsafe fn` to contrast: `main` needs `unsafe { }` for it.
No C code is built; both come from libc, which std already links.

## In LLVM IR

`safe` is purely a type-system flag; it does not change the ABI or the call. Both declarations
look identical in main.O0.ll:

```llvm
declare i64 @labs(i64) unnamed_addr #4
declare i32 @abs(i32) unnamed_addr #4
```

and the call from `distance` is an ordinary direct call:

```llvm
define dso_local i32 @distance(i32 %a, i32 %b) ... {
start:
  %_0.i = sub i32 %a, %b
  %_0 = call i32 @abs(i32 %_0.i) #6        ; #6 = { nounwind }
  ret i32 %_0
}
```

(`labs` is called the same way in `main`: `call i64 @labs(i64 %_5) #6`.)

At O2, LLVM recognizes the libc library function `abs` by name and replaces it with its intrinsic -
again nothing related to `safe`; it would happen for an `unsafe fn abs` too:

```llvm
define dso_local noundef range(i32 0, -2147483648) i32 @distance(i32 noundef %a, i32 noundef %b) ... {
start:
  %_3 = sub i32 %a, %b
  %_0 = tail call i32 @llvm.abs.i32(i32 %_3, i1 true)
  ret i32 %_0
}
```

`labs` likewise disappears from main.O2.ll entirely (no declaration left).

## Build

    make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
    make run
