# `await`

`expr.await` (postfix, only inside `async` fn/block/closure) waits for a future without blocking
the thread. It calls `IntoFuture::into_future(expr)`, then repeatedly `poll`s it with the current
task's `Context`: on `Poll::Ready(v)` the expression evaluates to `v`; on `Poll::Pending` the
*enclosing* future saves every local still needed into its state machine, records which
`.await` it stopped at, and itself returns `Poll::Pending`. When the executor polls again
(normally after the waker fires), execution resumes right at that `.await`. Each `.await` is a
suspension point, i.e. one extra state in the generated enum.

## Example

`YieldOnce` is a hand-written future that returns `Pending` on its first poll and `Ready(v)` on
the second. `add_two(a, b)` awaits two of them and returns `x + y`, so `x` must survive the second
suspension. `main` pins the future and polls it in a loop with `Waker::noop()`, counting polls:
`5 after 3 polls` (Pending, Pending, Ready).

## In LLVM IR

The constructor `@add_two` only stores `a`, `b` and state 0 into a 28-byte future. The body is the
poll function `main::add_two::{closure#0}` (mangled `_RNCNvCscSL8ULbSkA1_4main7add_two0B3_`).
In main.O0.ll it starts with a `switch` on the state byte at offset 16 - the two `.await`s added
states 3 and 4 to the built-in 0/1/2 (Unresumed/Returned/Panicked):

```llvm
define internal { i32, i32 } @_RNCNvCscSL8ULbSkA1_4main7add_two0B3_(ptr align 4 %_1, ptr align 8 %_2) ...
  %1 = getelementptr inbounds i8, ptr %_1, i64 16
  %2 = load i8, ptr %1, align 4
  %_28 = zext i8 %2 to i32
  switch i32 %_28, label %bb5 [
    i32 0, label %bb20     ; start of body
    i32 1, label %bb19     ; Returned  -> panic
    i32 2, label %bb18     ; Panicked  -> panic
    i32 3, label %bb16     ; resume at 1st .await
    i32 4, label %bb17     ; resume at 2nd .await
  ]
```

Each `.await` is a call to the inner `poll` plus a branch on its result. On `Pending` the function
stores the resume state and returns `Poll::Pending` (discriminant 1):

```llvm
bb3:
; invoke <main::YieldOnce as core::future::future::Future>::poll
  %20 = invoke { i32, i32 } @_RNvXCscSL8ULbSkA1_4mainNtB2_9YieldOnceNtNtNtCsiNekjdl96nZ_4core6future6future6Future4poll(ptr align 4 %_8, ptr align 8 %_10)
  ...
  br i1 %27, label %bb6, label %bb7
bb6:                                    ; Pending
  store i32 1, ptr %_0, align 4
  %28 = getelementptr inbounds i8, ptr %_1, i64 16
  store i8 3, ptr %28, align 4          ; remember: suspended at .await #1
  ...
  ret { i32, i32 } %33
bb7:                                    ; Ready(x)
  %result = load i32, ptr %34, align 4
  %35 = getelementptr inbounds i8, ptr %_1, i64 12
  store i32 %result, ptr %35, align 4   ; save x in the future (offset 12): it lives across .await #2
```

The second `.await` does the same with `store i8 4`, and finally reloads `x` from offset 12:

```llvm
bb13:
  %y = load i32, ptr %55, align 4
  %56 = getelementptr inbounds i8, ptr %_1, i64 12
  %_25 = load i32, ptr %56, align 4
  %_26.0 = add i32 %_25, %y
```

The inner `YieldOnce` being awaited is stored inside the outer future too (offset 20), which is why
the future is 28 bytes. At O2 the poll function and `YieldOnce::poll` are inlined into `main`'s
loop; the state machine survives as a `switch` on the state byte:

```llvm
  switch i8 %pinned.sroa.9.0.copyload, label %default.unreachable30.i [
    i8 0, label %bb3.peel
    i8 1, label %panic.i
    i8 2, label %panic1.i
    i8 3, label %bb3.i.peel
    i8 4, label %bb10.i.peel
  ]
```

## Build

```
make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
make run
```
