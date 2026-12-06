# `await`

`expr.await` (postfix, only inside an `async` fn/block/closure) waits for a future without
blocking the thread. It calls `IntoFuture::into_future(expr)`, then `poll`s the result with the
current task's `Context`: on `Poll::Ready(v)` the expression evaluates to `v`; on `Poll::Pending`
the *enclosing* future saves every local still needed into its state machine, records which
`.await` it stopped at, and itself returns `Poll::Pending`. When the executor polls again
(normally after the waker fires), execution resumes right at that `.await`. Each `.await` is a
suspension point, i.e. one extra state in the generated enum (like `co_await` in C++20, but the
frame lives inside the future value, not on the heap).

## Syntax and semantics of the example

```rust
struct YieldOnce(bool, u32);
impl Future for YieldOnce {
    type Output = u32;
    fn poll(mut self: Pin<&mut Self>, _: &mut Context) -> Poll<u32> {
        if self.0 { return Poll::Ready(self.1) }
        self.0 = true;
        Poll::Pending
    }
}
#[unsafe(no_mangle)]
#[inline(never)]
async fn add_two(a: u32, b: u32) -> u32 {
    let x = YieldOnce(false, a).await;
    let y = YieldOnce(false, b).await;
    x + y
}
fn main() {
    let mut fut = pin!(add_two(std::hint::black_box(2), std::hint::black_box(3)));
    let mut cx = Context::from_waker(Waker::noop());
    let mut polls = 1;
    let v = loop {
        if let Poll::Ready(v) = fut.as_mut().poll(&mut cx) { break v }
        polls += 1;
    };
    println!("{v} after {polls} polls");
}
```

| Syntax | Meaning |
|---|---|
| `struct YieldOnce(bool, u32);` | Tuple struct: fields are unnamed, accessed as `.0`, `.1`; `YieldOnce(false, a)` constructs one. |
| `impl Future for YieldOnce { .. }` | Implements the trait (interface) `Future` for the type. |
| `type Output = u32;` | Associated type required by the trait: what the future yields. |
| `mut self: Pin<&mut Self>` | Explicit receiver type: a pinned mutable reference to the future; `mut` lets us reassign through it. |
| `_: &mut Context` | Unused parameter (`_` pattern). |
| `if c { return .. }` | Early return; `if` needs no parentheses but always braces. |
| `self.0 = true;` | Writes through the `Pin` (allowed because `YieldOnce: Unpin`). |
| `Poll::Pending` (no `;`) | Tail expression = return value. |
| `async fn add_two(..)` | Returns a future; the body runs only when polled (see [../async](../async/README.md)). |
| `expr.await` | Suspension point; evaluates to the awaited future's `Output`. |
| `pin!(..)`, `Context::from_waker(Waker::noop())` | Pin the future on the stack; a context whose waker does nothing. |
| `let v = loop { .. break v .. };` | `loop` is an expression: `break value` makes it evaluate to `value`. |
| `if let Poll::Ready(v) = ..` | Match one enum variant and bind its payload. |
| `polls += 1` | Requires `let mut polls`. |
| `"{v} after {polls} polls"` | Inline captured variables; prints `5 after 3 polls` (Pending, Pending, Ready). |

Shared boilerplate (see [../README.md#common-boilerplate](../README.md#common-boilerplate)):
`#[unsafe(no_mangle)]` names the future's *constructor* `add_two`; `#[inline(never)]` keeps it
separate; `std::hint::black_box` hides values from the optimizer; `println!` prints a formatted line.

## In HIR

HIR (High-level IR) is the crate after macro expansion, name resolution and desugaring; type
checking runs on it, but the inferred types live in side tables, so `main.hir` still looks like
untyped Rust source. Each `.await` is desugared into an explicit poll loop inside the coroutine
closure that the `async fn` body became:

```hir
async fn add_two(a: u32, b: u32)
    ->
        /*impl Trait*/ |mut _task_context: ResumeTy|
    {
        ...
                    let x =
                        match into_future(YieldOnce(false, a)) {
                            mut __awaitee =>
                                loop {
                                    match unsafe {
                                            poll(new_unchecked(&mut __awaitee),
                                                get_context(_task_context))
                                        } {
                                        Ready {  0: result } => break result,
                                        Pending {} => { }
                                    } // suspension point 1
                                    _task_context = (yield ());
                                },
                        };
        ...
                    x + y
```

`expr.await` becomes `match into_future(expr) { mut __awaitee => loop { ... } }`: pin the awaitee
in place, `poll` it with the current context, `break result` on `Ready`, and otherwise `yield ()`;
the value passed back on resume becomes the new `_task_context`. The second `.await` (for `y`) has
the same shape. Elsewhere, `&mut Self` in `poll` gets its elided lifetime as `&'_ mut Self`. In MIR,
below, each `yield` becomes a state of the generated state machine.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) The coroutine (async) transform is one of the later
MIR passes. The
poll function `add_two::{closure#0}` starts with the computed layout: each `.await` added a
`Suspend` variant listing the fields saved in it (`_s0` = `b`, `_s1` = `x`, `_s2`/`_s3` = the
awaited `YieldOnce`s, a.k.a. `__awaitee`):

```mir
    coroutine layout {
        field _s0: u32;
        field _s1: u32;
        field _s2: YieldOnce;
        field _s3: YieldOnce;
        variant_fields = {
            Unresumed(0): [],
            Returned (1): [],
            Panicked (2): [],
            Suspend0 (3): [_s0, _s2],
            Suspend1 (4): [_s1, _s3],
        }
```

The entry block reads the state and jumps to the start (0) or to a resume point (3, 4):

```mir
        _28 = discriminant((*_29));
        switchInt(move _28) -> [0: bb20, 1: bb19, 2: bb18, 3: bb16, 4: bb17, otherwise: bb5];
```

Each `.await` is a loop: `poll` the awaitee (stored *inside* the future, `variant#3`), switch on the
returned `Poll` (0 = `Ready`, 1 = `Pending`); on `Pending`, set our own state and return:

```mir
        _6 = <YieldOnce as Future>::poll(move _7, copy _9) -> [return: bb4, unwind: bb15];
    }

    bb4: {
        _11 = discriminant(_6);
        switchInt(move _11) -> [0: bb7, 1: bb6, otherwise: bb5];
    }
...
    bb6: {
        _0 = Poll::<u32>::Pending;
        discriminant((*_29)) = 3;
        return;
    }

    bb7: {
        _12 = copy ((_6 as Ready).0: u32);
        (((*_29) as variant#4).0: u32) = copy _12;
```

`bb7` immediately saves `x` into the `Suspend1` field, because it must survive the second `.await`.
Resuming from state 3 is just `goto -> bb2` (re-poll). The final `x + y` reloads `x` from there:

```mir
        _25 = copy (((*_29) as variant#4).0: u32);
        _26 = AddWithOverflow(copy _25, copy _23);
```

## In LLVM IR

The constructor `@add_two` stores `a`, `b` and state 0 into a 28-byte future (main.O0.ll):

```llvm
define dso_local void @add_two(ptr sret([28 x i8]) align 4 %_0, i32 %a, i32 %b) unnamed_addr #2 !guid !48 {
start:
  store i32 %a, ptr %_0, align 4
  %0 = getelementptr inbounds i8, ptr %_0, i64 4
  store i32 %b, ptr %0, align 4
  %1 = getelementptr inbounds i8, ptr %_0, i64 16
  store i8 0, ptr %1, align 4
  ret void
}
```

In the poll function the MIR variant places become byte offsets: `a` @0, `b` @4, saved `b` @8,
`x` @12, state tag @16, awaitee @20. `_s2` and `_s3` share offset 20 (the `storage_conflicts`
matrix says they are never live together), hence 28 bytes. MIR `switchInt` became `switch`:

```llvm
  %1 = getelementptr inbounds i8, ptr %_1, i64 16
  %2 = load i8, ptr %1, align 4
  %_28 = zext i8 %2 to i32
  switch i32 %_28, label %bb5 [
    i32 0, label %bb20
    i32 1, label %bb19
    i32 2, label %bb18
    i32 3, label %bb16
    i32 4, label %bb17
  ]
```

`discriminant((*_29)) = 3` became `store i8 3` at offset 16, and saving `x` a store at offset 12:

```llvm
bb6:                                              ; preds = %bb4
  store i32 1, ptr %_0, align 4
  %28 = getelementptr inbounds i8, ptr %_1, i64 16
  store i8 3, ptr %28, align 4
...
bb7:                                              ; preds = %bb4
  %34 = getelementptr inbounds i8, ptr %_6, i64 4
  %result = load i32, ptr %34, align 4
  %35 = getelementptr inbounds i8, ptr %_1, i64 12
  store i32 %result, ptr %35, align 4
```

At O2 the poll function and `YieldOnce::poll` are inlined into `main`'s loop; the state machine
survives as a `switch` on the state byte:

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

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
