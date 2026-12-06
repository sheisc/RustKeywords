# `!=` (not equal)

`a != b` is the *not equal to* comparison and has type `bool`. Comparison operators `==` `!=` `<` `>`
`<=` `>=` all share one precedence level, below `|` and above `&&`, and are **non-associative**
(the Reference lists them as "Require parentheses"): `a != b != c` and even `a < b == c` are
compile errors, unlike C where `a < b < c` silently compares a `0`/`1` with `c`. Write
`(a != b) == c` or `a != b && b != c`. For other types `a != b` calls `PartialEq::ne(&a, &b)` (trait `std::cmp::PartialEq`; `ne` has a default body `!self.eq(other)`, so implementing `eq` is enough). `PartialEq` alone does not promise that `x == x` (floats: `NaN != NaN`); the marker trait `Eq` adds that promise (a full equivalence relation), which is what `HashMap` keys need. Both operands are taken by reference, so comparing doesn't move them.

## Syntax and semantics of the example

```rust
// `a != b` -> bool. Built in for primitives; for other types it is
// PartialEq::ne(&a, &b). Comparisons don't chain: `a != b != c` is an error.
use std::hint::black_box;

// derive compares field by field (PartialOrd/Ord: lexicographically, x then y).
// Operators only need the Partial* traits; Eq/Ord promise a total relation.
#[derive(PartialEq, Eq, PartialOrd, Ord)]
pub struct Point {
    x: i32,
    y: i32,
}

#[unsafe(no_mangle)]
#[inline(never)]
pub fn ne_i32(a: i32, b: i32) -> bool {
    a != b // built in: a single integer compare
}

#[unsafe(no_mangle)]
#[inline(never)]
pub fn ne_f64(a: f64, b: f64) -> bool {
    a != b // IEEE 754: NaN != x is true for every x, even NaN
}

#[unsafe(no_mangle)]
#[inline(never)]
pub fn ne_point(a: &Point, b: &Point) -> bool {
    *a != *b // trait call <Point as PartialEq>::ne(a, b); operands are not moved
}

fn main() {
    let (a, b) = (black_box(1), black_box(2));
    let nan = black_box(f64::NAN);
    let p = Point { x: black_box(1), y: 5 };
    let q = Point { x: 1, y: black_box(7) };
    println!("{a} != {b}: {}", ne_i32(a, b));
    println!("NaN != NaN: {}, 1.0 != NaN: {}", ne_f64(nan, nan), ne_f64(1.0, nan));
    println!("p != q: {}", ne_point(&p, &q));
    // `a != b == true` would not compile; parenthesize:
    println!("(a != b) == true: {}", (a != b) == true);
}
```

| Syntax | Meaning |
|---|---|
| `#[derive(PartialEq, Eq, PartialOrd, Ord)]` | let the compiler write the impls: `eq` compares fields in order with `&&`; `partial_cmp`/`cmp` compare lexicographically (`x` first, then `y`), so the derived order follows field declaration order. C++20's `= default` `operator==`/`operator<=>` is the analogue |
| `pub struct Point { x: i32, y: i32 }` | plain struct with private fields (no constructor needed inside the module) |
| `a != b` on `i32` / `f64` | built-in comparison; both sides must have the **same type** (no implicit `i32` -> `f64` conversion as in C; `1 != 1.0` is a type error) |
| `*a != *b` | compares the `Point`s, not the references; the operator auto-borrows its operands, so `*a` is not moved out (comparing `a != b` on `&Point` would also work, via the blanket `impl PartialEq for &A`) |
| `f64::NAN` | IEEE 754 Not-a-Number: unordered with everything, including itself |
| `(a != b) == true` | the parentheses are required; without them it doesn't parse as a chain |
| `let (a, b) = (..)` | tuple pattern binding two variables at once |
| `#[unsafe(no_mangle)]`, `#[inline(never)]`, `black_box`, `println!` | see [common boilerplate](../../README.md#common-boilerplate) |

Output of `make run`: `NaN != NaN` and `1.0 != NaN` are both `true`. For floats `!=` is exactly `!(a == b)`, so it is the one comparison that is *true* for NaN.

## In HIR

HIR is the source after name resolution and desugaring (macros expanded, `derive`s turned into impls).
The comparison itself is not desugared - the built-in and the overloaded `!=` look identical:

```
fn ne_point(a: &'_ Point, b: &'_ Point)
    ->
        bool {
    *a !=
        *b // trait call <Point as PartialEq>::ne(a, b); operands are not moved
}
```

The `derive` expanded into ordinary impls (marked `#[attr = AutomaticallyDerived]`):

```
impl ::core::cmp::PartialEq for Point {
    #[attr = Inline(Hint)]
    fn eq(&self, other: &'_ Self)
        -> bool { self.x == other.x && self.y == other.y }
}
```

The parenthesized comparison survives as written inside the expanded `println!`:

```
                super let args = (&((a != b) == true),);
```

## In MIR

On primitives `!=` is a built-in binary operation - the same for `i32` and `f64`, no overflow
check, no call: both `ne_i32` and `ne_f64` are just `_0 = Ne(copy _1, copy _2);` followed by `return`. On `Point`
it becomes a call of the trait method (a terminator with a successor block), and the references are
passed straight through (`copy _1`) - that's the auto-borrow:

```
        _0 = <Point as PartialEq>::ne(copy _1, copy _2) -> [return: bb1, unwind continue];
```

The derived `eq` shows that `&&` short-circuits: `switchInt` skips comparing `y` if `x` differs:

```
    ...
    bb0: {
        _4 = copy ((*_1).0: i32);
        _5 = copy ((*_2).0: i32);
        _3 = Eq(move _4, move _5);
        switchInt(move _3) -> [0: bb2, otherwise: bb1];
    }

    bb1: {
        _6 = copy ((*_1).1: i32);
        _7 = copy ((*_2).1: i32);
        _0 = Eq(move _6, move _7);
        goto -> bb3;
    }

    bb2: {
        _0 = const false;
        goto -> bb3;
```

## In LLVM IR

At O0 the built-ins are a single `icmp` (`ne`; equality needs no signed/unsigned variant) or `fcmp`, and `Point` is a call to the impl:

```llvm
define dso_local zeroext i1 @ne_i32(i32 %a, i32 %b) unnamed_addr #2 !guid !30 {
start:
  %_0 = icmp ne i32 %a, %b
  ret i1 %_0
}
...
define dso_local zeroext i1 @ne_f64(double %a, double %b) unnamed_addr #2 !guid !29 {
start:
  %_0 = fcmp une double %a, %b
  ret i1 %_0
}
...
define dso_local zeroext i1 @ne_point(ptr align 4 %a, ptr align 4 %b) unnamed_addr #2 !guid !31 {
start:
; call <main::Point as core::cmp::PartialEq>::ne
  %_0 = call zeroext i1 @_RNvYNtCs2UzHnjpYTwf_4main5PointNtNtCsiNekjdl96nZ_4core3cmp9PartialEq2neB4_(ptr align 4 %a, ptr align 4 %b)
  ret i1 %_0
}
```

The `fcmp` predicate encodes the NaN rule: `une` = **unordered or** not equal, i.e. true if either operand is NaN. C compilers emit the same predicate for `!=` on `double`.

The trait's default `ne`, instantiated for `Point`, is also in the O0 file:

```llvm
define internal zeroext i1 @_RNvYNtCs2UzHnjpYTwf_4main5PointNtNtCsiNekjdl96nZ_4core3cmp9PartialEq2neB4_(ptr align 4 %self, ptr align 4 %other) unnamed_addr #0 !guid !28 {
start:
; call <main::Point as core::cmp::PartialEq>::eq
  %_3 = call zeroext i1 @_RNvXs_Cs2UzHnjpYTwf_4mainNtB4_5PointNtNtCsiNekjdl96nZ_4core3cmp9PartialEq2eqB4_(ptr align 4 %self, ptr align 4 %other)
  %_0 = xor i1 %_3, true
  ret i1 %_0
}
```


At O2 everything is inlined into `ne_point`: two field loads (`getelementptr` +4 for `y`), the compares
and a `select` instead of branches:

```llvm
define dso_local noundef zeroext i1 @ne_point(ptr noalias nofree noundef readonly align 4 captures(none) dereferenceable(8) %a, ptr noalias nofree noundef readonly align 4 captures(none) dereferenceable(8) %b) unnamed_addr #4 !guid !23 {
start:
  %_5 = load i32, ptr %a, align 4, !noundef !15
  %_6 = load i32, ptr %b, align 4, !noundef !15
  %_4 = icmp ne i32 %_5, %_6
  %0 = getelementptr inbounds nuw i8, ptr %a, i64 4
  %_7 = load i32, ptr %0, align 4
  %1 = getelementptr inbounds nuw i8, ptr %b, i64 4
  %_8 = load i32, ptr %1, align 4
  %2 = icmp ne i32 %_7, %_8
  %_3.sroa.0.0 = select i1 %_4, i1 true, i1 %2
  ret i1 %_3.sroa.0.0
}
```

`!eq` was folded into the fields: `x != x' || y != y'` (`select i1 %_4, i1 true, i1 %2`).

The float functions are unchanged at O2 (one `fcmp une`).

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
