# `extern`

`extern` is about foreign ABIs and linkage. `extern "C" { ... }` blocks *declare* functions (and
statics) defined outside Rust; in edition 2024 the block must be written `unsafe extern`, because
the declaration itself is an unchecked promise that the signature is right. Each item is `unsafe`
to call by default, or can be marked `safe` when it has no preconditions. `extern "C" fn f()`
*defines* a Rust function with the C calling convention (callable from C, usually combined with
`#[unsafe(no_mangle)]`). The same keyword also appears in `extern crate` (link an external
crate, rarely needed since 2018).

## Example

- `unsafe extern "C" { safe fn abs(i32) -> i32; fn strlen(*const c_char) -> usize; }` declares
  two libc functions (libc is already linked by std, so there is no C build step).
- `pub extern "C" fn c_magnitude(x, s)` (demo function) returns `abs(x) + strlen(s)`: `abs` is
  called directly, `strlen` needs `unsafe { }`.
- `main` prints `10` for `(-5, "hello")`.

## In LLVM IR

The extern block becomes plain LLVM *declarations* (no body), resolved by the linker (main.O0.ll):

```llvm
declare i64 @strlen(ptr) unnamed_addr #5
declare i32 @abs(i32) unnamed_addr #5
```

Unmangled names, as in C. The `extern "C" fn` definition is an ordinary exported function using
the platform C convention (LLVM's default `ccc`, so no `cc` keyword is printed):

```llvm
define dso_local i64 @c_magnitude(i32 %x, ptr %s) unnamed_addr #3 personality ptr @rust_eh_personality !guid !24 {
start:
  %len = call i64 @strlen(ptr %s) #9
  %_5 = call i32 @abs(i32 %x) #9
  ...
panic:                                            ; preds = %start
; invoke core::panicking::panic_const::panic_const_add_overflow
  invoke void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_add_overflow(...)
          to label %unreachable unwind label %terminate

terminate:                                        ; preds = %panic
  %0 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_cannot_unwind
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking19panic_cannot_unwind() #11
```

The `terminate` landing pad is the observable effect of `extern "C"`: a panic must not unwind
across a C ABI boundary, so rustc wraps the body and aborts via `panic_cannot_unwind` instead
(use `extern "C-unwind"` to allow it). Note that `safe` vs. `unsafe` on the declarations is
invisible here - both calls look the same. At O2 LLVM recognizes the libc functions:

```llvm
define dso_local noundef i64 @c_magnitude(i32 noundef %x, ptr nofree noundef readonly captures(none) %s) ...
  %len = tail call noundef i64 @strlen(ptr noundef nonnull dereferenceable(1) %s) #9
  %_5 = tail call i32 @llvm.abs.i32(i32 %x, i1 true)
  %_4 = zext nneg i32 %_5 to i64
  %_0 = add i64 %len, %_4
  ret i64 %_0
```

`abs` is replaced by the `@llvm.abs.i32` intrinsic, and `strlen` is known to only read `%s`
(`readonly captures(none)`). The landing pad vanished because the overflow check is off in release.

## Build

```
make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
make run
```
