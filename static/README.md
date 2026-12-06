# `static`

`static NAME: T = expr;` declares a single global item with one fixed memory address that
lives for the whole program (`'static`). The initializer must be const-evaluable, `T` must
be `Sync` (it can be shared between threads), and statics are never dropped. Every use
refers to the same location - in contrast to `const`, which is copied into each use.
Mutable globals need either interior mutability (atomics, `Mutex`, `OnceLock`) or
`static mut`, which requires `unsafe` to access, and in edition 2024 taking references to
a `static mut` is denied by default (`static_mut_refs`). (`'static` the lifetime is a
separate topic.)

## Example

`GREETING: &str` is an immutable static; `CALLS: AtomicU32` is a mutable counter without
`unsafe`. `count_call(n)` does `CALLS.fetch_add(n, Relaxed) + n`. `main` calls it twice
and prints `hello: CALLS = 3`.

## In LLVM IR

Each static becomes an LLVM global (names are mangled; `internal` because they're private
to this binary crate). The immutable one is a `constant` (read-only data) holding a
`(ptr, len)` fat pointer to the `"hello"` bytes; the atomic one is a writable `global`
initialized to zero:

```llvm
@_RNvCsbYIgBLhAi5i_4main5CALLS = internal global [4 x i8] zeroinitializer, align 4, !guid !2
@alloc_1a2b9f3efbe1a8edd339fa75af2334ed = private unnamed_addr constant [5 x i8] c"hello", align 1, !guid !3
@_RNvCsbYIgBLhAi5i_4main8GREETING = internal constant <{ ptr, [8 x i8] }> <{ ptr @alloc_1a2b9f3efbe1a8edd339fa75af2334ed, [8 x i8] c"\05\00\00\00\00\00\00\00" }>, align 8, !guid !4
```

Uses refer to the global's address. At O0 `fetch_add` is a call receiving `@...CALLS`
(`i8 0` = `Ordering::Relaxed`):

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
`@...GREETING`'s address to the formatter: `store ptr @_RNvCsbYIgBLhAi5i_4main8GREETING, ptr %args`.

## Build

    make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
    make run
