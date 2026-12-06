# `raw`

`&raw const place` and `&raw mut place` (stable since Rust 1.82) produce a raw pointer
`*const T` / `*mut T` to a place *without* creating an intermediate reference. `&mut x as *mut _`
first makes a `&mut`, which must be aligned, non-null and point to valid data - otherwise it is UB
even if never used. Raw borrows have no such requirement, so they are the right tool for
`#[repr(packed)]` fields, uninitialized memory, and `static mut`. Taking the pointer is safe; only
dereferencing it is `unsafe`. `raw` is a contextual keyword: only special after `&`.

## Example

`Packed` is `#[repr(C, packed)]`, so `val: u32` sits at offset 1 (unaligned); `&p.val` is a hard
error (E0793). `bump_packed` takes `&raw mut p.val` and uses `read_unaligned`/`write_unaligned`.
`main` also takes `&raw const p.tag`.

## In LLVM IR

A raw borrow is just address computation - a `getelementptr` to the field, no load, no check.
O0 (main.O0.ll):

```llvm
define dso_local void @bump_packed(ptr %p) ... {
start:
  %_4.i = alloca [4 x i8], align 1
  %_3.i = alloca [4 x i8], align 1
  %ptr = getelementptr inbounds i8, ptr %p, i64 1          ; &raw mut p.val  (offset 1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %_3.i, ptr align 1 %ptr, i64 4, i1 false)
  %_0.i = load i32, ptr %_3.i, align 1
  %_6.0 = add i32 %_0.i, 1
  %_6.1 = icmp ult i32 %_6.0, %_0.i                         ; overflow check (dev profile)
  ...
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ptr, ptr align 1 %_4.i, i64 4, i1 false)
```

O2 (main.O2.ll):

```llvm
define dso_local void @bump_packed(ptr noalias nofree noundef captures(none) dereferenceable(5) %p) ... {
start:
  %ptr = getelementptr inbounds nuw i8, ptr %p, i64 1
  %_6.sroa.0.0.copyload = load i32, ptr %ptr, align 1
  %_3 = add i32 %_6.sroa.0.0.copyload, 1
  store i32 %_3, ptr %ptr, align 1
  ret void
}
```

Key point: every access is `align 1`. A `&u32` would let LLVM assume `align 4`, which is the
unsoundness raw borrows avoid. Note `noalias ... dereferenceable(5)` comes from the `&mut Packed`
parameter (size 5), not from the raw pointer - raw pointers carry no such attributes.

## Build

    make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
    make run
