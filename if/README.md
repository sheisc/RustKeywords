# `if`

`if cond { A } else { B }` evaluates the `bool` expression `cond` (no implicit truthiness: integers or
pointers are not accepted, and no parentheses are needed) and runs exactly one of the blocks. `if` is an
*expression*: when an `else` is present, both blocks must have the same type and the chosen block's value
is the value of the whole `if` (like C's `?:`, but with full blocks). Without `else` the block must have
type `()`. Edition 2024 also allows `let` chains (`if let Some(x) = a && x > 0 { .. }`).

## Syntax and semantics of the example

```rust
use std::hint::black_box;                 // import a path into scope (like a C++ using-declaration)

#[unsafe(no_mangle)]                      // attribute: export with the plain symbol name `max_of`
#[inline(never)]                          // attribute: keep it a real function
pub fn max_of(a: i32, b: i32) -> i32 {    // public fn, two i32 params (by value), returns i32
    if a > b { a } else { b }             // tail expression (no `;`) = return value
}

fn main() {
    let r = max_of(black_box(3), black_box(7));   // immutable binding, type i32 inferred
    println!("max_of(3, 7) = {r}");               // macro; `{r}` captures the variable r
}
```

| Syntax | Meaning |
|---|---|
| `fn name(p: T) -> R { .. }` | function item; parameter types are mandatory, `-> R` is the return type |
| `pub` | visible outside the module (harmless here; used so the symbol is clearly an API) |
| `i32` | signed 32-bit integer (`int32_t`); `a > b` yields a `bool` |
| `if a > b { a } else { b }` | an expression of type `i32`; braces are mandatory, parentheses are not |
| last expression without `;` | the block's value; for a function body it is the implicit return |
| `let r = ..;` | immutable variable; the type is inferred from `max_of`'s return type |
| `//` | line comment, as in C++ |

Common boilerplate (see [../README.md](../README.md#common-boilerplate)):
- `#[unsafe(no_mangle)]` - keep the symbol name `max_of` (like `extern "C"` naming); `unsafe(...)` because
  an unmangled name can clash with other symbols.
- `#[inline(never)]` - prevent inlining so the function stays visible in the IR.
- `std::hint::black_box(x)` - returns `x` but hides its value from the optimizer (no constant folding).
- `println!` - a macro (the `!`); the format string is checked at compile time.

## In HIR

HIR (High-level IR) is the program after name resolution and desugaring; type checking runs on it,
but the inferred types live in side tables, so HIR still looks like untyped Rust. From `main.hir`:

```
#[attr = NoMangle]
#[attr = Inline(Never)]
fn max_of(a: i32, b: i32)
    ->
        i32 {
    if a > b { a } else { b }
}
```

`if` is not desugared: HIR keeps `if cond { .. } else { .. }` as an expression whose value is the
function's tail. What changed around it is the usual HIR noise: `#[no_mangle]`/`#[inline(never)]` are
shown as `#[attr = NoMangle]`/`#[attr = Inline(Never)]`, the file starts with `extern crate std;` and the
prelude import `use std::prelude::rust_2024::*;`, and `println!` in `main` is already expanded into
`::std::io::_print(...)` with lowered `format_arguments`. The branching only becomes explicit in MIR
below, where the `if` turns into a `switchInt` on the comparison result.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) From `main.mir`:

```
fn max_of(_1: i32, _2: i32) -> i32 {
    debug a => _1;
    debug b => _2;
    let mut _0: i32;
    let mut _3: bool;

    bb0: {
        _3 = Gt(copy _1, copy _2);
        switchInt(move _3) -> [0: bb2, otherwise: bb1];
    }

    bb1: {
        _0 = copy _1;
        goto -> bb3;
    }

    bb2: {
        _0 = copy _2;
        goto -> bb3;
    }

    bb3: {
        return;
    }
}
```

- `_0` is the return place, `_1`/`_2` are the arguments (`debug a => _1` maps source names), `_3` is a
  temporary for the condition.
- `if` becomes `switchInt` on the `bool`: value `0` (false) goes to the `else` block `bb2`, anything else
  to `bb1`. Each arm writes its value into `_0` and `goto`s the join block `bb3`, which does `return`.
- `copy _1` reads a `Copy` value; `move _3` consumes the temporary.

## In LLVM IR

**O0** (`main.O0.ll`): almost 1:1 with the MIR. `switchInt` on a bool becomes `br i1`, and `_0` becomes an
`alloca` slot:

```llvm
define dso_local i32 @max_of(i32 %a, i32 %b) unnamed_addr #2 !guid !19 {
start:
  %_0 = alloca [4 x i8], align 4
  %_3 = icmp sgt i32 %a, %b
  br i1 %_3, label %bb1, label %bb2

bb2:                                              ; preds = %start
  store i32 %b, ptr %_0, align 4
  br label %bb3

bb1:                                              ; preds = %start
  store i32 %a, ptr %_0, align 4
  br label %bb3

bb3:                                              ; preds = %bb1, %bb2
  %0 = load i32, ptr %_0, align 4
  ret i32 %0
}
```

`sgt` = *signed* greater-than, because the operands are `i32`; for `u32` you would see `ugt`.

**O2** (`main.O2.ll`): the branch is gone. LLVM recognises "pick the larger" and uses an intrinsic:

```llvm
define dso_local noundef i32 @max_of(i32 noundef %a, i32 noundef %b) unnamed_addr #3 !guid !18 {
start:
  %a.b = tail call i32 @llvm.smax.i32(i32 %a, i32 %b)
  ret i32 %a.b
}
```

So `if` is control flow in principle, but since its arms have no side effects the optimizer is free to
make it branch-free (`select`, `smax`, ...).

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
