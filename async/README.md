# `async`

`async fn f(..) -> T` and `async { .. }` blocks don't execute their body when called/evaluated.
Instead they return a value of an anonymous, compiler-generated type implementing
`Future<Output = T>`. That type is a state machine (a *coroutine*, like a C++20 coroutine frame
but stored inline, with no heap allocation): an enum holding the captured arguments, the locals
that live across `.await` points, and a state tag. The body runs only when the future is *polled*
(`Future::poll`) by an executor; futures are lazy and do nothing if dropped unpolled.
`async move { }` captures by value; `async` closures (`async || ..`) are stable since 1.85.
std has no executor, so this example includes a ~10-line `block_on` using `Waker::noop()`.

## Syntax and semantics of the example

```rust
use std::future::Future;
use std::pin::pin;
use std::task::{Context, Poll, Waker};

#[unsafe(no_mangle)]
#[inline(never)]
pub async fn double(x: u64) -> u64 { x * 2 }

fn block_on<F: Future>(fut: F) -> F::Output {
    let mut fut = pin!(fut);
    let mut cx = Context::from_waker(Waker::noop());
    loop {
        if let Poll::Ready(v) = fut.as_mut().poll(&mut cx) {
            return v;
        }
    }
}
fn main() {
    let fut = double(std::hint::black_box(21));
    println!("future is {} bytes", size_of_val(&fut));
    println!("{}", block_on(fut));
}
```

| Syntax | Meaning |
|---|---|
| `use std::task::{Context, Poll, Waker};` | Grouped import of three items. |
| `pub async fn double(x: u64) -> u64` | Really `fn double(x: u64) -> impl Future<Output = u64>`; `-> u64` is what the future eventually yields. |
| `{ x * 2 }` | Tail expression = the future's output; runs only on the first poll. |
| `fn block_on<F: Future>(fut: F) -> F::Output` | Generic function; `F: Future` is a trait bound (like a C++20 concept); `F::Output` is the trait's associated type. |
| `pin!(fut)` | Macro: moves `fut` into a local and gives a `Pin<&mut F>` - a promise it won't move again (self-referential state machines rely on that). |
| `let mut cx = ..` | Mutable local; `Context` carries the `Waker` an executor would use to get re-polled. `Waker::noop()` does nothing. |
| `loop { .. }` | Infinite loop; left by `return v`. |
| `if let Poll::Ready(v) = expr { .. }` | Pattern match on one enum variant: if `poll` returned `Ready(v)`, bind `v`. `Poll` is `enum { Ready(T), Pending }`. |
| `fut.as_mut().poll(&mut cx)` | Reborrow the `Pin<&mut F>` (so `fut` isn't consumed) and call `Future::poll`. |
| `size_of_val(&fut)` | Size in bytes of the value behind the reference (prelude function since 1.80); prints `16`. |
| `block_on(fut)` | Moves the future into the executor; prints `42`. |

Shared boilerplate (see [../README.md#common-boilerplate](../README.md#common-boilerplate)):
`#[unsafe(no_mangle)]` names the *constructor* `double`; `#[inline(never)]` keeps it a separate
function; `std::hint::black_box` hides values from the optimizer; `println!` prints a formatted line.

## In HIR

HIR (High-level IR) is the crate after macro expansion, name resolution and desugaring; type
checking runs on it, but the inferred types live in side tables, so `main.hir` still looks like
untyped Rust source. `async fn` is already desugared: its return type is printed as
`/*impl Trait*/` (an `impl Future<Output = u64>`) and its body became a coroutine closure taking the
task context:

```hir
async fn double(x: u64)
    ->
        /*impl Trait*/ |mut _task_context: ResumeTy|
    { let x = x; { let _t = { x * 2 }; _t } }
```

`let x = x;` moves the argument into the coroutine, so calling `double` only stores `x`; the body
`x * 2` runs when the future is polled. There is no `.await` here, so there is no suspension point
(no `yield`). Also visible: `pin!(fut)` expanded into `super let mut pinned: ...PinMacroHelper<_>`
plus `pin_new_unchecked_in_helper`, and `println!` expanded into `format_arguments::new(...)`. The
coroutine is turned into a state machine only later, in MIR, below.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) The `async` transform is one of those later MIR
passes, so `main.mir` shows it directly. `double` just builds the coroutine value with `x` captured, and returns:

```mir
fn double(_1: u64) -> {async fn body of double()} {
    debug x => _1;
    let mut _0: {async fn body of double()};

    bb0: {
        _0 = {coroutine@src/main.rs:11:36: 13:2 (#0)} { x: copy _1 };
        return;
    }
}
```

The body became a separate poll function `double::{closure#0}` taking `Pin<&mut Self>` and the
`&mut Context`. Its `coroutine layout` lists only the three built-in states (no `.await`, so no
suspend states); it reads the state with `discriminant(..)` and dispatches with `switchInt`:

```mir
fn double::{closure#0}(_1: Pin<&mut {async fn body of double()}>, _2: &mut Context<'_>) -> Poll<u64> {
    coroutine layout {
        variant_fields = {
            Unresumed(0): [],
            Returned (1): [],
            Panicked (2): [],
        }
...
        _7 = copy (_1.0: &mut {async fn body of double()});
        _6 = discriminant((*_7));
        switchInt(move _6) -> [0: bb6, 1: bb4, 2: bb3, otherwise: bb5];
    }

    bb1: {
        _5 = move (_4.0: u64);
        _0 = Poll::<u64>::Ready(move _5);
        discriminant((*_7)) = 1;
        return;
    }

    bb2 (cleanup): {
        discriminant((*_7)) = 2;
        resume;
    }
...
    bb4: {
        assert(const false, "`async fn` resumed after completion") -> [success: bb4, unwind continue];
    }
...
    bb6: {
        _3 = copy ((*_7).0: u64);
        _4 = MulWithOverflow(copy _3, const 2_u64);
        assert(!move (_4.1: bool), "attempt to compute `{} * {}`, which would overflow", copy _3, const 2_u64) -> [success: bb1, unwind: bb2];
    }
```

State 0 (`Unresumed`) runs the body (`bb6`), writes `Poll::Ready` into the return place `_0`, and
sets the state to 1 (`discriminant(..) = 1` is a *write* of the tag). If the multiply panics, the
`cleanup` block `bb2` marks it `Panicked` (2) before unwinding (`resume`). Polling again hits an
`assert(const false, ..)`, i.e. an unconditional panic.

## In LLVM IR

`@double` is the constructor: it writes `x` (offset 0) and the initial state tag 0 at offset 8 into
the 16-byte future returned via `sret` - no multiplication (O0; O2 is the same plus attributes):

```llvm
define dso_local void @double(ptr sret([16 x i8]) align 8 %_0, i64 %x) unnamed_addr #2 !guid !45 {
start:
  store i64 %x, ptr %_0, align 8
  %0 = getelementptr inbounds i8, ptr %_0, i64 8
  store i8 0, ptr %0, align 8
  ret void
}
```

16 bytes = 8 (`x`) + 1 (tag), rounded up to alignment 8 - what `size_of_val` printed (main.O0.ll
has `size_of_val::<main::double::{closure#0}>` doing `ret i64 16`). The poll function (mangled
`_RNCNv..4main6double0B3_`) turns MIR `discriminant` into a byte load and `switchInt` into `switch`;
the `assert(const false)` blocks became `br i1 false` to the panic calls:

```llvm
define internal { i64, i64 } @_RNCNvCs64DeK2DySwO_4main6double0B3_(ptr align 8 %_1, ptr align 8 %_2) unnamed_addr #1 personality ptr @rust_eh_personality !guid !28 {
...
  %1 = getelementptr inbounds i8, ptr %_1, i64 8
  %2 = load i8, ptr %1, align 8
  %_6 = zext i8 %2 to i32
  switch i32 %_6, label %bb5 [
    i32 0, label %bb6
    i32 1, label %bb4
    i32 2, label %bb3
  ]
...
bb4:                                              ; preds = %bb4, %start
  br i1 false, label %bb4, label %panic1
...
bb1:                                              ; preds = %bb6
  %4 = getelementptr inbounds i8, ptr %_1, i64 8
  store i8 1, ptr %4, align 8
  %5 = insertvalue { i64, i64 } { i64 0, i64 poison }, i64 %_4.0, 1
  ret { i64, i64 } %5
```

`Poll<u64>` is returned as `{ i64, i64 }` = (tag 0 = `Ready`, value). At O2 the poll function is
inlined into `main`'s `block_on` loop; `@double` itself stays a two-store constructor because of
`#[inline(never)]`.

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
