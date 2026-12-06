# `Self`

`Self` (capital S) is a type alias available inside `impl` and `trait` blocks (and in struct/enum
definitions) that names the implementing type. In `impl Point`, `Self` is `Point`; in a trait, `Self`
is "whatever type implements this trait" (e.g. `fn new() -> Self`), with an implicit `?Sized` bound.
It can also be used as a constructor: `Self { .. }`, `Self(..)`, `Self::Variant`. It is roughly the
injected class name in C++ (`Point` inside `struct Point`), but also works generically in traits. Not to
be confused with `self`, the method receiver (see `../self`).

## Syntax and semantics of the example

```rust
struct Point {
    x: i32,
    y: i32,
}

impl Point {
    #[unsafe(no_mangle)]
    #[inline(never)]
    fn swapped(x: i32, y: i32) -> Self {   // -> Point
        Self { x: y, y: x }                // Point { x: y, y: x }
    }
}

fn main() {
    let p = Point::swapped(black_box(1), black_box(2));  // path call, no receiver
    println!("({}, {})", p.x, p.y);
}
```

| Syntax | Meaning |
|---|---|
| `impl Point { fn swapped(...) }` | An *associated function* (no `self` parameter): like a C++ `static` member function. |
| `-> Self` | Return type `Point`. |
| `Self { x: y, y: x }` | Struct expression via the alias; `field: value`, so `x` gets parameter `y` and vice versa. Tail expression, returned by value. |
| `Point::swapped(...)` | Called through the type's path (C++ `Point::swapped(...)`), not with method syntax. |
| `p.x`, `p.y` | Field reads; `{}` placeholders are filled in order. |
| `#[unsafe(no_mangle)]` on an associated fn | Symbol is just `swapped`. See [../README.md#common-boilerplate](../README.md#common-boilerplate). |
| `#[inline(never)]`, `black_box`, `println!` | Shared boilerplate, see [../README.md#common-boilerplate](../README.md#common-boilerplate). |

## In HIR

HIR (High-level IR, `main.hir`) is the program after name resolution and desugaring. Type checking
runs on HIR, but its results are kept in side tables, so HIR still looks untyped. The keyword is printed as written:

```
impl Point {
    // `-> Self` and `Self { .. }` are just `-> Point` and `Point { .. }`.
    #[attr = NoMangle]
    #[attr = Inline(Never)]
    fn swapped(x: i32, y: i32) -> Self { Self { x: y, y: x } }
}
```

Name resolution has already run, and in HIR each `Self` path points to the `impl`'s self type
(`Point`). The pretty-printer still prints the original spelling, so `Self` looks unchanged. In MIR
(next section), the type is written out as `Point`.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) `Self` was resolved
long before MIR; it already says `Point`:

```
fn <impl at src/main.rs:10:1: 10:11>::swapped(_1: i32, _2: i32) -> Point {
    debug x => _1;
    debug y => _2;
    let mut _0: Point;

    bb0: {
        _0 = Point { x: copy _2, y: copy _1 };
        return;
    }
}
```

`_0` (the return place) is assigned the whole aggregate at once; `x` is filled from `_2` (`y`) and `y`
from `_1` (`x`). In `main` it is an ordinary call, and printing borrows the fields as places `_1.0` /
`_1.1`:

```
    bb2: {
        _1 = Point::swapped(move _2, move _3) -> [return: bb3, unwind continue];
    }

    bb3: {
        _7 = &(_1.0: i32);
        _8 = &(_1.1: i32);
```

## In LLVM IR

Neither "Self" nor "Point" appears in the IR. The 8-byte struct of two `i32`s is returned in registers
as an anonymous `{ i32, i32 }`; the MIR aggregate `Point { .. }` becomes two `insertvalue`s. O0 and O2
are the same apart from `noundef`. O2:

```llvm
define dso_local { i32, i32 } @swapped(i32 noundef %x, i32 noundef %y) unnamed_addr #3 !guid !18 {
start:
  %0 = insertvalue { i32, i32 } poison, i32 %y, 0
  %1 = insertvalue { i32, i32 } %0, i32 %x, 1
  ret { i32, i32 } %1
}
```

Field 0 (`x`) gets `%y`, field 1 (`y`) gets `%x`. There is no `%self` parameter: an associated function
without a receiver is a plain function, and `main.O0.ll` calls it directly:
`%0 = call { i32, i32 } @swapped(i32 %_2, i32 %_3)`.

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
