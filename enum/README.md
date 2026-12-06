# `enum`

`enum` defines a sum type (a tagged union): a value is exactly one of the listed variants, and each
variant may carry its own data (unit `A`, tuple `B(u32)` or struct-like `C { x: u32 }`). In memory it
is a discriminant (tag) plus room for the largest payload, unless a "niche" lets the compiler hide the
tag (e.g. `Option<&T>` uses the null pointer). Unlike a C `union`, you cannot read the wrong variant:
the payload is only reachable through a `match`/`if let` that checks the tag, and `match` must be
exhaustive.

## Syntax and semantics of the example

```rust
enum Shape {
    Empty,              // unit variant, no data
    Square(u32),        // tuple variant with one u32
    Rect(u32, u32),     // tuple variant with two u32
}

#[unsafe(no_mangle)]
#[inline(never)]
fn area(s: &Shape) -> u32 {
    match s {                           // match is an expression; its value is returned
        Shape::Empty => 0,              // pattern => expression, arms separated by `,`
        Shape::Square(a) => a * a,      // binds a: &u32 (s is a reference)
        Shape::Rect(w, h) => w * h,     // binds w, h: &u32
    }
}

fn main() {
    let shapes = [Shape::Empty, Shape::Square(black_box(3)), Shape::Rect(black_box(4), 5)];
    for s in &shapes {                  // iterate by reference: s: &Shape
        println!("area = {}", area(black_box(s)));
    }
}
```

| Syntax | Meaning |
|---|---|
| `Shape::Square(3)` | Variants live in the enum's namespace; a tuple variant is also a constructor function `fn(u32) -> Shape`. |
| `match s { pat => expr, ... }` | Tests patterns top to bottom; must cover all variants or the code does not compile. |
| `Shape::Square(a)` on `&Shape` | "Match ergonomics": matching a reference against a non-reference pattern binds fields by reference, so `a: &u32`. |
| `a * a` with `&u32` | `Mul` is implemented for `&u32` too, so references multiply directly (yields `u32`). |
| `[x, y, z]` | Fixed-size array `[Shape; 3]` on the stack (like `Shape a[3]`). |
| `for s in &shapes` | Calls `IntoIterator::into_iter(&shapes)` and loops on `next()` until `None`. |
| `#[unsafe(no_mangle)]`, `#[inline(never)]`, `black_box`, `println!` | Shared boilerplate, see [../README.md#common-boilerplate](../README.md#common-boilerplate). |

## In HIR

HIR (High-level IR, `main.hir`) is the program after name resolution and desugaring. Type checking
runs on HIR, but its results are kept in side tables, so HIR still looks untyped. The `enum` and the `match` on it look
the same as in the source. HIR keeps items, and tag/discriminant handling only shows up in MIR:

```
enum Shape { Empty, Square(u32), Rect(u32, u32), }
...
fn area(s: &'_ Shape)
    ->
        u32 {
    match s {
        Shape::Empty => 0,
        Shape::Square(a) => a * a,
        Shape::Rect(w, h) => w * h,
    }
}
```

- The elided lifetime is now explicit: `&'_ Shape`. The `match` arms on `s` (a reference) work through
  default binding modes, so `a`, `w`, `h` bind as `&u32`. This is recorded only in the type-check side
  tables, not in the HIR text.
- The `for s in &shapes` loop in `main` has been desugared. Note that `Option`'s variants are printed in
  struct form:

```
            match into_iter(&shapes) {
                mut iter =>
                    loop {
                        match next(&mut iter) {
                            None {} => break,
                            Some {  0: s } => {
```

In MIR (next section), the `match` turns into a `discriminant` read and a `switchInt`.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) The `match`:

```
    bb0: {
        _2 = discriminant((*_1));
        switchInt(move _2) -> [0: bb4, 1: bb3, 2: bb2, otherwise: bb1];
    }

    bb1: {
        unreachable;
    }

    bb2: {
        _4 = &(((*_1) as Rect).0: u32);
        _5 = &(((*_1) as Rect).1: u32);
        _0 = <&u32 as Mul>::mul(copy _4, copy _5) -> [return: bb5, unwind continue];
    }

    bb3: {
        _3 = &(((*_1) as Square).0: u32);
        _0 = <&u32 as Mul>::mul(copy _3, copy _3) -> [return: bb5, unwind continue];
    }

    bb4: {
        _0 = const 0_u32;
        goto -> bb5;
    }
```

- `discriminant(...)` reads the tag (`Empty`=0, `Square`=1, `Rect`=2); `switchInt` jumps to the arm.
  `otherwise` is `unreachable`: no other tag value can exist.
- `((*_1) as Rect).0` is a **downcast** place: view the enum as variant `Rect`, then take field 0.
  The `&` shows `w`, `h`, `a` are references (match ergonomics).
- Multiplying `&u32`s is a real trait call `<&u32 as Mul>::mul` here (no built-in `*` on references).
- The `Empty` arm writes the constant into `_0` and `goto`s the join block.

The `for` loop in `main` is also a `match` on `Option<&Shape>`: `_12 = discriminant(_10);
switchInt(move _12) -> [0: bb8, 1: bb7, otherwise: bb6];` (0 = `None` returns, 1 = `Some` runs the body).

## In LLVM IR

The layout appears in the O0 IR as `%Shape = type { i32, [2 x i32] }`: an `i32` tag and space for two
`u32`s (12 bytes). MIR `discriminant` + `switchInt` become a `load` + `switch`; the downcast places
become `getelementptr` at offset 4/8. O0:

```llvm
  %0 = load i32, ptr %s, align 4
  %_2 = zext i32 %0 to i64
  switch i64 %_2, label %bb1 [
    i64 0, label %bb4
    i64 1, label %bb3
    i64 2, label %bb2
  ]

bb1:                                              ; preds = %start
  unreachable
```
```llvm
bb2:                                              ; preds = %start
  %w = getelementptr inbounds i8, ptr %s, i64 4
  %h = getelementptr inbounds i8, ptr %s, i64 8
```

O2 inlines the `Mul` calls, adds `!range` on the tag load (only 0..=2 is valid) and merges arms with a
`phi`. The `Empty` arm reuses the tag value `%0` itself (which is 0 on that path) as the result:

```llvm
  %0 = load i32, ptr %s, align 4, !range !20, !noundef !12
  switch i32 %0, label %default.unreachable1 [
    i32 0, label %bb5
    i32 1, label %bb3
    i32 2, label %bb2
  ]
```
```llvm
bb5:                                              ; preds = %start, %bb2, %bb3
  %_0.sroa.0.0 = phi i32 [ %_8.0, %bb2 ], [ %_10.0, %bb3 ], [ %0, %start ]
  ret i32 %_0.sroa.0.0
```

The parameter is `dereferenceable(12)`: `size_of::<Shape>()`.

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
