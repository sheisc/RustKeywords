# `for`

`for PAT in EXPR { body }` is Rust's only `for` loop: an iterator loop (like C++'s range-based
`for (auto x : c)`), there is no C-style `for (init; cond; step)`. `EXPR` is converted with
`IntoIterator::into_iter`, then `Iterator::next()` is called repeatedly; each `Some(item)` is matched
against the irrefutable pattern `PAT`, and `None` ends the loop. A `for` loop has type `()`. (`for` also
appears in higher-ranked trait bounds `for<'a> Fn(&'a T)`, unrelated to looping.)

## Syntax and semantics of the example

```rust
use std::hint::black_box;

#[unsafe(no_mangle)]
#[inline(never)]
pub fn sum_to(n: u64) -> u64 {
    let mut total = 0;        // u64, inferred from `total += i` and the return type
    for i in 1..=n {          // RangeInclusive<u64>: 1, 2, ..., n
        total += i;           // overflow-checked in debug builds
    }
    total                     // tail expression
}

fn main() {
    let r = sum_to(black_box(100));
    println!("sum_to(100) = {r}");
}
```

| Syntax | Meaning |
|---|---|
| `u64` | unsigned 64-bit integer |
| `1..=n` | inclusive range expression, type `std::ops::RangeInclusive<u64>` (`1..n` would exclude `n`) |
| `for i in ..` | `i` is a fresh immutable binding per iteration (a pattern; could be `(a, b)`, `&x`, `_`) |
| `total += i;` | compound assignment on a `let mut` binding |
| `total` | implicit return |

Desugaring (roughly what the compiler builds):

```rust
let mut iter = IntoIterator::into_iter(1..=n);
loop { match iter.next() { Some(i) => { total += i; } None => break } }
```

Common boilerplate (see [../README.md](../README.md#common-boilerplate)):
- `#[unsafe(no_mangle)]` - keep the plain symbol name `sum_to`.
- `#[inline(never)]` - keep the function out-of-line.
- `std::hint::black_box(x)` - hides `100` so the sum is not precomputed.
- `println!` - type-checked formatting macro.

## In HIR

HIR (High-level IR) is the program after name resolution and desugaring; type checking runs on it,
but the inferred types live in side tables, so HIR still looks like untyped Rust. From `main.hir`:

```
    {
        let _t =
            match into_iter(range_inclusive_new(1, n)) {
                mut iter =>
                    loop {
                        match next(&mut iter) {
                            None {} => break,
                            Some {  0: i } => { total += i; }
                        }
                    },
            };
        _t
    };
```

There is no `for` in HIR. `for i in 1..=n { total += i; }` becomes: build the range (`1..=n` is itself
lowered to `range_inclusive_new(1, n)`), call `IntoIterator::into_iter` on it, bind the result to
`mut iter` via a one-arm `match`, then `loop` calling `Iterator::next(&mut iter)`; `None` breaks and
`Some { 0: i }` binds the loop pattern and runs the body. `into_iter`/`next` are printed by their short
names but are resolved lang items. The `let _t = ...; _t` block keeps temporaries' drop order right. MIR
below shows exactly these `into_iter`/`next` calls and the `switchInt` on the `Option` discriminant.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) The
desugaring above is visible literally:

```
    bb0: {
        _2 = const 0_u64;
        _4 = std::ops::RangeInclusive::<u64>::new(const 1_u64, copy _1) -> [return: bb1, unwind continue];
    }

    bb1: {
        _3 = <std::ops::RangeInclusive<u64> as IntoIterator>::into_iter(move _4) -> [return: bb2, unwind continue];
    }

    bb2: {
        _5 = move _3;
        goto -> bb3;
    }

    bb3: {
        _7 = &mut _5;
        _6 = <std::ops::RangeInclusive<u64> as Iterator>::next(copy _7) -> [return: bb4, unwind continue];
    }

    bb4: {
        _8 = discriminant(_6);
        switchInt(move _8) -> [0: bb7, 1: bb6, otherwise: bb5];
    }

    bb5: {
        unreachable;
    }

    bb6: {
        _9 = copy ((_6 as Some).0: u64);
```

- `1..=n` is a call to `RangeInclusive::new`; calls are terminators `-> [return: bbN, unwind continue]`
  (where to go on normal return, and that a panic just keeps unwinding - nothing to drop here).
- The hidden iterator is `_5` (`debug iter => _5`); `next()` gets a mutable borrow `_7 = &mut _5`.
- `discriminant(_6)` reads the `Option` tag: `0` = `None` -> `bb7` (return `total`), `1` = `Some` ->
  `bb6`, where `(_6 as Some).0` extracts the payload into `i` (`_9`). `otherwise` is `unreachable`.
- `bb8` stores the checked sum back into `_2` and does `goto -> bb3` (next iteration).

## In LLVM IR

**O0**: real calls to `RangeInclusive::new`, `into_iter` and `next` (not inlined); the `Option<u64>` is
returned as `{ i64, i64 }` (tag, value) and the MIR `switchInt` on the discriminant becomes `trunc` + `br`:

```llvm
  %_8 = load i64, ptr %_6, align 8
  %4 = getelementptr inbounds i8, ptr %_6, i64 8
  %5 = load i64, ptr %4, align 8
  %6 = trunc nuw i64 %_8 to i1
  br i1 %6, label %bb6, label %bb7
```

**O2**: everything is inlined and the loop is gone - LLVM replaced it with a closed form of
n(n+1)/2, computed in 65-bit arithmetic to avoid intermediate overflow:

```llvm
bb4.preheader:                                    ; preds = %start
  %0 = shl i64 %n, 1
  %1 = add i64 %n, -1
  %2 = zext i64 %1 to i65
  %3 = add i64 %n, -2
  %4 = zext i64 %3 to i65
  %5 = mul i65 %2, %4
  %6 = lshr i65 %5, 1
  %7 = trunc nuw i65 %6 to i64
  %8 = add i64 %0, %7
  %9 = add i64 %8, -1
  br label %bb5
```

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
