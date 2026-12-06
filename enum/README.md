# `enum`

`enum` defines a sum type (tagged union): a value is exactly one of the listed variants, and
each variant may carry its own data (unit, tuple or struct-like). In memory it is a discriminant
(tag) plus room for the largest payload, unless a niche lets the compiler hide the tag (e.g.
`Option<&T>` uses the null pointer). `match` on an enum must be exhaustive.

## Example

`enum Shape { Empty, Square(u32), Rect(u32, u32) }`; `area(&Shape)` `match`es on it.
`main` builds one of each and prints their areas.

## In LLVM IR

The layout appears in the O0 IR as `%Shape = type { i32, [2 x i32] }`: an `i32` tag and space
for two `u32`s (12 bytes). `match` loads the tag and `switch`es; each arm reads its payload at
offset 4/8. O0:

```llvm
  %0 = load i32, ptr %s, align 4
  %_2 = zext i32 %0 to i64
  switch i64 %_2, label %bb1 [
    i64 0, label %bb4          ; Empty
    i64 1, label %bb3          ; Square(a)
    i64 2, label %bb2          ; Rect(w, h)
  ]

bb1:                                              ; preds = %start
  unreachable                  ; no other tag can exist
...
bb2:
  %w = getelementptr inbounds i8, ptr %s, i64 4
  %h = getelementptr inbounds i8, ptr %s, i64 8
```

O2 adds `!range` on the tag load (only 0..=2 is valid) and merges arms with a `phi`. Note the
`Empty` arm reuses the tag value `%0` itself (which is 0 on that path) as the result:

```llvm
  %0 = load i32, ptr %s, align 4, !range !20, !noundef !12
  switch i32 %0, label %default.unreachable1 [
    i32 0, label %bb5
    i32 1, label %bb3
    i32 2, label %bb2
  ]
...
bb5:
  %_0.sroa.0.0 = phi i32 [ %_8.0, %bb2 ], [ %_10.0, %bb3 ], [ %0, %start ]
  ret i32 %_0.sroa.0.0
```

The parameter is `dereferenceable(12)`: `size_of::<Shape>()`.

## Build

```sh
make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
make run
```
