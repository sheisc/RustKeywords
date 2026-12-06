# `&` (shared borrow)

Unary `&expr` borrows a place and produces a *shared reference* `&T`: a non-null, aligned
pointer to a live value through which the value may be read but not written (except via
interior mutability such as `Cell`). Any number of shared borrows of the same place may
exist at once, but while one is live the place cannot be mutated or moved; the borrow
checker enforces this at compile time. `&` is a unary prefix operator with the same
precedence as `-`, `!`, `*` and `&mut`: tighter than `as` and all binary operators, looser
than method calls, field access, indexing, `?` and calls (`&a.b` is `&(a.b)`, `&v[0]` is
`&(v[0])`). `&&x` is two borrows. Borrowing cannot be overloaded (no trait); binary `&`
(bitwise and, `BitAnd`) is a different operator.

## Syntax and semantics of the example

```rust
pub fn sum_refs(a: &i32, b: &i32) -> i32 {
    *a + *b                             // read through both references
}

pub fn twice(x: i32) -> i32 {
    let r = &x;                         // borrow the local `x`
    sum_refs(r, r)                      // `&i32` is Copy: pass the same borrow twice
}

fn main() {
    let x = black_box(21);
    let y = black_box(1);
    let s = sum_refs(&x, &y);           // borrow at the call site, like C's `&x`
    let t = twice(black_box(4));
    println!("sum_refs = {s}, twice(4) = {t}");
}
```

| Syntax | Meaning |
|---|---|
| `&i32` | type of a shared reference to an `i32` (like `const int*` that is never null/dangling, or `const int&` with explicit deref) |
| `&x` | borrow `x`; unlike C++ references, borrowing is explicit at the call site |
| `*a` | read the value behind `a` (see [`*`](../deref/README.md)) |
| `let r = &x; sum_refs(r, r)` | shared references are `Copy`, so they can be duplicated and may alias |
| `#[unsafe(no_mangle)]`, `#[inline(never)]`, `black_box`, `println!`, `fn main` | see [common boilerplate](../../README.md#common-boilerplate) |

## In HIR

HIR shows the borrows as written; the elided lifetimes become explicit `'_`:

```
fn sum_refs(a: &'_ i32, b: &'_ i32) -> i32 { *a + *b }
...
    let r =
        &x; // borrowing a local forces it into memory (a stack slot) at O0
    sum_refs(r, r) // two live shared borrows of the same place: fine
```

## In MIR

`&place` is an rvalue of its own, a `Ref` (printed `&_1`); this is where the borrow
checker attaches a region to it. The reference is then `copy`'d like any integer:

```
fn twice(_1: i32) -> i32 {
    debug x => _1;
    let mut _0: i32;
    let _2: &i32;
    scope 1 {
        debug r => _2;
    }

    bb0: {
        _2 = &_1;
        _0 = sum_refs(copy _2, copy _2) -> [return: bb1, unwind continue];
    }
```

In `main`, each `&` at the call site is likewise a separate borrow statement:

```
    bb2: {
        _4 = &_1;
        _5 = &_2;
        _3 = sum_refs(copy _4, copy _5) -> [return: bb3, unwind continue];
```

Reading through the reference is a place projection `(*_1)`:

```
        _3 = copy (*_1);
        _4 = copy (*_2);
        _5 = AddWithOverflow(copy _3, copy _4);
```

## In LLVM IR

A borrow is just the address of the place. Because `x` is borrowed, it needs an address,
so even at O2 `twice` keeps it in a stack slot (`alloca`) and passes the same pointer twice:

```llvm
define dso_local noundef i32 @twice(i32 noundef %0) unnamed_addr #4 !guid !19 {
start:
  %x = alloca [4 x i8], align 4
  store i32 %0, ptr %x, align 4
  %_0 = call noundef i32 @sum_refs(ptr noalias nofree noundef nonnull readonly align 4 captures(address, read_provenance) dereferenceable(4) %x, ptr noalias nofree noundef nonnull readonly align 4 captures(address, read_provenance) dereferenceable(4) %x)
  ret i32 %_0
}
```

At O0 the reference parameters are only `ptr align 4`; at O2 rustc tells LLVM what a
`&i32` guarantees. Note `noalias` on *both* parameters even though they point to the same
`i32` here: combined with `readonly`, LLVM's `noalias` only promises that nobody
*writes* the memory through another pointer during the call - which is exactly the
shared-borrow rule (no mutation while borrowed).

```llvm
define dso_local noundef i32 @sum_refs(ptr noalias nofree noundef readonly align 4 captures(none) dereferenceable(4) %a, ptr noalias nofree noundef readonly align 4 captures(none) dereferenceable(4) %b) unnamed_addr #3 !guid !18 {
start:
  %_3 = load i32, ptr %a, align 4, !noundef !12
  %_4 = load i32, ptr %b, align 4, !noundef !12
  %_0 = add i32 %_4, %_3
  ret i32 %_0
}
```

`dereferenceable(4)` lets LLVM hoist or speculate the loads (a reference is always valid),
which a C `const int*` does not allow.

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
