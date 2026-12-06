# `dyn`

`dyn Trait` names a *trait object* type: "some value implementing `Trait`, concrete type unknown at
compile time". It is unsized, so it is always used behind a pointer (`&dyn T`, `Box<dyn T>`,
`Arc<dyn T>`), which is a **fat pointer**: (data pointer, vtable pointer). The vtable holds
drop-in-place, size, align, then the trait's methods. Method calls load the function pointer from the
vtable and call it indirectly (**dynamic dispatch**, like C++ virtual calls, except the vtable pointer
lives in the reference, not in the object). Since edition 2021 `dyn` is mandatory for trait object types.

## Syntax and semantics of the example

```rust
trait Shape {
    fn area(&self) -> u32;
}
struct Square(u32);
struct Rect(u32, u32);
impl Shape for Square {
    fn area(&self) -> u32 { self.0 * self.0 }
}
impl Shape for Rect {
    fn area(&self) -> u32 { self.0 * self.1 }
}

#[unsafe(no_mangle)]
#[inline(never)]
fn describe(s: &dyn Shape) -> u32 {   // one compiled function for every Shape
    s.area() + 1                      // virtual call through the vtable
}

fn main() {
    let shapes: [&dyn Shape; 2] = [&Square(black_box(3)), &Rect(black_box(4), 5)];
    for s in shapes {                 // iterate the array by value: s: &dyn Shape
        println!("describe = {}", describe(black_box(s)));
    }
}
```

| Syntax | Meaning |
|---|---|
| `trait Shape` + two `impl Shape for ...` | Two unrelated types implementing one interface (no common base class). |
| `{ self.0 * self.0 }` on one line | Same as a multi-line body; the block's tail expression is returned. |
| `&dyn Shape` | Fat reference: 16 bytes (data ptr + vtable ptr). |
| `[&dyn Shape; 2]` | Array type `[T; N]`. The annotation makes `&Square` / `&Rect` coerce ("unsize") to `&dyn Shape`. |
| `&Square(...)` | Borrow of a temporary; its lifetime is extended to the enclosing `let` statement's block. |
| `for s in shapes` | Consumes the array by value via `IntoIterator` (`array::IntoIter`); `&dyn Shape` is `Copy`. |
| `#[unsafe(no_mangle)]`, `#[inline(never)]`, `black_box`, `println!` | Shared boilerplate, see [../README.md#common-boilerplate](../README.md#common-boilerplate). |

## In HIR

HIR (High-level IR, `main.hir`) is the program after name resolution and desugaring. Type checking
runs on HIR, but its results are kept in side tables, so HIR still looks untyped. `dyn` stays as it is in the source:

```
#[attr = NoMangle]
#[attr = Inline(Never)]
fn describe(s: &'_ dyn Shape) -> u32 { s.area() + 1 }

fn main() {
    let shapes: [&dyn Shape; 2] =
        [&Square(black_box(3)), &Rect(black_box(4), 5)];
```

- `&dyn Shape` in the parameter gets an explicit `'_` lifetime, while the annotation in `main` is shown
  as written. A full trait object type also has an object lifetime bound (`dyn Shape + '_`), but it is
  not printed in HIR.
- `s.area()` is still a plain method call. Nothing here says "virtual call".
- The coercions `&Square -> &dyn Shape` and `&Rect -> &dyn Shape` in the array literal are not visible.
  The type checker records them as adjustments in side tables. In MIR (next section), they become
  explicit `PointerCoercion(Unsize, Implicit)` casts, and the call becomes `<dyn Shape as Shape>::area`.
- `for s in shapes` is desugared to `match into_iter(shapes) { mut iter => loop { match next(&mut iter) { ... } } }`.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.)

```
fn describe(_1: &dyn Shape) -> u32 {
    debug s => _1;
    let mut _0: u32;
    let mut _2: u32;
    let mut _3: (u32, bool);

    bb0: {
        _2 = <dyn Shape as Shape>::area(copy _1) -> [return: bb1, unwind continue];
    }
```

The call is `<dyn Shape as Shape>::area`: the "impl" of `Shape` for the type `dyn Shape`, which the
compiler provides as a vtable lookup. Compare `../trait`, where MIR calls `<T as Area>::area` and `T`
is later replaced by a concrete type. Building the trait objects in `main` is an explicit cast:

```
        _3 = &_4;
        _2 = copy _3 as &dyn Shape (PointerCoercion(Unsize, Implicit));
```

`PointerCoercion(Unsize, Implicit)` attaches the vtable for `Square` to the thin pointer. The `for` loop
shows `drop` and cleanup blocks: the `array::IntoIter` (`_11`) is dropped on normal exit and on unwind:

```
    bb8: {
        drop(_11) -> [return: bb13, unwind continue];
    }
```
```
    bb14 (cleanup): {
        drop(_11) -> [return: bb15, unwind terminate(cleanup)];
    }
```

so calls inside the loop use `unwind: bb14` instead of `unwind continue`.

## In LLVM IR

The fat pointer arrives as two arguments: `%s.0` (data) and `%s.1` (vtable). The call loads the slot
at byte offset 24 (after drop/size/align) and does an **indirect call**. O2:

```llvm
define dso_local noundef i32 @describe(ptr noundef nonnull %s.0, ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(32) %s.1) unnamed_addr #1 !guid !23 {
start:
  %0 = getelementptr inbounds nuw i8, ptr %s.1, i64 24
  %1 = load ptr, ptr %0, align 8, !invariant.load !14, !nonnull !14
  %_2 = tail call noundef i32 %1(ptr noundef nonnull %s.0)
  %_0 = add i32 %_2, 1
  ret i32 %_0
}
```

O0 is the same three instructions (`%_2 = call i32 %1(ptr %s.0)`) plus the overflow check on `+ 1`.
Even at O2 the call cannot be inlined: the target is only known at run time. The vtables are constant
globals (`main.O2.ll`):

```llvm
@vtable.1 = private unnamed_addr constant <{ [24 x i8], ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\04\00\00\00\00\00\00\00\04\00\00\00\00\00\00\00", ptr @_RNvXCsaRkuaDgDleZ_4mainNtB2_6SquareNtB2_5Shape4area }>, align 8, !guid !1
@vtable.2 = private unnamed_addr constant <{ [24 x i8], ptr }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00\04\00\00\00\00\00\00\00", ptr @_RNvXs_CsaRkuaDgDleZ_4mainNtB4_4RectNtB4_5Shape4area }>, align 8, !guid !2
```

Header: null drop pointer (neither type needs drop), size (4 / 8), align (4), then `area`. The MIR
`Unsize` coercion is just "store `@vtable.1` next to the data pointer". `dereferenceable(32)` = 24
header bytes + one method slot.

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
