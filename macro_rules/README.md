# `macro_rules`

`macro_rules!` defines a *declarative macro*: a list of `(pattern) => { expansion }` rules matched
against the invocation's tokens. Fragments such as `$x:expr`, `$t:ty`, `$i:ident` capture syntax,
and `$( ... ),*` repeats. Expansion happens at compile time, on token trees, before type checking;
macros may recurse and are hygienic for local variables (unlike C's textual `#define`). Strictly,
`macro_rules` is not a reserved keyword but a built-in macro-definition form.

## Syntax and semantics of the example

```rust
macro_rules! sum {
    () => { 0 };                          // rule 1: empty input -> the literal 0
    ($head:expr $(, $tail:expr)*) => {    // rule 2: one expr, then zero or more ", expr"
        $head + sum!($($tail),*)          // re-emit the tail comma-separated and recurse
    };
}
#[unsafe(no_mangle)] #[inline(never)]
pub fn sum3(a: i32, b: i32, c: i32) -> i32 {
    sum!(a, b, c)                         // tail expression: the function's return value
}
fn main() {
    let r = sum3(std::hint::black_box(1), std::hint::black_box(2), std::hint::black_box(3));
    println!("sum = {r}");
}
```

| Syntax | Meaning |
|---|---|
| `macro_rules! name { rule; ... }` | Defines macro `name`, invoked as `name!(...)`. Rules are tried top to bottom; the first match wins. |
| `$head:expr` | Metavariable `$head` that matches one whole Rust expression (parsed, so `a+b` stays grouped - no C-style precedence surprises). |
| `$( , $tail:expr )*` | Repetition: zero or more occurrences of `, expr`. `$($tail),*` in the body re-emits them separated by `,`. |
| `sum!(a, b, c)` | Expands step by step to `a + (b + (c + 0))`, then is type-checked as normal code. |
| `fn sum3(a: i32, ...) -> i32` | Function with three 32-bit signed parameters returning `i32`. |
| last line without `;` | The block's value is returned (implicit return). |
| `let r = ...;` | Immutable binding; type `i32` is inferred. |
| `"sum = {r}"` | Format string capturing variable `r` by name. |

Boilerplate (see [../README.md#common-boilerplate](../README.md#common-boilerplate)):
`#[unsafe(no_mangle)]` keeps the symbol name `sum3`; `#[inline(never)]` keeps it a separate function;
`std::hint::black_box` hides the constants from the optimizer; `println!` prints formatted text.

## In HIR

HIR (High-level IR) is the crate after macro expansion, name resolution and desugaring; type
checking runs on it, but types live in side tables, so HIR still looks like untyped Rust. This is
the first IR where the macro has been *used up*: the `macro_rules!` definition is still printed as an
item, but every invocation is replaced by its expansion:

```text
macro_rules! sum {
    () => { 0 }; ($head:expr $(, $tail:expr)*) =>
...
#[attr = NoMangle]
#[attr = Inline(Never)]
fn sum3(a: i32, b: i32, c: i32) -> i32 { a + (b + (c + 0)) }
```

- `sum!(a, b, c)` became `a + (b + (c + 0))`: three recursive expansions, ending in rule 1 (`0`).
  The parentheses show that each `$head:expr` / recursive call was kept as one grouped expression.
- Nothing about the macro remains in the function body, so type checking only ever sees plain `+`.
- `println!` is a macro too, and is likewise already expanded:

```text
        ::std::io::_print({
                super let args = (&r,);
                super let args = [format_argument::new_display(args.0)];
```

- In MIR (below) the same tree is flattened into one `AddWithOverflow` + `assert` per `+`.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) There is no trace of `sum!` in main.mir -
only its expansion. The nesting `a + (b + (c + 0))` is evaluated innermost first:

```text
fn sum3(_1: i32, _2: i32, _3: i32) -> i32 {
    debug a => _1;
    debug b => _2;
    debug c => _3;
    let mut _0: i32;
    ...
    bb0: {
        _6 = AddWithOverflow(copy _3, const 0_i32);
        assert(!move (_6.1: bool), "attempt to compute `{} + {}`, which would overflow", copy _3, const 0_i32) -> [success: bb1, unwind continue];
    }

    bb1: {
        _5 = move (_6.0: i32);
        _7 = AddWithOverflow(copy _2, copy _5);
        assert(!move (_7.1: bool), "attempt to compute `{} + {}`, which would overflow", copy _2, move _5) -> [success: bb2, unwind continue];
    }

    bb2: {
        _4 = move (_7.0: i32);
        _8 = AddWithOverflow(copy _1, copy _4);
        assert(!move (_8.1: bool), "attempt to compute `{} + {}`, which would overflow", copy _1, move _4) -> [success: bb3, unwind continue];
    }

    bb3: {
        _0 = move (_8.0: i32);
        return;
    }
}
```

- `_0` is the return place, `_1.._3` are the arguments (`debug a => _1` names them), `_4..` temps.
- Each `+` becomes `AddWithOverflow`, producing an `(i32, bool)` tuple; `assert(!move (_6.1: bool),
  ...)` panics on overflow (debug-mode semantics, since main.mir is the unoptimized build).
- Each `assert` ends a basic block (`bb0`..`bb3`) and continues at `success: bbN`;
  `unwind continue` means a panic unwinds to the caller.
- `copy` reads a value, `move` consumes it; for `i32` both are just a bitwise copy.

## In LLVM IR

At O0 (main.O0.ll) each MIR `AddWithOverflow` + `assert` became an overflow intrinsic plus a
conditional `br` to a panic block:

```llvm
define dso_local i32 @sum3(i32 %a, i32 %b, i32 %c) unnamed_addr #2 !guid !21 {
start:
  %0 = call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 %c, i32 0)
  %_6.0 = extractvalue { i32, i1 } %0, 0
  %_6.1 = extractvalue { i32, i1 } %0, 1
  br i1 %_6.1, label %panic, label %bb1

bb1:                                              ; preds = %start
  %1 = call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 %b, i32 %_6.0)
  ...
panic:                                            ; preds = %start
; call core::panicking::panic_const::panic_const_add_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_add_overflow(ptr align 8 @alloc_a140a964e60b6c64f8cd53601f14a6d2) #8
  unreachable
```

At O2 (release: no overflow checks) the `+ 0` vanishes and the adds are reassociated:

```llvm
define dso_local noundef i32 @sum3(i32 noundef %a, i32 noundef %b, i32 noundef %c) unnamed_addr #3 !guid !18 {
start:
  %_4 = add i32 %b, %a
  %_0 = add i32 %_4, %c
  ret i32 %_0
}
```

Identical to writing `a + b + c` by hand: macros are pure source-to-source rewriting, zero runtime cost.

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
