# `async`

`async fn f(..) -> T` and `async { .. }` blocks don't execute their body when called/evaluated.
Instead they return a value of an anonymous, compiler-generated type implementing
`Future<Output = T>`. That type is a state machine: an enum that stores the captured arguments,
plus any locals that live across `.await` points, plus a state tag. The body runs only when the
future is *polled* (`Future::poll`) by an executor; futures are lazy and do nothing if dropped
unpolled. `async move { }` captures by value; `async` closures (`async || ..`) are stable since 1.85.
std has no executor, so this example includes a ~10-line `block_on` using `Waker::noop()`.

## Example

`async fn double(x: u64) -> u64 { x * 2 }` (demo function, `#[unsafe(no_mangle)]`). `main` calls
`double(21)` - which computes nothing - prints the future's size (`16 bytes`), then `block_on`
pins it and polls until `Ready`, printing `42`.

## In LLVM IR

`@double` is not the body; it is the *constructor* of the state machine. It writes `x` and the
initial state tag 0 ("Unresumed") into the 16-byte future returned via `sret` - no multiplication:

```llvm
; main.O0.ll (O2 is the same, plus attributes)
define dso_local void @double(ptr sret([16 x i8]) align 8 %_0, i64 %x) unnamed_addr #2 !guid !45 {
start:
  store i64 %x, ptr %_0, align 8          ; captured argument at offset 0
  %0 = getelementptr inbounds i8, ptr %_0, i64 8
  store i8 0, ptr %0, align 8             ; state = 0 (Unresumed)
  ret void
}
```

16 bytes = 8 (x) + 1 (tag), rounded to alignment 8 - exactly what `size_of_val` printed
(main.O0.ll even has `size_of_val::<double::{closure}>` returning `ret i64 16`). The body lives
in the generated poll function `main::double::{closure#0}` (mangled `_RNCNv..4main6double0B3_`),
which `switch`es on the tag:

```llvm
define internal { i64, i64 } @_RNCNvCs64DeK2DySwO_4main6double0B3_(ptr align 8 %_1, ptr align 8 %_2) ...
start:
  %1 = getelementptr inbounds i8, ptr %_1, i64 8
  %2 = load i8, ptr %1, align 8
  %_6 = zext i8 %2 to i32
  switch i32 %_6, label %bb5 [
    i32 0, label %bb6        ; Unresumed: run the body
    i32 1, label %bb4        ; Returned: -> panic_const_async_fn_resumed
    i32 2, label %bb3        ; Panicked: -> panic_const_async_fn_resumed_panic
  ]
bb6:
  %x = load i64, ptr %_1, align 8
  %3 = call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %x, i64 2)
  ...
bb1:
  %4 = getelementptr inbounds i8, ptr %_1, i64 8
  store i8 1, ptr %4, align 8                                        ; state = Returned
  %5 = insertvalue { i64, i64 } { i64 0, i64 poison }, i64 %_4.0, 1  ; Poll::Ready(x*2)
  ret { i64, i64 } %5
```

`%_2` is the `&mut Context`. With no `.await` there is no suspend state, only the three built-in
ones; polling a finished future panics ("`async fn` resumed after completion"). At O2 the poll
function is inlined into `main`'s `block_on` loop; `@double` itself stays a two-store constructor
because of `#[inline(never)]`.

## Build

```
make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
make run
```
