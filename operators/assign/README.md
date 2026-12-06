# `=` (assignment)

`place = value` evaluates `value`, then stores it into the place expression on the left
(a local, `*r`, `a.f`, `v[i]`, ...). If the place already holds an initialized value whose
type needs dropping, that old value is dropped *before* the new one is moved in. The
assignment expression has type `()` (so `a = b = c` doesn't type-check, unlike C). In the
Reference's precedence table `=` and the compound assignments share the lowest binary
precedence (only `return`/`break`/closures are lower) and are right-associative. `=` is
**not** overloadable: there is no `Assign` trait; a move or `Copy` is always a bitwise copy.
(`=` in `let x = e;` is part of the `let` syntax, an initialization, not this operator.)

## Syntax and semantics of the example

```rust
pub fn set_int(x: &mut i32, v: i32) {
    *x = v;                 // store through the reference; nothing to drop
}

pub fn set_string(s: &mut String, v: String) {
    *s = v;                 // drop the old String (free its buffer), then move `v` in
}

fn main() {
    let mut x = 1;
    set_int(&mut x, black_box(42));
    let mut s = String::from("old");
    set_string(&mut s, black_box(String::from("new")));
    println!("x = {x}, s = {s}");
}
```

| Syntax | Meaning |
|---|---|
| `*x = v` | assign to the place `*x`; deref is explicit (C++ `int&` would write `x = v`) |
| `&mut i32` / `&mut String` | exclusive, writable reference - needed to assign through it |
| `v: String` | `v` is passed by value (moved); after `*s = v` it is no longer usable |
| `String::from("old")` | heap-allocated, owned string (like `std::string`) |
| `let mut x = 1;` | initialization (not the `=` operator); `mut` allows the later assignment |
| `#[unsafe(no_mangle)]`, `#[inline(never)]`, `black_box`, `println!` | see [common boilerplate](../../README.md#common-boilerplate) |

C++ comparison: `s = v` on `std::string` calls a user-definable `operator=` (copy or move
assignment). In Rust, assignment is always "drop old + bitwise move new"; the only
customization point is the `Drop` impl of the old value's type.

## In HIR

HIR (High-level IR) is the program after name resolution and desugaring. Assignment
needs no desugaring; it stays as written (only the elided lifetimes become `'_`):

```
fn set_int(x: &'_ mut i32, v: i32) { *x = v; }
```

```
fn set_string(s: &'_ mut String, v: String) { *s = v; }
```

The two look identical here; the drop of the old value only appears once types are
known, in MIR.

## In MIR

For `i32` the assignment is a single statement:

```
    bb0: {
        (*_1) = copy _2;
        return;
    }
```

For `String`, MIR first runs `drop((*_1))` (a terminator, because the drop may call code
that panics/unwinds), and only then writes the new value:

```
    bb0: {
        drop((*_1)) -> [return: bb1, unwind: bb2];
    }

    bb1: {
        (*_1) = copy _2;
        return;
    }

    bb2 (cleanup): {
        (*_1) = copy _2;
        resume;
    }
```

Note the `bb2 (cleanup)` block: even if dropping the old string unwinds, the new value is
still stored, so `*s` is never left holding a dropped value. The write is `copy _2`: at
this point a move of `String` is just a bitwise copy of its 24 bytes (pointer, capacity,
length); the borrow checker has already made sure `v` isn't used again.

## In LLVM IR

**O0**: `set_int` is a plain `store`. `set_string` `invoke`s the `String` drop glue (with
a landing pad for unwinding) and then `memcpy`s the 24-byte `String` in:

```llvm
define dso_local void @set_int(ptr align 4 %x, i32 %v) unnamed_addr #2 !guid !49 {
start:
  store i32 %v, ptr %x, align 4
  ret void
}
```

```llvm
; invoke core::ptr::drop_glue::<alloc::string::String>
  invoke void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtCs5SeityxpVkl_5alloc6string6StringECs6I4Ln7cDag5_4main(ptr align 8 %s)
          to label %bb1 unwind label %cleanup
```

```llvm
bb1:                                              ; preds = %start
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %s, ptr align 8 %v, i64 24, i1 false)
  ret void
}
```

**O2**: the drop glue is inlined down to "if capacity != 0, free the buffer" - a load of
the capacity, `icmp eq ... 0`, and a call to `__rust_dealloc` - followed by the same
24-byte `memcpy`:

```llvm
  %self1.i.i.i.i1.i.i = load i64, ptr %s, align 8, !range !39, !alias.scope !88, !noalias !91, !noundef !14
  %0 = icmp eq i64 %self1.i.i.i.i1.i.i, 0
```

```llvm
; call __rustc::__rust_dealloc
  tail call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %self3.i.i.i.i3.i.i, i64 noundef %self1.i.i.i.i1.i.i, i64 noundef range(i64 1, -9223372036854775807) 1) #12, !noalias !93
```

```llvm
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %s, ptr noundef nonnull align 8 dereferenceable(24) %v, i64 24, i1 false)
  ret void
```

The O2 `set_int` is still one `store`, now with `writeonly` and `initializes((0, 4))` on
`%x`: LLVM proved the function only writes those 4 bytes.

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
