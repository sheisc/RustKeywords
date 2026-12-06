# `struct`

`struct` defines a product type: a fixed set of fields stored together. Forms: named fields
(`struct Rect { w: u32, h: u32 }`), tuple structs (`struct P(i32, i32)`) and unit structs
(`struct U;`). With the default `repr(Rust)` the compiler may reorder fields to minimize padding;
`#[repr(C)]` fixes C layout. Field access is resolved at compile time to a fixed byte offset.

## Example

`Rect { w: u32, h: u32 }`; `area(r: &Rect) -> u32` returns `r.w * r.h`. `main` builds a `Rect`
from `black_box`ed values and prints the area.

## In LLVM IR

There is no named `%Rect` type in the IR: the struct is just 8 bytes of memory, and each field
access is a `getelementptr` by a constant byte offset (`w` at 0, `h` at 4) followed by a `load`.
O0 (with the overflow-checked multiply):

```llvm
define dso_local i32 @area(ptr align 4 %r) unnamed_addr #2 !guid !21 {
start:
  %_2 = load i32, ptr %r, align 4                       ; r.w  (offset 0)
  %0 = getelementptr inbounds i8, ptr %r, i64 4
  %_3 = load i32, ptr %0, align 4                       ; r.h  (offset 4)
  %1 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %_2, i32 %_3)
  ...
```

O2:

```llvm
define dso_local noundef i32 @area(ptr noalias nofree noundef readonly align 4 captures(none) dereferenceable(8) %r) ... {
start:
  %_2 = load i32, ptr %r, align 4, !noundef !12
  %0 = getelementptr inbounds nuw i8, ptr %r, i64 4
  %_3 = load i32, ptr %0, align 4, !noundef !12
  %_0 = mul i32 %_3, %_2
  ret i32 %_0
}
```

`dereferenceable(8)` is `size_of::<Rect>()`, `align 4` its alignment; `noalias readonly` come
from `&Rect` being a shared, immutable borrow.

## Build

```sh
make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
make run
```
