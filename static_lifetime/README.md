# `'static`

`'static` is the longest lifetime: a reference `&'static T` is valid for the entire run of the
program. String literals are `&'static str` (their bytes are baked into the binary), as are
references to `static` items. As a bound, `T: 'static` means the type holds no borrow shorter than
`'static` (it may own data, e.g. `String`); `std::thread::spawn` requires `F: 'static` for that
reason. Like every lifetime, `'static` is checked entirely by the borrow checker and then erased.

## Example

`pick_greeting` returns `&'static str` without taking any reference as input: legal only because
the strings live in the `static GREETINGS` table. `main` then moves the result into a spawned
thread, which compiles because the captured `&str` is `'static`.

## In LLVM IR

There is no IR for the lifetime itself; lifetimes are erased after borrow checking. What `'static`
*corresponds to* is visible: the data lives in module-level `constant` globals (main.O2.ll):

```llvm
@alloc_1a2b9f3efbe1a8edd339fa75af2334ed = private unnamed_addr constant [5 x i8] c"hello", align 1, ...
@alloc_740efbcd7be34da3a59b0df500843002 = private unnamed_addr constant [3 x i8] c"bye", align 1, ...
@_RNvCskCv7mjBZtxC_4main9GREETINGS = internal unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }>
    <{ ptr @alloc_1a2b..., [8 x i8] c"\05\00...", ptr @alloc_740e..., [8 x i8] c"\03\00..." }>, ...
```

The function just loads a `{ ptr, len }` fat pointer out of that global - a pointer into
read-only data that never gets freed, which is exactly why it may outlive everything:

```llvm
define dso_local { ptr, i64 } @pick_greeting(i64 noundef %i) ... {
  %_3 = and i64 %i, 1
  %0 = getelementptr inbounds nuw [16 x i8], ptr @_RNvCskCv7mjBZtxC_4main9GREETINGS, i64 %_3
  %_0.0 = load ptr, ptr %0, align 8, !nonnull !35, !noundef !35
  ...
  ret { ptr, i64 } %3
}
```

At O0 there is also a bounds check (`icmp ult i64 %_3, 2` + `panic_bounds_check`); O2 removes it
since `i & 1 < 2` always holds. Neither has anything to do with `'static`: the returned value is
an ordinary `ptr`, identical to what a short-lived `&str` would compile to.

## Build

    make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
    make run
