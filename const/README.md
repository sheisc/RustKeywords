# `const`

`const NAME: T = expr;` declares a compile-time constant. Its initializer is evaluated by
the compiler (const evaluation; a failure such as overflow is a compile error), and the
value is *inlined* at every use - a `const` has no fixed address (each `&CONST` may yield
a fresh temporary, unlike a `static`). `const fn` marks a function that *may* be called in
const contexts; called at runtime, it's an ordinary function. `const` also appears in
`const { .. }` blocks, const generics (`<const N: usize>`), and `*const T` raw pointers.
Roughly: `const` ~ C++ `constexpr` variable, `const fn` ~ `constexpr` function.

## Syntax and semantics of the example

```rust
const SECS_PER_MIN: u64 = 60;              // type annotation is mandatory for consts
const SECS_PER_HOUR: u64 = minutes(60);    // calls a const fn at compile time

const fn minutes(m: u64) -> u64 {
    m * SECS_PER_MIN                       // tail expression; uses another const
}

pub fn to_secs(h: u64, m: u64) -> u64 {
    h * SECS_PER_HOUR + minutes(m)         // minutes(m) here runs at runtime
}

fn main() {
    let s = to_secs(black_box(2), black_box(30));
    println!("2h30m = {s} s");             // 2h30m = 9000 s
}
```

| Syntax | Meaning |
|---|---|
| `const NAME: u64 = ..;` | module-level item; `u64` = `uint64_t`; names are SCREAMING_CASE by convention |
| items order | items can be used before their definition (`minutes` is defined after `SECS_PER_HOUR`) |
| `const fn` | usable in const contexts; only a restricted subset of Rust allowed inside |
| `h * SECS_PER_HOUR + minutes(m)` | ordinary expression; debug builds check overflow at runtime |
| `#[unsafe(no_mangle)]`, `#[inline(never)]` (on `to_secs`), `black_box`, `println!` | see [common boilerplate](../README.md#common-boilerplate) |

## In HIR

HIR (High-level IR) is the source after name resolution and desugaring (macros expanded,
`for`/`while`/`if let` lowered); type checking runs on it, but the inferred types live in
side tables, so the HIR printout still looks untyped. `const` items look the same as in the source:

```
const SECS_PER_MIN: u64 = 60;
const SECS_PER_HOUR: u64 = minutes(60);
...
const fn minutes(m: u64) -> u64 { m * SECS_PER_MIN }
...
    h * SECS_PER_HOUR + minutes(m) // SECS_PER_HOUR becomes the literal 3600
```

HIR still contains items, so `const` and `const fn` declarations are unchanged, and the
use `SECS_PER_HOUR` is still a path to the item (name-resolved but not yet evaluated) -
the value `3600` does not appear in HIR. Constant evaluation happens later, on MIR: below,
each const has its own MIR body that the compile-time interpreter runs, and in `to_secs`
the use becomes the operand `const SECS_PER_HOUR` rather than a load from memory.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) Consts get their own MIR bodies -
this is what the compile-time interpreter (CTFE) executes:

```
const SECS_PER_MIN: u64 = const 60_u64;

const SECS_PER_HOUR: u64 = {
    let mut _0: u64;

    bb0: {
        ConstEvalCounter;
        _0 = minutes(const 60_u64) -> [return: bb1, unwind continue];
    }
```

Uses of a const are operands `const NAME`, not loads from memory:

```
fn to_secs(_1: u64, _2: u64) -> u64 {
    debug h => _1;
    debug m => _2;
    ...
    bb0: {
        _4 = MulWithOverflow(copy _1, const SECS_PER_HOUR);
        assert(!move (_4.1: bool), "attempt to compute `{} * {}`, which would overflow", copy _1, const SECS_PER_HOUR) -> [success: bb1, unwind continue];
    }

    bb1: {
        _3 = move (_4.0: u64);
        _5 = minutes(copy _2) -> [return: bb2, unwind continue];
    }
```

`_0` is the return place, `_1`/`_2` the arguments. `assert` is the debug-build overflow
check (a panic on failure); the runtime call to `minutes` is a terminator returning to
`bb2`. The `const fn` has *two* MIR bodies: a normal one, and one marked
`// MIR FOR CTFE` used by the compile-time interpreter (it still has
`StorageLive(_2)` / `StorageDead(_2)`, which mark where a local's storage is live).

## In LLVM IR

No global exists for `SECS_PER_MIN` or `SECS_PER_HOUR`: the names don't appear anywhere in
the `.ll` files. The MIR operand `const SECS_PER_HOUR` was evaluated to the immediate
`3600`; the MIR `assert` became an overflow intrinsic plus a `br` to a panic block, and
`minutes(m)` with a runtime argument is a real call:

```llvm
define dso_local i64 @to_secs(i64 %h, i64 %m) unnamed_addr #2 !guid !23 {
start:
  %0 = call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %h, i64 3600)
  ...
bb1:                                              ; preds = %start
; call main::minutes
  %_5 = call i64 @_RNvCs1jncfiK3wUw_4main7minutes(i64 %m)
```

And the `const fn` itself is a normal (internal) function with `60` inlined:

```llvm
define internal i64 @_RNvCs1jncfiK3wUw_4main7minutes(i64 %m) unnamed_addr #1 !guid !19 {
start:
  %0 = call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %m, i64 60)
```

At O2 `minutes` is inlined too:

```llvm
define dso_local noundef i64 @to_secs(i64 noundef %h, i64 noundef %m) unnamed_addr #3 !guid !18 {
start:
  %_3 = mul i64 %h, 3600
  %_4 = mul i64 %m, 60
  %_0 = add i64 %_4, %_3
  ret i64 %_0
}
```

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
