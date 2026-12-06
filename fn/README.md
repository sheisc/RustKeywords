# `fn`

`fn` declares a function: a named item with typed parameters and an optional return type (`-> T`;
omitted means the unit type `()`, Rust's `void`). The body is a block whose final expression (written
without `;`) is the return value; `return expr;` exits early. Functions are items, so they can be used
before their definition in the file (no forward declarations as in C), and a function name can be used
as a value of a function-pointer type such as `fn(i32, i32) -> i32`.

## Syntax and semantics of the example

```rust
use std::hint::black_box;          // bring a path into scope (like a C++ using-declaration)

#[unsafe(no_mangle)]               // attribute: keep the plain symbol name `add`
#[inline(never)]                   // attribute: keep `add` as a real function in the IR
fn add(a: i32, b: i32) -> i32 {    // two i32 parameters, returns i32
    a + b                          // tail expression (no `;`) = return value
}

fn main() {                        // entry point; returns ()
    let r = add(black_box(40), black_box(2));   // `let` binding, type i32 inferred
    println!("add(40, 2) = {r}");               // macro; `{r}` = inline format argument
}
```

| Syntax | Meaning |
|---|---|
| `fn add(a: i32, b: i32) -> i32` | Parameters are `pattern: Type`; types are always written on parameters and the return type (no inference across function signatures). `i32` = C `int32_t`. |
| `a + b` without `;` | A block evaluates to its last expression. Adding `;` would make it a statement of type `()` and the function would fail to type-check. |
| `a + b` overflow | In debug builds integer overflow panics; in release (no `overflow-checks`) it wraps. Never UB, unlike signed overflow in C. |
| `let r = ...;` | Immutable binding (C++ `const auto r = ...;`); add `mut` to allow reassignment. |
| `#[unsafe(no_mangle)]` | Export as `add`, not a mangled name; `unsafe(...)` because a clashing symbol could break linking. See [common boilerplate](../README.md#common-boilerplate). |
| `#[inline(never)]` | Prevents inlining so the function is visible in the IR. See [common boilerplate](../README.md#common-boilerplate). |
| `black_box(x)` | Returns `x` but hides its value from the optimizer, so `add(40, 2)` is not folded to `42`. See [common boilerplate](../README.md#common-boilerplate). |
| `println!(...)` | Type-checked formatted print to stdout, plus newline (the `!` marks a macro). See [common boilerplate](../README.md#common-boilerplate). |

## In HIR

HIR (High-level IR, `main.hir`) is the program after name resolution and desugaring. Type checking
runs on HIR, but its results are kept in side tables, so HIR still looks untyped. `fn add` is almost
unchanged; only its attributes and `main`'s `println!` changed form:

```
extern crate std;
#[attr = PreludeImport]
use std::prelude::rust_2024::*;
...
#[attr = NoMangle]
#[attr = Inline(Never)]
fn add(a: i32, b: i32)
    ->
        i32 {
    a + b // tail expression = return value (overflow-checked in debug builds)
}

fn main() {
    let r = add(black_box(40), black_box(2));
    {
        ::std::io::_print({
                super let args = (&r,);
                super let args = [format_argument::new_display(args.0)];
                ...
```

- The implicit `extern crate std;` and the prelude import are now written out.
- `#[unsafe(no_mangle)]` and `#[inline(never)]` became the parsed attributes `#[attr = NoMangle]` and
  `#[attr = Inline(Never)]`.
- A function item stays a function item: the signature and the tail expression `a + b` (no `return`)
  are kept as written. The odd line breaks around `->` are only how the pretty-printer formats it.
- `println!` has been expanded into a `_print` call with the `format_args!` arguments already lowered.

The `fn` body becomes a control-flow graph only in MIR (next section).

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) The whole `fn add`:

```
fn add(_1: i32, _2: i32) -> i32 {
    debug a => _1;
    debug b => _2;
    let mut _0: i32;
    let mut _3: (i32, bool);

    bb0: {
        _3 = AddWithOverflow(copy _1, copy _2);
        assert(!move (_3.1: bool), "attempt to compute `{} + {}`, which would overflow", copy _1, copy _2) -> [success: bb1, unwind continue];
    }

    bb1: {
        _0 = move (_3.0: i32);
        return;
    }
}
```

- Locals are numbered: `_0` is the **return place**, `_1`, `_2` are the arguments (`debug a => _1`
  maps them back to source names), `_3` is a compiler temporary.
- `a + b` becomes `AddWithOverflow`, producing a `(result, overflowed)` tuple, then an `assert`
  terminator that ends block `bb0`: on success it continues to `bb1`, otherwise it panics with the
  given message. `copy` marks reading a `Copy` value; `move` marks the last use of a value.
- The tail expression is simply "write the value into `_0`, then `return`".

In `main` every call is a block terminator with explicit successors:

```
    bb2: {
        _1 = add(move _2, move _3) -> [return: bb3, unwind continue];
    }
```

`unwind continue` means: if the callee panics, keep unwinding (there is nothing to drop here).

## In LLVM IR

A Rust `fn` becomes an LLVM `define`; parameters become SSA arguments, the tail expression a `ret`.
At O0 the MIR `assert` turns into an overflow intrinsic plus a `br` to a panic call:

```llvm
define dso_local i32 @add(i32 %a, i32 %b) unnamed_addr #2 !guid !21 {
start:
  %0 = call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 %a, i32 %b)
  %_3.0 = extractvalue { i32, i1 } %0, 0
  %_3.1 = extractvalue { i32, i1 } %0, 1
  br i1 %_3.1, label %panic, label %bb1

bb1:                                              ; preds = %start
  ret i32 %_3.0

panic:                                            ; preds = %start
; call core::panicking::panic_const::panic_const_add_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_add_overflow(ptr align 8 @alloc_710ebe6acdf7a4560ea5b84dce48a505) #8
  unreachable
}
```

The names line up with MIR: local `_3` became `%_3.0` / `%_3.1`, block `bb1` kept its name.
At O2 (release: no overflow checks, wrapping add) it is a single instruction:

```llvm
define dso_local noundef i32 @add(i32 noundef %a, i32 noundef %b) unnamed_addr #3 !guid !18 {
start:
  %_0 = add i32 %b, %a
  ret i32 %_0
}
```

`dso_local` + the plain name come from `no_mangle`; without it the symbol would be a mangled
`_R...` name with `internal` linkage. `noundef` records that Rust values are never uninitialized.

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
