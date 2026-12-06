# `.` (field access)

`expr.name` names a field of a struct or union, and `expr.0`, `expr.1`, ... (tuple index)
a field of a tuple or tuple struct. It is a *place* expression: it can be read, assigned
(`p.x = 1`) or borrowed (`&p.x`), and it compiles to a fixed offset from the start of the
value - there is no runtime lookup. If `expr` is a reference, `Box` or any `Deref` type
without that field, `.` **auto-derefs** as many times as needed: `p.y` on a `&Point` is
`(*p).y`, so Rust needs no `->` operator. Field access binds tighter than everything
except method calls (`a.b.c` is `(a.b).c`, `*p.x` is `*(p.x)`, `&s.f` is `&(s.f)`,
`a.b[i]` is `(a.b)[i]`, and `s.f(x)` is a method call - write `(s.f)(x)` to call a
closure field). It cannot be overloaded, though `Deref` affects which field is found.
Fields must also be visible (`pub`) from the accessing module.

## Syntax and semantics of the example

```rust
pub struct Point {
    pub x: i32,
    pub y: i32,
}

pub fn get_y(p: &Point) -> i32 {
    p.y                                 // auto-deref: (*p).y
}

pub fn second(t: &&(i64, i64)) -> i64 {
    t.1                                 // tuple index + two auto-derefs: (**t).1
}

fn main() {
    let p = Point { x: black_box(1), y: black_box(2) };
    let t = (black_box(3_i64), black_box(4_i64));
    ...
    println!("p.x = {}, get_y = {y}, second = {s}", p.x);
}
```

| Syntax | Meaning |
|---|---|
| `pub struct Point { pub x: i32, pub y: i32 }` | struct with named, public fields (C `struct`) |
| `Point { x: .., y: .. }` | struct literal; every field must be given |
| `p.y` with `p: &Point` | auto-deref: like C's `p->y`; the same `.` works on values and references |
| `(i64, i64)` / `t.1` | tuple type and tuple index (like `std::get<1>(t)`); the index must be a literal |
| `&&(i64, i64)` | reference to a reference; `.` derefs through both |
| `3_i64` | integer literal with a type suffix |
| `println!(.., p.x)` | positional `{}` argument; `{p.x}` inline is not allowed (only plain identifiers) |
| `#[unsafe(no_mangle)]`, `#[inline(never)]`, `black_box`, `println!`, `fn main` | see [common boilerplate](../../README.md#common-boilerplate) |

## In HIR

The auto-deref is not visible yet: HIR keeps `p.y` and `t.1`; the derefs are inserted
during type checking (as "adjustments") and appear in MIR:

```
fn get_y(p: &'_ Point) -> i32 { p.y }
...
fn second(t: &'_ &'_ (i64, i64)) -> i64 { t.1 }
```

## In MIR

A field access is a *projection* on a place: `(*_1).1` is "deref `_1`, then field 1". Named
fields are referred to by index too (`y` is field 1 of `Point`), and the inserted
auto-deref is the explicit `*`:

```
fn get_y(_1: &Point) -> i32 {
    debug p => _1;
    let mut _0: i32;

    bb0: {
        _0 = copy ((*_1).1: i32);
        return;
    }
}
```

With two references, the first deref loads the inner reference into a temporary, then
the second deref + field projection reads the `i64`:

```
    bb0: {
        _2 = no_retag copy (*_1);
        _0 = copy ((*_2).1: i64);
        return;
    }
```

## In LLVM IR

The field becomes a constant byte offset (`getelementptr inbounds i8, ptr %p, i64 4`:
`y` follows the 4-byte `x`) and a `load`. Nothing else, even at O0:

```llvm
define dso_local i32 @get_y(ptr align 4 %p) unnamed_addr #2 !guid !21 {
start:
  %0 = getelementptr inbounds i8, ptr %p, i64 4
  %_0 = load i32, ptr %0, align 4
  ret i32 %_0
}
```

Each auto-deref is one pointer `load`; the tuple index `.1` is offset 8. At O2 the
loaded inner reference is annotated `!nonnull` and `!align` (references are never null and
always aligned), and `dereferenceable(8)` on `%t` covers the 8-byte outer reference:

```llvm
define dso_local noundef i64 @second(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(8) %t) unnamed_addr #4 !guid !19 {
start:
  %_2 = load ptr, ptr %t, align 8, !nonnull !12, !align !20, !noundef !12
  %0 = getelementptr inbounds nuw i8, ptr %_2, i64 8
  %_0 = load i64, ptr %0, align 8, !noundef !12
  ret i64 %_0
}
```

Note that Rust does not guarantee declaration order for struct fields (the default
`repr(Rust)` may reorder them to reduce padding); here `x` happens to be at 0 and `y` at 4.
Use `#[repr(C)]` when the layout must match C.

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
