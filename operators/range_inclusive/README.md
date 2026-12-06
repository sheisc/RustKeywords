# `..=` (inclusive range)

`a..=b` is the closed range from `a` up to **and including** `b`. Unlike `a..b` it is not
a plain struct literal: it desugars to a call of `std::ops::RangeInclusive::new(a, b)`
(the lang item `range_inclusive_new`), because `RangeInclusive` has a private third
field, `exhausted: bool`. That flag is what lets `0..=u8::MAX` yield all 256 values: the
iterator cannot represent "one past 255" in a `u8`, so after yielding `end` it sets
`exhausted` instead of incrementing. `..=b` alone is `RangeToInclusive { end: b }`. `..=`
cannot be overloaded; it shares `..`'s precedence (below `||`, above assignment) and is
non-associative. In patterns, `a..=b` is a range pattern (`match c { 'a'..='z' => .. }`).

## Syntax and semantics of the example

```rust
pub fn make_range(a: u8, b: u8) -> RangeInclusive<u8> {
    a..=b                               // RangeInclusive::new(a, b)
}

pub fn count_incl(a: u8, b: u8) -> u32 {
    let mut n = 0;
    for _ in a..=b {                    // a, a+1, ..., b (nothing if a > b)
        n += 1;
    }
    n
}
```

| Syntax | Meaning |
|---|---|
| `RangeInclusive<u8>` | `std::ops::RangeInclusive<Idx>`: `start`, `end` and a private `exhausted: bool` |
| `a..=b` | inclusive range; empty if `a > b` |
| `for _ in ..` | iterate, ignoring each item (`_` binds nothing) |
| `u8::MAX` | associated constant `255` |
| `{r:?}` in `println!` | `Debug` formatting, prints `1..=3` |
| `#[unsafe(no_mangle)]`, `#[inline(never)]`, `black_box`, `println!`, `fn main` | see [common boilerplate](../../README.md#common-boilerplate) |

`main` prints `1..=3 count(0..=255)=256 count(5..=4)=0`. The C loop
`for (uint8_t i = 0; i <= 255; i++)` never terminates; `0..=255` does.

## In HIR

Where `a..b` became a `Range { start, end }` literal, `a..=b` becomes a call of the lang
item `range_inclusive_new`, also inside the `for` desugaring:

```
    -> RangeInclusive<u8> { range_inclusive_new(a, b) }
...
            match into_iter(range_inclusive_new(a, b)) {
...
                        match next(&mut iter) {
```

## In MIR

The lang item is resolved to the real function, a call terminator:

```
    bb0: {
        _0 = std::ops::RangeInclusive::<u8>::new(copy _1, copy _2) -> [return: bb1, unwind continue];
    }
```

The loop is the usual `for` shape: `into_iter`, then `next(&mut iter)` and a `switchInt`
on the `Option` discriminant:

```
        _5 = std::ops::RangeInclusive::<u8>::new(copy _1, copy _2) -> [return: bb1, unwind continue];
...
    bb3: {
        _8 = &mut _6;
        _7 = <std::ops::RangeInclusive<u8> as Iterator>::next(copy _8) -> [return: bb4, unwind continue];
    }

    bb4: {
        _9 = discriminant(_7);
        switchInt(move _9) -> [0: bb7, 1: bb6, otherwise: bb5];
    }
```

## In LLVM IR

At O2 `new` is inlined. A `RangeInclusive<u8>` is three bytes, returned packed in an
`i24`: byte 0 is `exhausted` (`false` = 0; rustc reordered the fields), byte 1 `start`,
byte 2 `end`:

```llvm
define dso_local i24 @make_range(i8 noundef %a, i8 noundef %b) unnamed_addr #3 !guid !34 {
start:
  %_0.sroa.3.0.insert.ext = zext i8 %b to i24
  %_0.sroa.3.0.insert.shift = shl nuw i24 %_0.sroa.3.0.insert.ext, 16
  %_0.sroa.2.0.insert.ext = zext i8 %a to i24
  %_0.sroa.2.0.insert.shift = shl nuw nsw i24 %_0.sroa.2.0.insert.ext, 8
  %_0.sroa.2.0.insert.insert = or disjoint i24 %_0.sroa.3.0.insert.shift, %_0.sroa.2.0.insert.shift
  ret i24 %_0.sroa.2.0.insert.insert
}
```

The counting loop, including the `exhausted` logic, folds into the closed form
`a > b ? 0 : (b - a) + 1`, computed in `i32` so 256 fits (`range(i32 0, 257)` records the
possible results):

```llvm
define dso_local noundef range(i32 0, 257) i32 @count_incl(i8 noundef %a, i8 noundef %b) unnamed_addr #3 !guid !33 {
start:
  %_0.i.not.i6 = icmp ugt i8 %a, %b
  %0 = sub nuw i8 %b, %a
  %1 = zext i8 %0 to i32
  %2 = add nuw nsw i32 %1, 1
  %n.sroa.0.0.lcssa = select i1 %_0.i.not.i6, i32 0, i32 %2
  ret i32 %n.sroa.0.0.lcssa
}
```

Inclusive ranges are known to optimize slightly worse than `a..b` in complex loops
because of the extra flag; here LLVM removes it completely.

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
