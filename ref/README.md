# `ref`

`ref` is a binding-mode annotation inside a pattern: `ref x` binds `x` as a shared
reference (`&T`) to the matched place instead of moving or copying the value into `x`;
`ref mut x` binds a mutable reference (`&mut T`). It is the pattern-side counterpart of
`&` in expressions. Since Rust 2018's "default binding modes" (match ergonomics), matching
a reference with a non-reference pattern (`let (name, _) = pair;` where `pair: &(..)`)
binds by reference automatically, so `ref` is now mostly needed when matching a place by
value. In edition 2024, writing `ref` explicitly *inside* a pattern that is already in
by-reference default mode is an error.

## Example

- `name_len(&(String, u32))`: `let (ref name, _) = *pair;` borrows the `String` out of
  the tuple; without `ref` this would try to move a `String` out of a borrow and fail.
- `add_one(&mut Option<u32>)`: `if let Some(ref mut v) = *opt` gets `&mut u32` into the
  Option's payload and increments it in place.
- `main` prints `ferris has len 6; o = Some(42)`; `pair` is still usable (not moved).

## In LLVM IR

`ref` is compile-time only: it decides whether the binding is the value or its address.
Binding "by reference" simply means using the pointer to the place; there is no copy.
`name` is a pointer to the tuple's first field (offset 0), so at O0 the pointer `%pair`
is handed straight to `String::len`:

```llvm
define dso_local i64 @name_len(ptr align 8 %pair) unnamed_addr #2 !guid !60 {
start:
; call <alloc::string::String>::len
  %_0 = call i64 @_RNvMNtCs5SeityxpVkl_5alloc6stringNtB2_6String3lenCsdSChkX2FisK_4main(ptr align 8 %pair)
  ret i64 %_0
}
```

For `ref mut v`, `v` is a `getelementptr` to the payload (offset 4, after the
discriminant) and the increment writes through it:

```llvm
bb1:                                              ; preds = %start
  %v = getelementptr inbounds i8, ptr %opt, i64 4
  %4 = load i32, ptr %v, align 4
  %_4.0 = add i32 %4, 1
  ...
bb2:                                              ; preds = %bb1
  store i32 %_4.0, ptr %v, align 4
```

At O2 `name_len` is inlined down to one load of the String's length field (offset 16):

```llvm
  %0 = getelementptr inbounds nuw i8, ptr %pair, i64 16
  %_0 = load i64, ptr %0, align 8, !noundef !16
```

## Build

    make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
    make run
