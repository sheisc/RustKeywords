# `where`

A `where` clause lists constraints on generic parameters (or on any type, e.g.
`where Vec<T>: Debug`) after the signature, instead of inline in `<...>`. It is used on
functions, impls, traits, structs and enums. `fn f<T>(x: T) where T: Copy` means exactly the same
as `fn f<T: Copy>(x: T)`; it only improves readability and allows bounds that can't be written
inline. Bounds are checked at compile time; violating them is a type error at the call site.

## Example

`sum3<T>(a, b, c) -> T where T: Add<Output = T> + Copy` returns `a + b + c`. `main` calls it with
`u32` and `f64`. Being generic it can't be `no_mangle`; find its instances with `grep 4sum3`
(v0 mangling: `...4sum3mE...` = `sum3::<u32>`, `...4sum3dE...` = `sum3::<f64>`).

## In LLVM IR

`where` leaves nothing behind. What you see is monomorphization: one function per concrete `T`,
with `+` resolved through the bound to the concrete `Add` impl. O0:

```llvm
define internal i32 @_RINvCsgUQ5dFs6yWl_4main4sum3mEB2_(i32 %a, i32 %b, i32 %c) ... {
start:
; call <u32 as core::ops::arith::Add>::add
  %_4 = call i32 @_RNvXs1_NtNtCsiNekjdl96nZ_4core3ops5arithmNtB5_3Add3addCsgUQ5dFs6yWl_4main(i32 %a, i32 %b, ...)
; call <u32 as core::ops::arith::Add>::add
  %_0 = call i32 @_RNvXs1_..._3Add3add...(i32 %_4, i32 %c, ...)
  ret i32 %_0
}

define internal double @_RINvCsgUQ5dFs6yWl_4main4sum3dEB2_(double %a, double %b, double %c) ... {
; call <f64 as core::ops::arith::Add>::add
...
```

O2: the `Add::add` calls are inlined to raw `add`/`fadd`, and since each instance is
`internal` with constant `b`, `c` at the only call site, LLVM even dropped those parameters:

```llvm
define internal fastcc noundef i32 @_RINvCsd5EuZrOPovi_4main4sum3mEB2_(i32 noundef %a) ... {
start:
  %_3.0.i1 = add i32 %a, 5
  ret i32 %_3.0.i1
}

define internal fastcc noundef double @_RINvCsd5EuZrOPovi_4main4sum3dEB2_(double noundef %a) ... {
start:
  %_0.i = fadd double %a, 2.000000e+00
  %_0.i1 = fadd double %_0.i, 3.000000e+00
  ret double %_0.i1
}
```

Writing the bound inline (`<T: Add<Output = T> + Copy>`) produces the same IR.

## Build

```sh
make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
make run
```
