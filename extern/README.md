# `extern`

`extern` is about foreign ABIs and linkage. `extern "C" { ... }` blocks *declare* functions (and
statics) defined outside Rust - the equivalent of a C prototype in a header. In edition 2024 the
block must be written `unsafe extern`, because the declaration itself is an unchecked promise that
the signature is right. Each item is `unsafe` to call by default, or can be marked `safe` when it is
sound for *every* input. `extern "C" fn f()` *defines* a Rust function with the C calling
convention (callable from C, usually combined with `#[unsafe(no_mangle)]`). The keyword also appears
in `extern crate` (link an external crate, rarely needed since 2018).

## Syntax and semantics of the example

```rust
use std::ffi::c_char;
unsafe extern "C" {
    safe fn fabs(x: f64) -> f64;
    fn strlen(s: *const c_char) -> usize;
}
#[unsafe(no_mangle)]
#[inline(never)]
pub extern "C" fn c_magnitude(x: f64, s: *const c_char) -> usize {
    let len = unsafe { strlen(s) };
    fabs(x) as usize + len
}
fn main() {
    let x = std::hint::black_box(-5.0);
    let s = std::hint::black_box(c"hello".as_ptr());
    println!("{}", c_magnitude(x, s));
}
```

| Syntax | Meaning |
|---|---|
| `use std::ffi::c_char;` | Imports the type alias for C `char` (`i8` on x86-64 Linux). |
| `unsafe extern "C" { .. }` | Declarations of foreign functions with the C ABI; libc is already linked by std, so there is no C build step. |
| `safe fn fabs(..)` | Callable without `unsafe`: `fabs` is defined for every `double`. (C's `abs` would not qualify: `abs(INT_MIN)` is UB.) |
| `fn strlen(s: *const c_char) -> usize;` | Default: an `unsafe` function - it needs a valid NUL-terminated pointer. `*const T` is a raw pointer (`const T*`), `usize` is `size_t`. |
| `pub extern "C" fn c_magnitude(..)` | A Rust function using the C calling convention: `size_t c_magnitude(double, const char*)`. |
| `let len = unsafe { strlen(s) };` | An `unsafe` block is required to call an unsafe function; it is an expression yielding the call's value. |
| `fabs(x) as usize` | `as` cast float -> integer; in Rust it *saturates* (negatives/NaN -> 0) instead of being UB as in C. |
| `.. + len` (no `;`) | Tail expression = return value; overflow-checked at O0. |
| `-5.0` | Float literal; type `f64` inferred from the `c_magnitude` parameter. |
| `c"hello"` | C-string literal of type `&CStr` (NUL-terminated); `.as_ptr()` gives `*const c_char`. |

Shared boilerplate (see [../README.md#common-boilerplate](../README.md#common-boilerplate)):
`#[unsafe(no_mangle)]` exports the symbol as plain `c_magnitude` (needed for C callers);
`#[inline(never)]` keeps it a separate function; `std::hint::black_box` hides values from the
optimizer; `println!` prints `10`.

## In HIR

HIR (High-level IR) is the crate after macro expansion, name resolution and desugaring; type
checking runs on it, but the inferred types live in side tables, so `main.hir` still looks like
untyped Rust source. The `extern` block and the `extern "C" fn` are kept as items, and the
implicit `extern crate std;` (the other use of the keyword) is printed at the top:

```hir
extern crate std;
...
extern "C" {
    fn fabs(x: f64) -> f64;
    ...
    unsafe fn strlen(s: *const c_char)
        -> usize; // unsafe: needs a valid NUL-terminated pointer
}
...
#[attr = NoMangle]
#[attr = Inline(Never)]
extern "C" fn c_magnitude(x: f64, s: *const c_char)
    ->
        usize {
    let len = unsafe { strlen(s) }; // caller must uphold strlen's contract
    fabs(x) as usize + len
}
```

HIR stores the *resolved* safety of each foreign item, so the printing differs from the source:
the block's `unsafe` prefix is not printed, `safe fn fabs` prints as plain `fn fabs`, and `strlen`
(unsafe by default) prints as `unsafe fn strlen`. The `unsafe { }` block is still present; it is
checked later (on THIR) and is gone by MIR, below.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) The unsafety check already ran on THIR, before MIR
was built, so the `unsafe {}` block and the `safe`/unsafe distinction are gone. What `extern "C"` does show is in the **unwind** edges:

```mir
fn c_magnitude(_1: f64, _2: *const i8) -> usize {
    debug x => _1;
    debug s => _2;
    let mut _0: usize;
    let _3: usize;
    let mut _4: usize;
    let mut _5: f64;
    let mut _6: (usize, bool);
    scope 1 {
        debug len => _3;
    }

    bb0: {
        _3 = strlen(copy _2) -> [return: bb1, unwind unreachable];
    }

    bb1: {
        _5 = fabs(copy _1) -> [return: bb2, unwind unreachable];
    }

    bb2: {
        _4 = move _5 as usize (FloatToInt);
        _6 = AddWithOverflow(copy _4, copy _3);
        assert(!move (_6.1: bool), "attempt to compute `{} + {}`, which would overflow", move _4, copy _3) -> [success: bb3, unwind terminate(abi)];
    }
```

- `_0` is the return place, `_1`/`_2` the arguments, `_3` the `let len` (inside `scope 1`).
- Calls to the `extern "C"` functions say `unwind unreachable`: a C function cannot unwind.
- The overflow `assert` (a panic) says `unwind terminate(abi)`: a panic may not unwind out of an
  `extern "C"` function, so it aborts instead. (Use `extern "C-unwind"` to allow it.)
- `as usize` is an explicit `FloatToInt` cast.

## In LLVM IR

The extern block becomes plain LLVM *declarations* (no body, unmangled names, as in C), resolved by
the linker (main.O0.ll):

```llvm
declare i64 @strlen(ptr) unnamed_addr #5
declare double @fabs(double) unnamed_addr #5
```

The `extern "C" fn` definition is an ordinary exported function using the platform C convention
(LLVM's default `ccc`, so no `cc` keyword is printed). The MIR `FloatToInt` cast became the
saturating `llvm.fptoui.sat`, the `assert` became `icmp` + `br`, and `terminate(abi)` became a
landing pad that calls `panic_cannot_unwind`:

```llvm
define dso_local i64 @c_magnitude(double %x, ptr %s) unnamed_addr #3 personality ptr @rust_eh_personality !guid !24 {
start:
  %len = call i64 @strlen(ptr %s) #10
  %_5 = call double @fabs(double %x) #10
  %_4 = call i64 @llvm.fptoui.sat.i64.f64(double %_5)
  %_6.0 = add i64 %_4, %len
  %_6.1 = icmp ult i64 %_6.0, %_4
  br i1 %_6.1, label %panic, label %bb3
...
panic:                                            ; preds = %start
; invoke core::panicking::panic_const::panic_const_add_overflow
          to label %unreachable unwind label %terminate

terminate:                                        ; preds = %panic
  %0 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
; call core::panicking::panic_cannot_unwind
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking19panic_cannot_unwind() #12
```

The `safe`/unsafe distinction is invisible here - both calls look the same. At O2 LLVM recognizes
the libc functions:

```llvm
define dso_local noundef i64 @c_magnitude(double noundef %x, ptr nofree noundef readonly captures(none) %s) unnamed_addr #3 !guid !19 {
start:
  %len = tail call noundef i64 @strlen(ptr noundef nonnull dereferenceable(1) %s) #10
  %_5 = tail call double @llvm.fabs.f64(double %x)
  %_4 = tail call i64 @llvm.fptoui.sat.i64.f64(double %_5)
  %_0 = add i64 %len, %_4
  ret i64 %_0
}
```

`fabs` is replaced by the `@llvm.fabs.f64` intrinsic (a single instruction), and `strlen` is known
to only read `%s` (`readonly captures(none)`). The landing pad vanished because release mode has no
overflow check, so nothing can panic.

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
