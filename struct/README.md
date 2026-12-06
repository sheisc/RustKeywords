# `struct`

`struct` defines a product type: a fixed set of fields stored together. Three forms exist: named
fields (`struct Rect { w: u32, h: u32 }`), tuple structs (`struct P(i32, i32)`, fields `.0`, `.1`) and
unit structs (`struct U;`). With the default `repr(Rust)` the compiler may reorder fields to minimize
padding; `#[repr(C)]` gives C layout. A struct has no constructors, inheritance or implicit copy: it is
moved on assignment unless it implements `Copy`. Methods are added separately with `impl`.

## Syntax and semantics of the example

```rust
use std::hint::black_box;

struct Rect {          // type definition (an item); no `;` after `}`
    w: u32,            // field `w` of type u32 (= uint32_t); trailing comma allowed
    h: u32,
}

#[unsafe(no_mangle)]
#[inline(never)]
fn area(r: &Rect) -> u32 {   // `&Rect`: shared (read-only) borrow, a non-null pointer
    r.w * r.h                // `.` auto-dereferences: no `->` as in C
}

fn main() {
    let r = Rect { w: black_box(6), h: black_box(7) };  // struct literal: every field must be given
    println!("area = {}", area(&r));                     // `&r` borrows r; `{}` = next argument
}
```

| Syntax | Meaning |
|---|---|
| `struct Rect { w: u32, h: u32 }` | Defines the type. Fields are private to the module unless marked `pub`. |
| `Rect { w: ..., h: ... }` | Struct expression. There is no default/uninitialized state: all fields are required (C++ aggregate init, but mandatory). |
| `&Rect` / `&r` | Type of a shared reference / expression creating one. The borrow checker guarantees `r` outlives the reference and is not mutated meanwhile. Like `const Rect&`, but never null or dangling. |
| `r.w` on `&Rect` | Field access auto-dereferences (C would need `r->w`). |
| `r.w * r.h` | Tail expression; `u32` multiply, overflow-checked in debug builds. |
| `{}` in `println!` | Positional placeholder, filled with `area(&r)` using its `Display` impl. |
| `#[unsafe(no_mangle)]`, `#[inline(never)]`, `black_box`, `println!` | Shared boilerplate, see [../README.md#common-boilerplate](../README.md#common-boilerplate). |

## In HIR

HIR (High-level IR, `main.hir`) is the program after name resolution and desugaring. Type checking
runs on HIR, but its results are kept in side tables, so HIR still looks untyped. A `struct` definition looks the
same as in the source, because HIR keeps items; the field layout is computed later:

```
struct Rect {
    w: u32,
    // field 0
    h: u32, // field 1
}
...
#[attr = NoMangle]
#[attr = Inline(Never)]
fn area(r: &'_ Rect) -> u32 { r.w * r.h }

fn main() {
    let r = Rect { w: black_box(6), h: black_box(7) };
```

- `struct Rect` is unchanged. (The `// field 0` comment moved to its own line; the pretty-printer
  re-attaches comments approximately, so it is not a real change.)
- The elided lifetime in `&Rect` is now explicit: `&'_ Rect`.
- The struct literal `Rect { w: ..., h: ... }` and the field accesses `r.w`, `r.h` stay by name.
  MIR (next section) uses field names too, but LLVM IR uses only offsets.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.)

```
fn area(_1: &Rect) -> u32 {
    debug r => _1;
    let mut _0: u32;
    let mut _2: u32;
    let mut _3: u32;
    let mut _4: (u32, bool);

    bb0: {
        _2 = copy ((*_1).0: u32);
        _3 = copy ((*_1).1: u32);
        _4 = MulWithOverflow(copy _2, copy _3);
        assert(!move (_4.1: bool), "attempt to compute `{} * {}`, which would overflow", move _2, move _3) -> [success: bb1, unwind continue];
    }
```

`r.w` is the **place** `(*_1).0`: dereference the pointer argument `_1`, then field number 0. Field
names are gone; fields are indexed by declaration order (layout is decided later). In `main` the struct
is built in one step and then borrowed:

```
    bb2: {
        _1 = Rect { w: move _2, h: move _3 };
        _9 = &_1;
        _8 = area(copy _9) -> [return: bb3, unwind continue];
    }
```

`&_1` is the borrow `&r`; the reference itself is `Copy`, hence `copy _9` when passing it.

## In LLVM IR

There is no named `%Rect` type in the IR: the struct is just 8 bytes of memory. The MIR place
`(*_1).1` becomes a `getelementptr` by a constant byte offset (`w` at 0, `h` at 4) followed by a
`load`. O0 (with the overflow-checked multiply, the MIR `assert`):

```llvm
define dso_local i32 @area(ptr align 4 %r) unnamed_addr #2 !guid !21 {
start:
  %_2 = load i32, ptr %r, align 4
  %0 = getelementptr inbounds i8, ptr %r, i64 4
  %_3 = load i32, ptr %0, align 4
  %1 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %_2, i32 %_3)
  %_4.0 = extractvalue { i32, i1 } %1, 0
  %_4.1 = extractvalue { i32, i1 } %1, 1
  br i1 %_4.1, label %panic, label %bb1
```

O2:

```llvm
define dso_local noundef i32 @area(ptr noalias nofree noundef readonly align 4 captures(none) dereferenceable(8) %r) unnamed_addr #3 !guid !18 {
start:
  %_2 = load i32, ptr %r, align 4, !noundef !12
  %0 = getelementptr inbounds nuw i8, ptr %r, i64 4
  %_3 = load i32, ptr %0, align 4, !noundef !12
  %_0 = mul i32 %_3, %_2
  ret i32 %_0
}
```

`dereferenceable(8)` is `size_of::<Rect>()`, `align 4` its alignment; `noalias readonly` come from
`&Rect` being a shared, immutable borrow (stronger than C's `const Rect *`).

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
