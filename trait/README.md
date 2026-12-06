# `trait`

`trait` declares a set of items (methods, associated types, constants) that types can implement
with `impl Trait for Type`. Traits are used as bounds on generics (`T: Area`), giving **static
dispatch**: each generic function is monomorphized per concrete type and calls are direct. They
can also be used as `dyn Trait` objects for dynamic dispatch (see `../dyn`). Methods may have
default bodies.

## Example

`trait Area { fn area(&self) -> u32; }`, implemented for `Square`. The generic
`twice<T: Area>(x: &T)` calls `x.area()`. `square_twice(&Square)` (`no_mangle`) instantiates
`twice::<Square>`.

## In LLVM IR

The trait declaration emits no code. What appears is the monomorphized copy of `twice` and the
impl's `area`, both under mangled names (`grep 5twice`, `4Area4area` in `main.O0.ll`), linked by a
**direct** call - no vtable. O0:

```llvm
define dso_local i32 @square_twice(ptr align 4 %s) unnamed_addr #2 !guid !24 {
start:
; call main::twice::<main::Square>
  %_0 = call i32 @_RINvCslhBMNw9UqEO_4main5twiceNtB2_6SquareEB2_(ptr align 4 %s)
  ret i32 %_0
}

define internal i32 @_RINvCslhBMNw9UqEO_4main5twiceNtB2_6SquareEB2_(ptr align 4 %x) ... {
start:
; call <main::Square as main::Area>::area
  %_2 = call i32 @_RNvXCslhBMNw9UqEO_4mainNtB2_6SquareNtB2_4Area4area(ptr align 4 %x)
  %0 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %_2, i32 2)
  ...
```

Because the call target is known, O2 inlines everything into one function; the generic and
the trait method vanish entirely (`s.0 * s.0 * 2`):

```llvm
define dso_local noundef range(i32 0, -1) i32 @square_twice(ptr noalias ... dereferenceable(4) %s) ... {
start:
  %_3 = load i32, ptr %s, align 4, !noundef !12
  %_2 = shl i32 %_3, 1
  %_0 = mul i32 %_2, %_3
  ret i32 %_0
}
```

(The O2 file's mangled crate hash differs from O0's; grep by `twice`.)

## Build

```sh
make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
make run
```
