# `else`

`else` introduces the alternative block of an `if` (or of `if let`), and in edition 2024 also the
diverging fallback of `let ... else` (`let Some(x) = opt else { return; };`). `else if` is not a separate
construct: it is `else` followed by another `if` expression, so chains are tested top to bottom and the
first true condition wins. Because `if`/`else` is an expression, every branch must produce the same type.

## Syntax and semantics of the example

```rust
use std::hint::black_box;

#[unsafe(no_mangle)]
#[inline(never)]
pub fn classify(n: i32) -> u32 {
    if n < 0 {
        0 // negative            -- literal inferred as u32 from the return type
    } else if n == 0 {
        1 // zero
    } else {
        2 // positive
    }                            // the whole if/else chain is the tail expression
}

fn main() {
    let r = (classify(black_box(-5)), classify(black_box(0)), classify(black_box(9)));
    println!("classify(-5, 0, 9) = {r:?}");
}
```

| Syntax | Meaning |
|---|---|
| `fn classify(n: i32) -> u32` | takes a signed 32-bit int, returns an unsigned 32-bit int |
| `n < 0`, `n == 0` | comparisons yield `bool`; `0` here is an `i32` literal (type from `n`) |
| `0`, `1`, `2` in the arms | untyped integer literals; inferred as `u32` because the `if` is the return value |
| `else if` | `else { if .. }` without the extra braces, exactly like C |
| no `;` after the chain | the chain's value is returned (implicit tail-expression return) |
| `(a, b, c)` | a tuple, type `(u32, u32, u32)` - an anonymous struct |
| `{r:?}` | format with `Debug` (tuples have `Debug`, not `Display`), prints `(0, 1, 2)` |

Common boilerplate (see [../README.md](../README.md#common-boilerplate)):
- `#[unsafe(no_mangle)]` - keep the plain symbol name `classify`.
- `#[inline(never)]` - keep the function out-of-line so it is visible in MIR/IR.
- `std::hint::black_box(x)` - hides the argument from the optimizer.
- `println!` - type-checked formatting macro.

## In HIR

HIR (High-level IR) is the program after name resolution and desugaring; type checking runs on it,
but the inferred types live in side tables, so HIR still looks like untyped Rust. From `main.hir`:

```
fn classify(n: i32)
    ->
        u32 {
    if n < 0 {
        0 // negative
    } else if n == 0 {
        1 // zero
    } else {
        2 // positive
    }
}
```

`else` and `else if` look exactly as in the source: HIR keeps `if`/`else` as a tree-shaped expression
(an `else if` is just an `if` expression nested in the `else` branch), so there is nothing to desugar.
The surrounding file shows the usual HIR changes instead: attributes as `#[attr = NoMangle]`, the
`use std::prelude::rust_2024::*;` prelude import and `println!` expanded into `::std::io::_print(...)`.
In MIR below the nested `else if` becomes a chain of basic blocks with one `switchInt` per test.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) From `main.mir`:

```
fn classify(_1: i32) -> u32 {
    debug n => _1;
    let mut _0: u32;
    let mut _2: bool;
    let mut _3: bool;

    bb0: {
        _2 = Lt(copy _1, const 0_i32);
        switchInt(move _2) -> [0: bb2, otherwise: bb1];
    }

    bb1: {
        _0 = const 0_u32;
        goto -> bb5;
    }

    bb2: {
        _3 = Eq(copy _1, const 0_i32);
        switchInt(move _3) -> [0: bb4, otherwise: bb3];
    }
```

- Each `if` condition is one `switchInt`; the `0` (false) edge is the `else`. The `else if` simply makes
  the `else` edge (`bb2`) start with the next test.
- `const 0_u32` shows the literal's inferred type. All arms (`bb1`, `bb3`, `bb4`) write the return place
  `_0` and `goto -> bb5`, which is `return;`.

## In LLVM IR

**O0**: the same graph; each `switchInt` became an `icmp` + `br`, `_0` is an `alloca`:

```llvm
start:
  %_0 = alloca [4 x i8], align 4
  %_2 = icmp slt i32 %n, 0
  br i1 %_2, label %bb1, label %bb2

bb2:                                              ; preds = %start
  %_3 = icmp eq i32 %n, 0
  br i1 %_3, label %bb3, label %bb4
```

**O2**: no branches at all; both conditions are computed and two `select`s pick the result. The
`range(i32 0, 3)` return attribute records that only 0, 1 or 2 can come out:

```llvm
define dso_local noundef range(i32 0, 3) i32 @classify(i32 noundef %n) unnamed_addr #3 !guid !27 {
start:
  %_2 = icmp slt i32 %n, 0
  %0 = icmp eq i32 %n, 0
  %. = select i1 %0, i32 1, i32 2
  %_0.sroa.0.0 = select i1 %_2, i32 0, i32 %.
  ret i32 %_0.sroa.0.0
}
```

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
