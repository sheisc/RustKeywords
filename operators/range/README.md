# `..` (range)

`a..b` is the half-open range from `a` up to but not including `b`. It is pure syntax
sugar for a struct literal of `std::ops::Range { start: a, end: b }`; the half-bounded
forms `a..`, `..b` and `..` build `RangeFrom`, `RangeTo` and `RangeFull`. There is no
range-specific machine code: the struct is just two fields, and all behavior (iteration
in `for`, `contains`, slicing via `Index<Range<usize>>`) comes from trait impls on these
types. `..` cannot be overloaded. It has the second-lowest precedence of all operators,
below `||` and above only assignment (`=`, `+=`, ...) and `return`/`break`/closures, and is
non-associative (`a..b..c` is an error; `0..n + 1` is `0..(n + 1)`). In patterns `..` has
other meanings ("rest of the fields/elements"), and in struct literals `..base` is
functional update syntax.

## Syntax and semantics of the example

```rust
pub fn make_range(a: u32, b: u32) -> Range<u32> {
    a..b                                // Range { start: a, end: b }
}

pub fn sum_range(a: u32, b: u32) -> u32 {
    let mut total = 0;
    for i in a..b {                     // i = a, a+1, ..., b-1
        total += i;
    }
    total
}

pub fn mid(s: &[u8]) -> &[u8] {
    &s[1..3]                            // sub-slice of elements 1 and 2
}
```

| Syntax | Meaning |
|---|---|
| `Range<u32>` | the generic struct `std::ops::Range<Idx> { pub start: Idx, pub end: Idx }` |
| `a..b` | `Range { start: a, end: b }`; empty if `a >= b` (never panics on its own) |
| `for i in a..b` | like C's `for (i = a; i < b; i++)`; `Range<u32>` is itself an `Iterator` |
| `&[u8]` | slice: pointer + length (a "fat pointer") |
| `&s[1..3]` | `Index<Range<usize>>` on a slice: bounds-checked sub-slice (like `std::span::subspan(1, 2)`) |
| `r.len()` in `main` | `ExactSizeIterator::len` = `end - start` |
| `{r:?}` in `println!` | `Debug` formatting, prints `2..5` |
| `#[unsafe(no_mangle)]`, `#[inline(never)]`, `black_box`, `println!`, `fn main` | see [common boilerplate](../../README.md#common-boilerplate) |

## In HIR

The desugaring is already done in HIR: every `..` has become a `Range { start, end }`
struct literal - including inside the `for` loop and the index expression:

```
fn make_range(a: u32, b: u32) -> Range<u32> { Range { start: a, end: b } }
...
            match into_iter(Range { start: a, end: b }) {
...
fn mid(s: &'_ [u8]) -> &'_ [u8] { &s[Range { start: 1, end: 3 }] }
```

## In MIR

Building the range is an aggregate rvalue, the same as for any user struct:

```
    bb0: {
        _0 = std::ops::Range::<u32> { start: copy _1, end: copy _2 };
        return;
    }
```

The range itself is not special in the loop: the `for` calls `IntoIterator::into_iter`
(identity for a `Range`) and then `Iterator::next` until it returns `None`:

```
        _5 = std::ops::Range::<u32> { start: copy _1, end: copy _2 };
        _4 = <std::ops::Range<u32> as IntoIterator>::into_iter(move _5) -> [return: bb1, unwind continue];
...
    bb2: {
        _8 = &mut _6;
        _7 = <std::ops::Range<u32> as Iterator>::next(copy _8) -> [return: bb3, unwind continue];
    }
```

Slicing builds a `Range<usize>` and calls the slice's `Index` impl, which does the
bounds checks:

```
        _2 = std::ops::Range::<usize> { start: const 1_usize, end: const 3_usize };
        _0 = <[u8] as Index<std::ops::Range<usize>>>::index(copy _1, move _2) -> [return: bb1, unwind continue];
```

## In LLVM IR

A `Range<u32>` is returned as a plain pair of `i32`s - identical at O0 and O2:

```llvm
define dso_local { i32, i32 } @make_range(i32 noundef %a, i32 noundef %b) unnamed_addr #3 !guid !51 {
start:
  %0 = insertvalue { i32, i32 } poison, i32 %a, 0
  %1 = insertvalue { i32, i32 } %0, i32 %b, 1
  ret { i32, i32 } %1
}
```

At O2, `next()` is inlined into `start < end` checks, and LLVM then recognizes the sum
and replaces the whole loop with a closed-form formula (no loop is left; note the
`i33` arithmetic used to avoid overflow in the intermediate product):

```llvm
start:
  %_53 = icmp ult i32 %0, %b
  br i1 %_53, label %bb2.preheader, label %bb3
...
  %10 = mul i33 %6, %9
  %11 = lshr i33 %10, 1
```

`&s[1..3]` becomes one length check (`len > 2`, i.e. `end <= len`; `start <= end` is known
at compile time) and a `getelementptr` by `start`; the new length is the constant `2`:

```llvm
start:
  %_2 = icmp samesign ugt i64 %s.1, 2
  br i1 %_2, label %bb1, label %bb2, !prof !53
...
bb1:                                              ; preds = %start
  %_9 = getelementptr inbounds nuw i8, ptr %s.0, i64 1
  %0 = insertvalue { ptr, i64 } poison, ptr %_9, 0
  %1 = insertvalue { ptr, i64 } %0, i64 2, 1
  ret { ptr, i64 } %1
```

The failure path calls `core::slice::index::slice_index_fail`, which panics with
"range end index 3 out of range for slice of length ..".

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
