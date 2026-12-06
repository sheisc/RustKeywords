# `static`

`static NAME: T = expr;` declares a single global item with one fixed memory address that
lives for the whole program (`'static`). The initializer must be const-evaluable, `T` must
be `Sync` (it can be shared between threads), and statics are never dropped. Every use
refers to the same location - in contrast to `const`, which is copied into each use.
Mutable globals need either interior mutability (atomics, `Mutex`, `OnceLock`) or
`static mut`, which requires `unsafe` to access, and in edition 2024 taking references to
a `static mut` is denied by default (`static_mut_refs`). (`'static` the lifetime is a
separate topic.) Unlike C++ globals, there are no dynamic initializers/constructors.

## Syntax and semantics of the example

```rust
use std::sync::atomic::{AtomicU32, Ordering};   // import two names from one module

static GREETING: &str = "hello";                // immutable global (read-only data)
static CALLS: AtomicU32 = AtomicU32::new(0);    // mutable global via an atomic

pub fn count_call(n: u32) -> u32 {
    CALLS.fetch_add(n, Ordering::Relaxed) + n   // returns the old value, + n
}

fn main() {
    count_call(black_box(1));                   // result ignored (statement)
    let c = count_call(black_box(2));
    println!("{GREETING}: CALLS = {c}");        // hello: CALLS = 3
}
```

| Syntax | Meaning |
|---|---|
| `use a::b::{X, Y};` | brings `X` and `Y` into scope |
| `static NAME: T = ..;` | global item; type annotation is mandatory |
| `&str` | string slice: a (pointer, length) fat pointer to UTF-8 bytes; `"hello"` has type `&'static str` |
| `AtomicU32::new(0)` | a `const fn` constructor, so it can initialize a static at compile time |
| `CALLS.fetch_add(..)` | method call on a shared reference to the static (like `std::atomic<uint32_t>::fetch_add`) |
| `Ordering::Relaxed` | enum variant path; same as `std::memory_order_relaxed` |
| `{GREETING}` | format strings may capture statics too |
| `#[unsafe(no_mangle)]`, `#[inline(never)]` (on `count_call`), `black_box`, `println!` | see [common boilerplate](../README.md#common-boilerplate) |

## In HIR

HIR (High-level IR) is the source after name resolution and desugaring (macros expanded,
`for`/`while`/`if let` lowered); type checking runs on it, but the inferred types live in
side tables, so the HIR printout still looks untyped. `static` items look the same as in the source:

```
static GREETING: &'_ str = "hello";
...
static CALLS: AtomicU32 = AtomicU32::new(0);
...
    CALLS.fetch_add(n, Ordering::Relaxed) +
        n // every call touches the same memory
```

HIR keeps `static` items and their initializer expressions as written; uses like
`CALLS.fetch_add(..)` are plain name-resolved paths. The elided lifetime in `&str` is
printed as `&'_ str` (for a static it means `'static`). The grouped import
`use std::sync::atomic::{AtomicU32,Ordering,};` is kept too. The interesting step is
later: in MIR below, each initializer is evaluated at compile time and printed as an
allocation, while `CALLS` is shown with its real type `Atomic<u32>` (`AtomicU32` is a type
alias, which HIR still keeps but MIR resolves).

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) Each static has an initializer body
that is evaluated at compile time, and the result is printed as an *allocation* (the bytes that will
be placed in the binary):

```
static CALLS: Atomic<u32> = {
    let mut _0: std::sync::atomic::Atomic<u32>;

    bb0: {
        ConstEvalCounter;
        _0 = Atomic::<u32>::new(const 0_u32) -> [return: bb1, unwind continue];
    }
```

```
alloc3 (static: CALLS, size: 4, align: 4) {
    00 00 00 00                                     │ ....
}
```

A use of the static is a constant *reference to that one allocation* - never a copy:

```
fn count_call(_1: u32) -> u32 {
    debug n => _1;
    ...
    bb0: {
        _3 = const {alloc3: &Atomic<u32>};
        _4 = std::sync::atomic::Ordering::Relaxed;
        _2 = Atomic::<u32>::fetch_add(move _3, copy _1, move _4) -> [return: bb1, unwind continue];
    }

    bb1: {
        _5 = AddWithOverflow(copy _2, copy _1);
        assert(!move (_5.1: bool), "attempt to compute `{} + {}`, which would overflow", move _2, copy _1) -> [success: bb2, unwind continue];
    }
```

`_1` is `n`; `move _3` passes the `&Atomic<u32>`; the call returns to `bb1`, where `+ n`
gets the debug-build overflow `assert`. `GREETING`'s body is `_0 = const "hello";`,
backed by `alloc1` holding the 5 bytes `68 65 6c 6c 6f`.

## In LLVM IR

Each MIR allocation becomes an LLVM global (names are mangled; `internal` because they're
private to this binary crate). The immutable one is a `constant` (read-only data) holding
a `(ptr, len)` fat pointer to the `"hello"` bytes; the atomic one is a writable `global`
initialized to zero. From main.O2.ll:

```llvm
@_RNvCsbYIgBLhAi5i_4main5CALLS = internal global [4 x i8] zeroinitializer, align 4, !guid !2
@alloc_1a2b9f3efbe1a8edd339fa75af2334ed = private unnamed_addr constant [5 x i8] c"hello", align 1, !guid !3
@_RNvCsbYIgBLhAi5i_4main8GREETING = internal constant <{ ptr, [8 x i8] }> <{ ptr @alloc_1a2b9f3efbe1a8edd339fa75af2334ed, [8 x i8] c"\05\00\00\00\00\00\00\00" }>, align 8, !guid !4
```

The MIR operand `const {alloc3: &Atomic<u32>}` is just the global's address. At O0
`fetch_add` is a call receiving `@...CALLS` (`i8 0` = `Ordering::Relaxed`):

```llvm
  %_2 = call i32 @_RNvMsQ_NtNtCsiNekjdl96nZ_4core4sync6atomicINtB5_6AtomicmE9fetch_addCs85qaKtTuMr9_4main(ptr align 4 @_RNvCs85qaKtTuMr9_4main5CALLS, i32 %n, i8 0)
```

At O2 it is inlined into one atomic read-modify-write on the global (`Relaxed` maps to
LLVM's `monotonic`):

```llvm
define dso_local noundef i32 @count_call(i32 noundef %n) unnamed_addr #3 !guid !22 {
start:
  %_2 = atomicrmw add ptr @_RNvCsbYIgBLhAi5i_4main5CALLS, i32 %n monotonic, align 4
  %_0 = add i32 %_2, %n
  ret i32 %_0
}
```

(The crate hash in mangled names differs between the O0 and O2 builds.) `main` passes
`@...GREETING`'s address to the formatter: `store ptr @_RNvCsbYIgBLhAi5i_4main8GREETING, ptr %args, align 8`.

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
