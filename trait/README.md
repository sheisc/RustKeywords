# `trait`

`trait` declares a set of items (methods, associated types, constants) that types can implement with
`impl Trait for Type`. It is similar to a C++20 concept plus an abstract interface. Traits are used as
bounds on generics (`T: Area`), giving **static dispatch**: each generic function is monomorphized per
concrete type (like a C++ template) and calls are direct. They can also be used as `dyn Trait` objects
for dynamic dispatch (see `../dyn`). Methods may have default bodies.

## Syntax and semantics of the example

```rust
trait Area {
    fn area(&self) -> u32;            // required method: signature only, ends with `;`
}

struct Square(u32);                   // tuple struct, field `.0`

impl Area for Square {                // trait impl
    fn area(&self) -> u32 {
        self.0 * self.0
    }
}

fn twice<T: Area>(x: &T) -> u32 {     // generic over T, bounded by Area
    x.area() * 2                      // allowed only because of the bound
}

#[unsafe(no_mangle)]
#[inline(never)]
fn square_twice(s: &Square) -> u32 {
    twice(s)                          // T inferred = Square
}

fn main() {
    let s = Square(black_box(3));
    println!("twice area = {}", square_twice(&s));
}
```

| Syntax | Meaning |
|---|---|
| `trait Area { fn area(&self) -> u32; }` | Declares the interface. `&self` = `self: &Self`, a shared borrow of the implementing type. |
| `struct Square(u32);` / `self.0` | Tuple struct and its positional field access. |
| `impl Area for Square` | Provides the method for `Square`; must match the trait's signature. |
| `fn twice<T: Area>(x: &T)` | `<T: Area>` is a generic parameter with a bound. Unlike C++ templates, the body is type-checked once against the bound, not per instantiation. |
| `twice(s)` | Generic argument inferred; equivalent to `twice::<Square>(s)` (`::<>` is the "turbofish"). |
| `#[unsafe(no_mangle)]`, `#[inline(never)]`, `black_box`, `println!` | Shared boilerplate, see [../README.md#common-boilerplate](../README.md#common-boilerplate). |

`twice` is generic, so it cannot be `no_mangle`; `square_twice` is the non-generic wrapper we can find.

## In HIR

HIR (High-level IR, `main.hir`) is the program after name resolution and desugaring. Type checking
runs on HIR, but its results are kept in side tables, so HIR still looks untyped. The `trait`, its `impl`, and the
generic function are kept as items:

```
trait Area {
    fn area(&self)
    -> u32;
}
...
impl Area for Square {
    fn area(&self) -> u32 { self.0 * self.0 }
}

// Generic over any `T: Area`; monomorphized per T, so `x.area()` is a direct call.
fn twice<T>(x: &'_ T) -> u32 where T: Area { x.area() * 2 }
```

- The inline bound `<T: Area>` has been normalized into a `where T: Area` clause, and the elided
  lifetime is written as `&'_ T`.
- `x.area()` is still a method call. HIR does not say which `area` it is: the type checker resolves it
  through the bound to `<T as Area>::area`. In MIR (next section), that fully qualified call appears
  in the text.
- The call `twice(s)` in `square_twice` has no `::<Square>` yet. The type argument is inferred and kept
  in side tables.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) MIR is still **generic**: `twice`
appears once, calling the trait method through its fully qualified path:

```
fn twice(_1: &T) -> u32 {
    debug x => _1;
    let mut _0: u32;
    let mut _2: u32;
    let mut _3: (u32, bool);

    bb0: {
        _2 = <T as Area>::area(copy _1) -> [return: bb1, unwind continue];
    }
```

`x.area()` became `<T as Area>::area(x)`: "the `area` of `T`'s `Area` impl". The caller names the
instantiation explicitly:

```
fn square_twice(_1: &Square) -> u32 {
    debug s => _1;
    let mut _0: u32;

    bb0: {
        _0 = twice::<Square>(copy _1) -> [return: bb1, unwind continue];
    }
```

The impl's method is listed as `fn <impl at src/main.rs:11:1: 11:21>::area(_1: &Square) -> u32`.
Monomorphization (replacing `T` by `Square`) happens after MIR, when generating LLVM IR.

## In LLVM IR

The trait declaration emits no code. What appears is the monomorphized copy of `twice` and the impl's
`area`, under mangled names, linked by **direct** calls - no vtable. O0:

```llvm
define dso_local i32 @square_twice(ptr align 4 %s) unnamed_addr #2 !guid !24 {
start:
; call main::twice::<main::Square>
  %_0 = call i32 @_RINvCslhBMNw9UqEO_4main5twiceNtB2_6SquareEB2_(ptr align 4 %s)
  ret i32 %_0
}
```
```llvm
define internal i32 @_RINvCslhBMNw9UqEO_4main5twiceNtB2_6SquareEB2_(ptr align 4 %x) unnamed_addr #0 !guid !10 {
start:
; call <main::Square as main::Area>::area
  %_2 = call i32 @_RNvXCslhBMNw9UqEO_4mainNtB2_6SquareNtB2_4Area4area(ptr align 4 %x)
  %0 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %_2, i32 2)
```

The MIR `<T as Area>::area` resolved to the concrete `<Square as Area>::area` symbol. Because the call
target is known, O2 inlines everything; the generic and the trait method vanish (`s.0 * 2 * s.0`):

```llvm
define dso_local noundef range(i32 0, -1) i32 @square_twice(ptr noalias nofree noundef readonly align 4 captures(none) dereferenceable(4) %s) unnamed_addr #3 !guid !18 {
start:
  %_3 = load i32, ptr %s, align 4, !noundef !12
  %_2 = shl i32 %_3, 1
  %_0 = mul i32 %_2, %_3
  ret i32 %_0
}
```

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
