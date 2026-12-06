# `safe`

In edition 2024 every `extern` block must be written `unsafe extern "C" { ... }`: declaring foreign
items is an unchecked promise that the signatures match the real ABI. Inside such a block, each
item may be qualified `safe` or `unsafe` (default: `unsafe`). A `safe fn` can be called from safe
code with no `unsafe { }` block; a `safe static` can be read without one. `safe` is a contextual
keyword, only meaningful in this position (stable since Rust 1.82). By writing `safe`, the author
vouches that the function is sound for **every** possible argument value - the compiler cannot check it.

## Syntax and semantics of the example

```rust
use core::ffi::c_char;
unsafe extern "C" {
    pub safe fn fabs(x: f64) -> f64;                  // sound for every double -> safe
    pub unsafe fn strlen(s: *const c_char) -> usize;  // has a precondition -> unsafe
}
#[unsafe(no_mangle)] #[inline(never)]
pub fn distance(a: f64, b: f64) -> f64 {
    fabs(a - b)                                       // tail expression = return value
}
fn main() {
    let d = distance(std::hint::black_box(3.0), std::hint::black_box(10.5));
    let s = std::hint::black_box(c"hello".as_ptr());
    // SAFETY: `s` points to a valid NUL-terminated C string literal ('static).
    let n = unsafe { strlen(s) };
    println!("distance = {d}, strlen = {n}");
}
```

| Syntax | Meaning |
|---|---|
| `use core::ffi::c_char;` | Imports the type matching C's `char` (`i8` or `u8` depending on target). |
| `unsafe extern "C" { ... }` | Block of foreign declarations using the C ABI, like `extern "C" { double fabs(double); }` in C++. `unsafe` acknowledges the signatures are unchecked. |
| `pub safe fn fabs(x: f64) -> f64;` | Prototype only (`;`, no body) of libc `fabs`; resolved by the linker (std links libc). `safe` lets safe code call it. `f64` = `double`. |
| `pub unsafe fn strlen(s: *const c_char) -> usize;` | `*const T` is a raw pointer (`const T*`), `usize` is `size_t`. Calling it requires an `unsafe` block. |
| `a - b` | `f64` subtraction (floats never panic on overflow). |
| `fabs(a - b)` as last line, no `;` | Implicit return of the block's final expression. |
| `3.0`, `10.5` | Float literals, inferred as `f64` from `distance`'s parameter types. |
| `c"hello"` | C string literal (type `&'static CStr`): bytes plus a trailing NUL. `.as_ptr()` gives `*const c_char`. |
| `// SAFETY: ...` | Convention: justify why the `unsafe` operation's preconditions hold. |
| `let n = unsafe { strlen(s) };` | An `unsafe` block is an expression; its value is the call's result. |
| `"{d}"` | Format string referencing the variable `d` by name. |

Boilerplate (see [../README.md#common-boilerplate](../README.md#common-boilerplate)):
`#[unsafe(no_mangle)]` keeps the symbol name `distance`; `#[inline(never)]` keeps it a separate
function; `std::hint::black_box` hides constants from the optimizer; `println!` prints formatted text.

### Pitfall: why `abs` must NOT be declared `safe`

It is tempting to write `safe fn abs(x: i32) -> i32;`, but C's `abs(INT_MIN)` is undefined
behaviour (the result is not representable). So `abs` has a precondition, and a `safe` declaration
would let safe Rust code trigger UB - unsound. LLVM even exploits it: at O2 a call to `abs` becomes
`@llvm.abs.i32(%x, i1 true)`, where `true` means "INT_MIN gives poison". Declare such functions
`unsafe` (or use Rust's own `i32::abs`/`wrapping_abs`). `fabs` qualifies as `safe` because it is
defined for every `double`, including NaN and infinities; `strlen` does not, because it reads
memory through a pointer that must be valid and NUL-terminated.

## In HIR

HIR (High-level IR) is the crate after name resolution and desugaring; type checking runs on it,
but types are kept in side tables, so HIR still looks like untyped Rust. Here the HIR
pretty-printer is misleading - it drops both `unsafe` on the block and `safe` on `fabs`:

```text
extern "C" {
    fn fabs(x: f64) -> f64;
    // safe to call
    unsafe fn strlen(s: *const c_char) -> usize; // needs unsafe { }
}
...
fn distance(a: f64, b: f64)
    ->
        f64 {
    fabs(a - b) // no `unsafe` block needed
}
```

- The safety of each foreign item is still recorded in HIR (as part of the function's header),
  it just is not printed: an item with no qualifier is shown without one even though it would
  default to `unsafe`. Only an explicit `unsafe fn` is printed.
- The call `fabs(a - b)` needs no `unsafe` block, while `strlen(s)` stays inside `unsafe { }`:

```text
    let n = unsafe { strlen(s) };
```

- The check that `strlen` is only called inside `unsafe` runs later, on THIR. After that, MIR
  (below) has no trace of either `safe` or `unsafe`.
- Also visible: `c"hello"` printed as `c"hello\x00"` (the NUL is explicit), `#[attr = NoMangle]`,
  and `println!` already expanded into `::std::io::_print(...)`.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) Safety checking already happened
earlier, on THIR, so `safe` leaves no mark - the call to `fabs` is an ordinary `Call` terminator
(from main.mir):

```text
fn distance(_1: f64, _2: f64) -> f64 {
    debug a => _1;
    debug b => _2;
    let mut _0: f64;
    let mut _3: f64;

    bb0: {
        _3 = Sub(copy _1, copy _2);
        _0 = fabs(move _3) -> [return: bb1, unwind unreachable];
    }

    bb1: {
        return;
    }
}
```

- `_0` is the return place, `_1`/`_2` the arguments (`debug a => _1` maps names), `_3` the temporary for `a - b`.
- `Sub(copy _1, copy _2)`: float subtraction, no overflow `assert` (that only exists for integers).
- A call ends a basic block: `-> [return: bb1, unwind ...]`. `unwind unreachable`: an `extern "C"`
  function may not unwind into Rust, so there is no cleanup edge.

The `unsafe fn strlen` call in `main` looks exactly the same - `unsafe` blocks vanish in MIR too:

```text
        _7 = strlen(copy _4) -> [return: bb6, unwind unreachable];
```

## In LLVM IR

`safe` does not change the ABI or the call. Both declarations look alike in main.O0.ll:

```llvm
declare i64 @strlen(ptr) unnamed_addr #4
declare double @fabs(double) unnamed_addr #4
```

The MIR `Sub` becomes `fsub`, the MIR call a direct `call`; `unwind unreachable` shows up as the
`nounwind` attribute (`attributes #6 = { nounwind }`):

```llvm
define dso_local double @distance(double %a, double %b) unnamed_addr #2 !guid !23 {
start:
  %_3 = fsub double %a, %b
  %_0 = call double @fabs(double %_3) #6
  ret double %_0
}
```

(`strlen` is called the same way in `main`: `%1 = call i64 @strlen(ptr %s) #6`.)

At O2, LLVM recognizes libc `fabs` by name and replaces it with its intrinsic (a single
sign-bit clear) - unrelated to `safe`; it would happen for an `unsafe fn fabs` too:

```llvm
define dso_local noundef double @distance(double noundef %a, double noundef %b) unnamed_addr #3 !guid !19 {
start:
  %_3 = fsub double %a, %b
  %_0 = tail call double @llvm.fabs.f64(double %_3)
  ret double %_0
}
```

Unlike `@llvm.abs.i32(.., i1 true)` there is no poison case. `strlen` stays a real call in `main`,
annotated with what LLVM knows about it:

```llvm
  %4 = call noundef i64 @strlen(ptr noundef nonnull dereferenceable(1) %3) #9
```

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
