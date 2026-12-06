# `>=` (greater than or equal to)

`a >= b` is the *greater than or equal to* comparison and has type `bool`. Comparison operators `==` `!=` `<` `>`
`<=` `>=` all share one precedence level, below `|` and above `&&`, and are **non-associative**
(the Reference lists them as "Require parentheses"): `a >= b >= c` and even `a < b == c` are
compile errors, unlike C where `a < b < c` silently compares a `0`/`1` with `c`. Write
`(a >= b) == c` or `a >= b && b >= c`. For other types `a >= b` calls `PartialOrd::ge(&a, &b)` (trait `std::cmp::PartialOrd`, whose one required method is `partial_cmp(&self, &Self) -> Option<Ordering>`; `lt`/`le`/`gt`/`ge` have default bodies built on it, and `None` ("unordered", e.g. a NaN) makes them all false). `Ord` (requires `Eq` + `PartialOrd`) is the total order with `cmp -> Ordering`, needed by `sort` and `BTreeMap`; `f64` is `PartialOrd` but not `Ord`. Both operands are taken by reference, so comparing doesn't move them.

## Syntax and semantics of the example

```rust
// `a >= b` -> bool. Built in for primitives; for other types it is
// PartialOrd::ge(&a, &b). Comparisons don't chain: `a >= b >= c` is an error.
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
pub fn ge_i32(a: i32, b: i32) -> bool {
    a >= b // built in: a single integer compare
}

#[unsafe(no_mangle)]
#[inline(never)]
pub fn ge_f64(a: f64, b: f64) -> bool {
    a >= b // IEEE 754: every ordering comparison with NaN is false
}

#[unsafe(no_mangle)]
#[inline(never)]
pub fn ge_point(a: &Point, b: &Point) -> bool {
    *a >= *b // trait call <Point as PartialOrd>::ge(a, b); operands are not moved
}

fn main() {
    let (a, b) = (black_box(1), black_box(2));
    let nan = black_box(f64::NAN);
    let p = Point { x: black_box(1), y: 5 };
    let q = Point { x: 1, y: black_box(7) };
    println!("{a} >= {b}: {}", ge_i32(a, b));
    println!("NaN >= NaN: {}, 1.0 >= NaN: {}", ge_f64(nan, nan), ge_f64(1.0, nan));
    println!("p >= q: {}", ge_point(&p, &q));
    // `a >= b == true` would not compile; parenthesize:
    println!("(a >= b) == true: {}", (a >= b) == true);
}
```

| Syntax | Meaning |
|---|---|
| `#[derive(PartialEq, Eq, PartialOrd, Ord)]` | let the compiler write the impls: `eq` compares fields in order with `&&`; `partial_cmp`/`cmp` compare lexicographically (`x` first, then `y`), so the derived order follows field declaration order. C++20's `= default` `operator==`/`operator<=>` is the analogue |
| `pub struct Point { x: i32, y: i32 }` | plain struct with private fields (no constructor needed inside the module) |
| `a >= b` on `i32` / `f64` | built-in comparison; both sides must have the **same type** (no implicit `i32` -> `f64` conversion as in C; `1 >= 1.0` is a type error) |
| `*a >= *b` | compares the `Point`s, not the references; the operator auto-borrows its operands, so `*a` is not moved out (comparing `a >= b` on `&Point` would also work, via the blanket `impl PartialOrd for &A`) |
| `f64::NAN` | IEEE 754 Not-a-Number: unordered with everything, including itself |
| `(a >= b) == true` | the parentheses are required; without them it doesn't parse as a chain |
| `let (a, b) = (..)` | tuple pattern binding two variables at once |
| `#[unsafe(no_mangle)]`, `#[inline(never)]`, `black_box`, `println!` | see [common boilerplate](../../README.md#common-boilerplate) |

Output of `make run`: `NaN >= NaN` and `1.0 >= NaN` are both `false`. So for floats `a >= b` is **not** the same as `!(a < b)`: with a NaN both are false.

## In HIR

HIR is the source after name resolution and desugaring (macros expanded, `derive`s turned into impls).
The comparison itself is not desugared - the built-in and the overloaded `>=` look identical:

```
fn ge_point(a: &'_ Point, b: &'_ Point)
    ->
        bool {
    *a >=
        *b // trait call <Point as PartialOrd>::ge(a, b); operands are not moved
}
```

The `derive` expanded into ordinary impls (marked `#[attr = AutomaticallyDerived]`):

```
impl ::core::cmp::PartialOrd for Point {
    #[attr = Inline(Hint)]
    fn partial_cmp(&self, other: &'_ Self)
        ->
            ::core::option::Option<::core::cmp::Ordering> {
        ::core::option::Option::Some(::core::cmp::Ord::cmp(self, other))
    }
}
```

Because `Ord` is derived too, the derived `partial_cmp` just wraps `Ord::cmp` in `Some`. `ge` itself
is not generated - `Point` inherits `PartialOrd`'s default `ge`.

The parenthesized comparison survives as written inside the expanded `println!`:

```
                super let args = (&((a >= b) == true),);
```

## In MIR

On primitives `>=` is a built-in binary operation - the same for `i32` and `f64`, no overflow
check, no call: both `ge_i32` and `ge_f64` are just `_0 = Ge(copy _1, copy _2);` followed by `return`. On `Point`
it becomes a call of the trait method (a terminator with a successor block), and the references are
passed straight through (`copy _1`) - that's the auto-borrow:

```
        _0 = <Point as PartialOrd>::ge(copy _1, copy _2) -> [return: bb1, unwind continue];
```

The derived `partial_cmp` is a call of `<Point as Ord>::cmp` wrapped in `Option::<std::cmp::Ordering>::Some`, and `cmp` matches on `Ord::cmp` of `x`, then `y`.

## In LLVM IR

At O0 the built-ins are a single `icmp` (signed predicate `sge`, because `i32` is signed; `u32` would use `uge`) or `fcmp`, and `Point` is a call to the impl:

```llvm
define dso_local zeroext i1 @ge_i32(i32 %a, i32 %b) unnamed_addr #2 !guid !32 {
start:
  %_0 = icmp sge i32 %a, %b
  ret i1 %_0
}
...
define dso_local zeroext i1 @ge_f64(double %a, double %b) unnamed_addr #2 !guid !31 {
start:
  %_0 = fcmp oge double %a, %b
  ret i1 %_0
}
...
define dso_local zeroext i1 @ge_point(ptr align 4 %a, ptr align 4 %b) unnamed_addr #2 !guid !33 {
start:
; call <main::Point as core::cmp::PartialOrd>::ge
  %_0 = call zeroext i1 @_RNvYNtCs9UiQbZWBfh0_4main5PointNtNtCsiNekjdl96nZ_4core3cmp10PartialOrd2geB4_(ptr align 4 %a, ptr align 4 %b)
  ret i1 %_0
}
```

The `fcmp` predicate encodes the NaN rule: `oge` = **ordered and** greater than or equal to, i.e. false if either operand is NaN. C compilers emit the same predicate for `>=` on `double`.
The trait's default `ge`, instantiated for `Point`, is also in the O0 file: it calls `partial_cmp` and checks the result. `partial_cmp` returns `Option<Ordering>` in one `i8`: `Less`=-1, `Equal`=0, `Greater`=1, and `None` uses the spare value -2 (a niche), so `icmp eq i8 %1, -2` is the "unordered -> false" check.

At O2 everything is inlined into `ge_point`: two field loads (`getelementptr` +4 for `y`), the compares
and a `select` instead of branches:

```llvm
define dso_local noundef zeroext i1 @ge_point(ptr noalias nofree noundef readonly align 4 captures(none) dereferenceable(8) %a, ptr noalias nofree noundef readonly align 4 captures(none) dereferenceable(8) %b) unnamed_addr #4 !guid !23 {
start:
  %_8 = load i32, ptr %a, align 4, !noundef !15
  %_9 = load i32, ptr %b, align 4, !noundef !15
  %0 = icmp eq i32 %_8, %_9
  %1 = icmp sge i32 %_8, %_9
  %2 = getelementptr inbounds nuw i8, ptr %a, i64 4
  %_10 = load i32, ptr %2, align 4
  %3 = getelementptr inbounds nuw i8, ptr %b, i64 4
  %_11 = load i32, ptr %3, align 4
  %4 = icmp sge i32 %_10, %_11
  %_6.sroa.0.0 = select i1 %0, i1 %4, i1 %1
  ret i1 %_6.sroa.0.0
}
```

That is the lexicographic order: if the `x`s are equal use `y >= y'`, otherwise `x >= x'`. The `Option<Ordering>`, the `match` and the calls are all gone.

The float functions are unchanged at O2 (one `fcmp oge`).

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
