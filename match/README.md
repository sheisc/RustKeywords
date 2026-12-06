# `match`

`match scrutinee { PAT => expr, ... }` tests the value against each arm's pattern from top to bottom and
evaluates the first arm that matches (optionally guarded: `PAT if cond =>`). Unlike C's `switch` there is
no fall-through, patterns can be literals, ranges, alternatives (`|`), bindings, tuples, structs, enum
variants, references and slices, and the match must be *exhaustive* - the compiler rejects it if some
value is not covered. `match` is an expression: all arms have the same type.

## Syntax and semantics of the example

```rust
use std::hint::black_box;

#[unsafe(no_mangle)]
#[inline(never)]
pub fn http_class(code: u16) -> u32 {
    match code {
        200 => 1,         // single value
        301 | 302 => 2,   // alternatives
        404 => 3,
        500..=599 => 4,   // inclusive range
        _ => 0,           // wildcard: everything else
    }                     // the match is the tail expression => returned
}

fn main() {
    let r = (http_class(black_box(302)), http_class(black_box(503)), http_class(black_box(7)));
    println!("http_class(302, 503, 7) = {r:?}");
}
```

| Syntax | Meaning |
|---|---|
| `u16` | unsigned 16-bit integer |
| `PAT => expr,` | an arm; arms are separated by commas (a block arm `=> { .. }` needs none) |
| `200` | literal pattern |
| `301 \| 302` | or-pattern: either value |
| `500..=599` | inclusive range pattern |
| `_` | wildcard, matches anything, binds nothing; required here for exhaustiveness over all `u16` |
| `(a, b, c)` / `{r:?}` | tuple of three `u32`, printed with `Debug` |

Common boilerplate (see [../README.md](../README.md#common-boilerplate)):
- `#[unsafe(no_mangle)]` - keep the plain symbol name `http_class`.
- `#[inline(never)]` - keep the function out-of-line.
- `std::hint::black_box(x)` - hides the codes from the optimizer.
- `println!` - type-checked formatting macro.

## In HIR

HIR (High-level IR) is the program after name resolution and desugaring; type checking runs on it,
but the inferred types live in side tables, so HIR still looks like untyped Rust. From `main.hir`:

```
fn http_class(code: u16)
    ->
        u32 {
    match code {
        200 => 1,
         // single value
            301 | 302 => 2,
         // alternatives
            404 => 3,
        500...599 => 4,
         // inclusive range
            _ => 0,
    } // wildcard: everything else
}
```

`match` is a primitive in HIR (other constructs such as `for`, `while` and `if let` are desugared *into*
`match`/`if`), so it stays a list of arms in source order. The pretty-printer is a bit rough here: the
trailing comments end up on separate, oddly indented lines, and the source range pattern `500..=599`
is printed as `500...599` (the old inclusive-range syntax; it means the same thing). Exhaustiveness is
not checked on HIR but on THIR. In MIR below, the arms are compiled into a decision tree of
`switchInt`s and range comparisons.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) The match
compiler builds a decision tree:

```
    bb0: {
        switchInt(copy _1) -> [200: bb7, 301: bb6, 302: bb6, 404: bb5, otherwise: bb2];
    }

    bb1: {
        _0 = const 0_u32;
        goto -> bb8;
    }

    bb2: {
        _2 = Le(const 500_u16, copy _1);
        switchInt(move _2) -> [0: bb1, otherwise: bb4];
    }

    bb3: {
        _0 = const 4_u32;
        goto -> bb8;
    }

    bb4: {
        _3 = Le(copy _1, const 599_u16);
        switchInt(move _3) -> [0: bb1, otherwise: bb3];
    }
```

- All literal patterns go into one multi-way `switchInt` on the `u16`; both `301` and `302` target `bb6`
  (the or-pattern).
- The range `500..=599` cannot be a switch case, so `otherwise` leads to two comparisons (`bb2`, `bb4`).
- `_` is `bb1`, reached from every failed test. Each arm writes `_0` and `goto -> bb8` (`return`).
- For an `enum` scrutinee you would see `discriminant(_x)` feeding the `switchInt` (see `for/`).

## In LLVM IR

**O0**: MIR `switchInt` with many targets maps directly onto an LLVM `switch`:

```llvm
start:
  %_0 = alloca [4 x i8], align 4
  switch i16 %code, label %bb2 [
    i16 200, label %bb7
    i16 301, label %bb6
    i16 302, label %bb6
    i16 404, label %bb5
  ]

bb2:                                              ; preds = %start
  %_2 = icmp ule i16 500, %code
  br i1 %_2, label %bb4, label %bb1
```

**O2**: the `switch` stays, the two range comparisons become one unsigned trick
(`code - 500 < 100`), and the arm values meet in a `phi`:

```llvm
bb2:                                              ; preds = %start
  %0 = add i16 %code, -500
  %or.cond = icmp ult i16 %0, 100
  %. = select i1 %or.cond, i32 4, i32 0
  br label %bb8
...
bb8:                                              ; preds = %start, %bb2, %bb5, %bb6
  %_0.sroa.0.0 = phi i32 [ 3, %bb5 ], [ 1, %start ], [ %., %bb2 ], [ 2, %bb6 ]
  ret i32 %_0.sroa.0.0
```

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
