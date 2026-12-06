# `move`

`move` before a closure (`move |x| ...`) or async block (`async move { }`) makes it capture every
variable it uses **by value** instead of by reference. For non-`Copy` types this moves ownership
into the closure: the original binding is unusable afterwards (E0382), and the value is dropped
when the closure is dropped. For `Copy` types it copies. It is needed whenever the closure
outlives the current stack frame - returning it, boxing it as `'static`, or passing it to
`std::thread::spawn`. `move` changes how data is captured, not which traits (`Fn`/`FnMut`/
`FnOnce`) the closure implements - this one is still `Fn` because it only reads `name`.

## Example

`make_counter(name: String)` returns `Box<dyn Fn(u32) -> usize>` built from
`move |n| name.len() * n`. Without `move`, the closure would borrow the local `name`, which dies
at the function's end (E0373). `main` calls `f(3)` and prints `18` (`"ferris".len() * 3`).

## In LLVM IR

The closure is a struct whose fields are the captures. With `move`, it holds the `String` itself
(24 bytes: cap, ptr, len), not a pointer to it. `make_counter` copies the String's 24 bytes into
the closure and then into the new box (main.O0.ll):

```llvm
define dso_local { ptr, ptr } @make_counter(ptr align 8 %name) ... {
start:
  %_3 = alloca [24 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_3, ptr align 8 %name, i64 24, i1 false)
; invoke alloc::boxed::box_new_uninit
  %_3.i = invoke ptr @_RNvNtCs5SeityxpVkl_5alloc5boxed14box_new_uninitCsdu9wxj118Ya_4main(i64 8, i64 24)
  ...
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_3.i, ptr align 8 %_3, i64 24, i1 false)
  %11 = insertvalue { ptr, ptr } poison, ptr %_3.i, 0
  %12 = insertvalue { ptr, ptr } %11, ptr @vtable.1, 1
  ret { ptr, ptr } %12
```

A move is just a bitwise copy (`memcpy`, no heap copy of the characters); the compiler then
treats the source as dead, so `make_counter` never drops `name`. Ownership is visible in the
vtable: its first entry is the closure's drop glue, and size/align are 24/8:

```llvm
@vtable.1 = private unnamed_addr constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNCNvCsdu9wxj118Ya_4main12make_counter0EBF_, [16 x i8] c"\18\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ...
```

and that drop glue drops the captured `String`:

```llvm
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNCNvCsdu9wxj118Ya_4main12make_counter0EBF_(ptr align 8 %_1) ... {
start:
; call core::ptr::drop_glue::<alloc::string::String>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtCs5SeityxpVkl_5alloc6string6StringECsdu9wxj118Ya_4main(ptr align 8 %_1)
```

At O2 the memcpys become three loads/stores of the String's fields into the `__rust_alloc`'d box,
and the closure body reads `len` from offset 16 of its own environment (`%_1`), not via a pointer
to `main`'s stack:

```llvm
define internal noundef i64 @_RNCNvCsa2klKlXorhh_4main12make_counter0B3_(ptr noalias ... dereferenceable(24) %_1, i32 noundef %n) ...
start:
  %0 = getelementptr inbounds nuw i8, ptr %_1, i64 16
  %_3 = load i64, ptr %0, align 8, !noundef !11
```

## Build

```
make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
make run
```
