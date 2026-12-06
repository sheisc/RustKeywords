# `&mut` (mutable borrow)

Unary `&mut expr` borrows a mutable place and produces a *mutable reference* `&mut T`: a
non-null, aligned pointer through which the value may be read **and written**. It is
*exclusive*: while a `&mut` borrow is live, the place may not be used through any other
path (no other `&` or `&mut`, not even the original variable). The borrowed place must be
declared mutable (`let mut x`). The borrow checker enforces exclusivity at compile time,
and rustc passes it on to LLVM as `noalias`. `&mut` is a unary prefix operator with the
same precedence as `-`, `!`, `*` and `&` (tighter than `as` and binary operators, looser
than method calls, field access, indexing, `?` and calls: `&mut v[0]` is `&mut (v[0])`).
It cannot be overloaded (no trait).

## Syntax and semantics of the example

```rust
pub fn add_twice(a: &mut i32, b: &mut i32) -> i32 {
    *a += 1;                            // write through `a`
    *b = 10;                            // cannot affect `*a`: borrows are exclusive
    *a + *a
}

fn main() {
    let mut x = black_box(1);           // must be `mut` to be borrowed mutably
    let mut y = black_box(2);
    let r = add_twice(&mut x, &mut y);  // two disjoint exclusive borrows
    // add_twice(&mut x, &mut x) would be rejected by the borrow checker (E0499).
    println!("r = {r}, x = {x}, y = {y}");
}
```

| Syntax | Meaning |
|---|---|
| `&mut i32` | type of an exclusive, writable reference (like C's `int *restrict` that is also never null/dangling) |
| `*a += 1`, `*b = 10` | compound assignment / assignment through the reference; deref is explicit, unlike C++ `int&` |
| `let mut x` | the binding may be mutated, which includes lending it out as `&mut` |
| `&mut x` | borrow `x` exclusively for the call; `x` is usable again afterwards |
| `#[unsafe(no_mangle)]`, `#[inline(never)]`, `black_box`, `println!`, `fn main` | see [common boilerplate](../../README.md#common-boilerplate) |

Unlike `&T`, `&mut T` is not `Copy`: passing it moves it (or implicitly *reborrows* it as
`&mut *a`), so two usable copies of the same exclusive reference never exist.

## In HIR

Unchanged from the source except for the explicit elided lifetimes:

```
fn add_twice(a: &'_ mut i32, b: &'_ mut i32)
    ->
        i32 {
    *a += 1;
    *b = 10; // cannot change *a: the borrows are exclusive
    *a + *a
}
```

## In MIR

`&mut place` is a `Ref` rvalue of kind mutable, printed `&mut _1`:

```
    bb2: {
        _4 = &mut _1;
        _5 = &mut _2;
        _3 = add_twice(copy _4, copy _5) -> [return: bb3, unwind continue];
    }
```

Writes through the reference are assignments to the place `(*_1)` / `(*_2)`. MIR itself
still reads `*a` twice after the write to `*b`; exploiting exclusivity is left to LLVM:

```
    bb1: {
        (*_1) = move (_3.0: i32);
        (*_2) = const 10_i32;
        _4 = copy (*_1);
        _5 = copy (*_1);
        _6 = AddWithOverflow(copy _4, copy _5);
```

## In LLVM IR

At O0 the code is literal: store to `%a`, store to `%b`, then load `%a` again twice,
because without aliasing information the store to `%b` might have changed `*a`:

```llvm
bb1:                                              ; preds = %start
  store i32 %_3.0, ptr %a, align 4
  store i32 10, ptr %b, align 4
  %_4 = load i32, ptr %a, align 4
  %_5 = load i32, ptr %a, align 4
```

At O2 both parameters are `noalias` (and `%b` is even `writeonly`). So LLVM knows the store
to `%b` cannot change `*a`, does not reload it, and computes `*a + *a` from the value it
just stored, as a shift:

```llvm
define dso_local noundef range(i32 0, -1) i32 @add_twice(ptr noalias nofree noundef align 4 captures(none) dereferenceable(4) %a, ptr noalias nofree noundef writeonly align 4 captures(none) dereferenceable(4) initializes((0, 4)) %b) unnamed_addr #3 !guid !18 {
start:
  %0 = load i32, ptr %a, align 4, !noundef !12
  %1 = add i32 %0, 1
  store i32 %1, ptr %a, align 4
  store i32 10, ptr %b, align 4
  %_0 = shl i32 %1, 1
  ret i32 %_0
}
```

The equivalent C function with plain `int *a, int *b` must reload `*a` after `*b = 10`;
only `restrict` (which the C compiler cannot check) gives the same code. Compare
[`&`](../borrow/README.md): shared references get `noalias` + `readonly`, mutable ones
`noalias` without `readonly`.

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
