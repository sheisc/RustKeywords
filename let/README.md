# `let`

`let` introduces new variable bindings in the current block scope. It takes an
irrefutable *pattern* (`let x = ..`, `let (a, b) = ..`), and optionally a type
(`let x: i32 = ..`). Bindings are immutable unless written `let mut`. A later `let`
with the same name *shadows* the earlier binding: it creates a new variable (it may
even have a different type) rather than mutating the old one. `let PAT = EXPR else { .. };`
(let-else) and `if let` / `while let` accept refutable patterns.

## Syntax and semantics of the example

```rust
use std::hint::black_box;            // import a path into scope (like C++ `using`)

#[unsafe(no_mangle)]                 // boilerplate: keep the symbol name `hypot_sq`
#[inline(never)]                     // boilerplate: keep it a real function
pub fn hypot_sq(a: i32, b: i32) -> i32 {
    let aa = a * a;                  // immutable binding; type i32 inferred
    let bb = b * b;
    let (x, y) = (aa, bb);           // tuple pattern destructures a tuple expression
    let aa = x + y;                  // shadowing: a NEW `aa`, the old one is hidden
    aa                               // tail expression (no `;`) = return value
}

fn main() {
    let r = hypot_sq(black_box(3), black_box(4));
    println!("3^2 + 4^2 = {r}");     // `{r}` captures the variable `r`
}
```

| Syntax | Meaning |
|---|---|
| `fn name(a: i32, b: i32) -> i32` | function item; parameters are `name: Type` (type after the name, unlike C); `-> T` is the return type |
| `pub` | visible outside the module (needed with `no_mangle` to export the symbol) |
| `i32` | 32-bit signed integer (`int32_t`) |
| `let aa = a * a;` | a `let` *statement*; the type is inferred. `aa` cannot be assigned again (like `const int aa` in C++) |
| `(aa, bb)` / `let (x, y) = ..` | tuple expression / tuple pattern (like C++17 structured bindings `auto [x, y] = ..`) |
| `let aa = x + y;` | shadowing; legal in the same scope, unlike C++ redeclaration |
| `aa` (last line, no `;`) | a block is an expression; its final expression is its value, so no `return` needed |
| `a * a` | in debug builds integer overflow panics; in release it wraps |
| `#[unsafe(no_mangle)]`, `#[inline(never)]` | attributes - see [common boilerplate](../README.md#common-boilerplate) |
| `black_box(3)` | hides the value from the optimizer - see [common boilerplate](../README.md#common-boilerplate) |
| `println!(..)` | macro (`!`), formats at compile-checked placeholders - see [common boilerplate](../README.md#common-boilerplate) |

## In HIR

HIR (High-level IR) is the source after name resolution and desugaring (macros expanded,
`for`/`while`/`if let` lowered); type checking runs on it, but the inferred types live in
side tables, so the HIR printout still looks untyped. For `let`, HIR keeps each statement as written:

```
fn hypot_sq(a: i32, b: i32)
    ->
        i32 {
    let aa = a * a; // binding: names a value; cannot be reassigned
    let bb = b * b;
    let (x, y) = (aa, bb); // `let` takes a pattern: destructure a tuple
    let aa = x + y; // shadowing: a *new* binding that hides the old `aa`
    aa
}
```

`let` looks the same as in the source because HIR still has statements and patterns: the
tuple pattern `(x, y)` is not yet split into field accesses, and the two `aa` bindings are
still spelled alike (name resolution has already told them apart internally, but the
printer shows only the names). The inferred `i32` types are not printed. Visible changes
are elsewhere: the attributes became `#[attr = NoMangle]` / `#[attr = Inline(Never)]`, the
crate gets `extern crate std;` and `use std::prelude::rust_2024::*;`, and `println!` is
expanded into `::std::io::_print(...)` with `super let args = (&r,);` temporaries - so a
macro can introduce `let`s of its own. In MIR below, each binding instead becomes a
numbered local `_N` with a `debug name => _N` line, and the two `aa`s get separate locals.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.)
Every `let` becomes a local `_N`; `_0` is the return place, `_1`/`_2` the arguments,
and `debug name => _N` records which source name maps to which local, per `scope`:

```
fn hypot_sq(_1: i32, _2: i32) -> i32 {
    debug a => _1;
    debug b => _2;
    let mut _0: i32;
    let _3: i32;
    ...
    scope 1 {
        debug aa => _3;
        let _5: i32;
        scope 2 {
            debug bb => _5;
            let _7: i32;
            let _8: i32;
            scope 3 {
                debug x => _7;
                debug y => _8;
                scope 4 {
                    debug aa => _0;
                }
            }
        }
    }
```

Each `let` opens a nested `scope`. The shadowing `aa` is a *different* local from the
first one (`_3`): rustc even writes it straight into the return place `_0`, since it is
returned. MIR locals without `mut` (`let _3`) are assigned once. The tuple pattern is
explicit: the tuple `_9` is built, then its fields are copied into `x`/`y`:

```
    bb2: {
        _5 = move (_6.0: i32);
        _9 = (copy _3, copy _5);
        _7 = copy (_9.0: i32);
        _8 = copy (_9.1: i32);
        _10 = AddWithOverflow(copy _7, copy _8);
        assert(!move (_10.1: bool), "attempt to compute `{} + {}`, which would overflow", copy _7, copy _8) -> [success: bb3, unwind continue];
    }

    bb3: {
        _0 = move (_10.0: i32);
        return;
    }
```

`a * a` is `MulWithOverflow` + an `assert` terminator that panics on overflow (debug
build). `copy` reads a `Copy` value, `move` transfers it; `return` exits with `_0`.

## In LLVM IR

A binding is just a name for a value; `let` itself emits no instruction. Even at
O0, the MIR locals that are never borrowed become plain SSA values (no `alloca`). The
MIR `assert` turns into an overflow intrinsic plus a `br` to a panic block:

```llvm
define dso_local i32 @hypot_sq(i32 %a, i32 %b) unnamed_addr #2 !guid !23 {
start:
  %0 = call { i32, i1 } @llvm.smul.with.overflow.i32(i32 %a, i32 %a)
  %_4.0 = extractvalue { i32, i1 } %0, 0
  %_4.1 = extractvalue { i32, i1 } %0, 1
  br i1 %_4.1, label %panic, label %bb1
  ...
bb2:                                              ; preds = %bb1
  %2 = call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 %_4.0, i32 %_6.0)
  ...
bb3:                                              ; preds = %bb2
  ret i32 %_10.0
```

The MIR tuple `_9` never exists in memory: it disappears during codegen.

At O2 (no overflow checks in release) the binding names survive as SSA value names.
Note the shadowed `aa` became `%aa1` - a distinct value, not an overwrite of `%aa`:

```llvm
define dso_local noundef i32 @hypot_sq(i32 noundef %a, i32 noundef %b) unnamed_addr #3 !guid !18 {
start:
  %aa = mul i32 %a, %a
  %bb = mul i32 %b, %b
  %aa1 = add i32 %bb, %aa
  ret i32 %aa1
}
```

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
