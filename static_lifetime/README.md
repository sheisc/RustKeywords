# `'static`

`'static` is the longest lifetime: a reference `&'static T` is valid for the entire run of the
program. String literals are `&'static str` (their bytes are baked into the binary), as are
references to `static` items. As a bound, `T: 'static` means the type holds no borrow shorter than
`'static` (it may own data, e.g. `String`); `std::thread::spawn` requires `F: 'static` for that
reason. Like every lifetime, `'static` is checked entirely by the borrow checker and then erased.

## Syntax and semantics of the example

```rust
static GREETINGS: [&str; 2] = ["hello", "bye"];   // global item, one fixed address, immutable
#[unsafe(no_mangle)] #[inline(never)]
pub fn pick_greeting(i: usize) -> &'static str {  // returns a borrow valid forever
    GREETINGS[i & 1]                               // tail expression = return value (no `;`)
}
fn main() {
    let s: &'static str = pick_greeting(std::hint::black_box(1));
    let h = std::thread::spawn(move || s.len());   // closure captures `s` by value
    println!("{s} {}", h.join().unwrap());
}
```

| Syntax | Meaning |
|---|---|
| `static NAME: T = expr;` | Global with a single address for the whole program, like a C `static const` global. The initializer must be a compile-time constant. Type annotation is mandatory. |
| `[&str; 2]` | Array of 2 elements of type `&str` (fixed size, part of the type, like `const char *[2]`). Inside a `static` the elided lifetime is `'static`. |
| `&str` | "String slice": a fat pointer `{ ptr, len }` to UTF-8 bytes, not NUL-terminated. |
| `pub fn f(i: usize) -> R` | Public function; parameter `i` of type `usize` (pointer-sized unsigned, `size_t`). |
| `&'static str` | Reference with an explicit lifetime annotation. Since there is no input reference, the lifetime cannot be elided; `'static` says "valid forever". |
| `GREETINGS[i & 1]` | Indexing is bounds-checked (panics if out of range, unlike C). The result `&str` is `Copy`, so it is copied out. |
| no `;` on last line | A block's final expression is its value; that is the function's return value. A `;` would turn it into a statement and return `()`. |
| `let s: T = ...;` | Immutable variable binding with an explicit type (normally inferred). |
| `move \|\| s.len()` | Closure (lambda) with no params; `move` captures `s` by value, like `[=]` in C++. |
| `h.join().unwrap()` | `join` returns `Result<usize, ...>`; `unwrap` yields the value or panics. |
| `"{s} {}"` | Format string: `{s}` names a variable in scope, `{}` takes the next argument. |

Boilerplate (see [../README.md#common-boilerplate](../README.md#common-boilerplate)):
`#[unsafe(no_mangle)]` keeps the symbol name `pick_greeting`; `#[inline(never)]` keeps the function
separate; `std::hint::black_box` hides the value from the optimizer; `println!` is a formatted print
macro.

## In HIR

HIR (High-level IR) is the crate after name resolution and desugaring; type checking runs on it, but
the inferred types are kept in side tables, so HIR still looks like untyped Rust. For `'static`,
main.hir shows what the compiler did with the *lifetimes*:

```text
static GREETINGS: [&'_ str; 2] = ["hello", "bye"];
...
#[attr = NoMangle]
#[attr = Inline(Never)]
fn pick_greeting(i: usize) -> &'static str { GREETINGS[i & 1] }

fn main() {
    let s: &'static str = pick_greeting(std::hint::black_box(1));
    ...
    let h = std::thread::spawn(move || s.len());
```

- The elided lifetime in the static's type `[&str; 2]` is now explicit as `&'_ str`; inside a
  `static` it resolves to `'static`. The written `&'static str` is kept unchanged.
- Lifetimes are still present in HIR (unlike MIR below, where the signature is just `-> &str`):
  they are only checked later by the borrow checker on MIR and then erased.
- The closure `move || s.len()` is still a closure expression; it becomes a struct with a captured
  field `{ s: copy _1 }` only in MIR.
- Also visible: the attributes as `#[attr = ...]`, the injected `extern crate std;` and
  `use std::prelude::rust_2024::*;`, and `println!` already expanded into `::std::io::_print(...)`
  with `format_arguments::new(...)`. (The pretty-printer omits `pub` on items.)

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) In main.mir all lifetimes have been
checked and erased; note the signature is just `-> &str`:

```text
fn pick_greeting(_1: usize) -> &str {
    debug i => _1;
    let mut _0: &str;
    let mut _2: &[&str; 2];
    let _3: usize;
    let mut _4: bool;

    bb0: {
        _2 = const {alloc3: &[&str; 2]};
        _3 = BitAnd(copy _1, const 1_usize);
        _4 = Lt(copy _3, const 2_usize);
        assert(move _4, "index out of bounds: the length is {} but the index is {}", const 2_usize, copy _3) -> [success: bb1, unwind continue];
    }

    bb1: {
        _0 = copy (*_2)[_3];
        return;
    }
}
```

- `_0` is the return place, `_1` the argument `i` (`debug i => _1` maps it back to the source name);
  `_2.._4` are temporaries.
- `_2 = const {alloc3: &[&str; 2]}`: the reference to `GREETINGS` is a constant pointer to static
  memory - that is what `'static` means concretely.
- `assert(...) -> [success: bb1, unwind continue]` is the bounds check of `GREETINGS[...]`; `copy`
  operands read a `Copy` value, `move` consumes it.
- `_0 = copy (*_2)[_3]; return;` copies the `&str` out of the array into the return place.

The static itself also has a MIR body (its initializer), with the literals as allocations:

```text
static GREETINGS: [&str; 2] = {
    let mut _0: [&str; 2];

    bb0: {
        _0 = [const "hello", const "bye"];
        return;
    }
}
```

In `main`, the `move` closure is a struct capturing `s` by copy, passed by `move` to `spawn` - the
call compiles only because the closure type is `'static`:

```text
        _4 = {closure@src/main.rs:18:32: 18:39} { s: copy _1 };
        _3 = spawn::<{closure@src/main.rs:18:32: 18:39}, usize>(move _4) -> [return: bb3, unwind continue];
```

## In LLVM IR

There is no IR for the lifetime itself. What `'static` *corresponds to* is visible: the data lives
in module-level `constant` globals (main.O2.ll):

```llvm
@alloc_1a2b9f3efbe1a8edd339fa75af2334ed = private unnamed_addr constant [5 x i8] c"hello", align 1, !guid !10
@alloc_740efbcd7be34da3a59b0df500843002 = private unnamed_addr constant [3 x i8] c"bye", align 1, !guid !11
@_RNvCskCv7mjBZtxC_4main9GREETINGS = internal unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> ...
```

At O0 the MIR `assert` became `icmp` + `br` to a block calling the panic function, and the MIR place
`(*_2)[_3]` became a `getelementptr` + loads of the two fat-pointer halves (main.O0.ll):

```llvm
start:
  %_3 = and i64 %i, 1
  %_4 = icmp ult i64 %_3, 2
  br i1 %_4, label %bb1, label %panic

bb1:                                              ; preds = %start
  %0 = getelementptr inbounds nuw { ptr, i64 }, ptr @_RNvCs5DZneFRTMCb_4main9GREETINGS, i64 %_3
  %_0.0 = load ptr, ptr %0, align 8
  ...
panic:                                            ; preds = %start
; call core::panicking::panic_bounds_check
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_bounds_check(i64 %_3, i64 2, ptr align 8 @alloc_9893aa3e53777b860df8e2deaa7e1d71) #26
```

O2 removes the check since `i & 1 < 2` always holds:

```llvm
define dso_local { ptr, i64 } @pick_greeting(i64 noundef %i) unnamed_addr #4 !guid !527 {
start:
  %_3 = and i64 %i, 1
  %0 = getelementptr inbounds nuw [16 x i8], ptr @_RNvCskCv7mjBZtxC_4main9GREETINGS, i64 %_3
  %_0.0 = load ptr, ptr %0, align 8, !nonnull !35, !noundef !35
  ...
  ret { ptr, i64 } %3
}
```

The returned value is an ordinary `{ ptr, i64 }`, identical to what a short-lived `&str` would
compile to: `'static` is a compile-time guarantee only.

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
