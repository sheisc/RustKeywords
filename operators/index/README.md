# `[]` (index)

`a[i]` names element `i` of an array `[T; N]` or slice `[T]`. For these the operator is
built into the compiler, with a **bounds check**: if `i >= len` the program panics
("index out of bounds") instead of reading out of bounds as C would. For every other type
(`Vec`, `HashMap`, `str`, slices indexed by ranges, user types) `a[i]` means
`*Index::index(&a, i)`, or `*IndexMut::index_mut(&mut a, i)` when the place is written or
mutably borrowed; `index` returns a reference and the compiler adds the `*`, so `a[i]` is
a place, not a temporary. Indexing is postfix and binds like a function call: tighter
than `?` and all unary and binary operators, looser only than method calls and field
access (`*a[i]` is `*(a[i])`, `-a[i]` is `-(a[i])`, `a.b[i]` is `(a.b)[i]`).
Overloading traits: `std::ops::Index` / `IndexMut`.

## Syntax and semantics of the example

```rust
pub fn get(s: &[i32], i: usize) -> i32 {
    s[i]                                // built-in: bounds check + load
}

pub struct Grid {
    cells: [i32; 4],                    // fixed-size array, stored inline
}

impl Index<(usize, usize)> for Grid {
    type Output = i32;
    fn index(&self, (r, c): (usize, usize)) -> &i32 {
        &self.cells[r * 2 + c]
    }
}

pub fn grid_get(g: &Grid, r: usize, c: usize) -> i32 {
    g[(r, c)]                           // *<Grid as Index<(usize, usize)>>::index(&g, (r, c))
}
```

| Syntax | Meaning |
|---|---|
| `&[i32]` | slice reference: pointer + length (like `std::span<const int>`) |
| `usize` | pointer-sized unsigned integer; the only built-in index type (like `size_t`) |
| `s[i]` | bounds-checked element access; `s.get(i)` returns `Option` instead of panicking |
| `[i32; 4]` | array of 4 `i32`, like C's `int[4]` but a value type |
| `impl Index<(usize, usize)> for Grid` | overload `[]` for a tuple index, like C++ `operator[]` (which in C++23 can take several arguments) |
| `type Output = i32;` | element type returned (by reference) from `index` |
| `(r, c): (usize, usize)` | tuple pattern in a parameter: destructures the index |
| `&self.cells[..]` | borrow an element of the field (`&(self.cells[..])`) |
| `#[unsafe(no_mangle)]`, `#[inline(never)]`, `black_box`, `println!`, `fn main` | see [common boilerplate](../../README.md#common-boilerplate) |

## In HIR

HIR still shows `[]` as written, for both the built-in and the overloaded case; which
one applies is decided by type checking:

```
fn get(s: &'_ [i32], i: usize) -> i32 { s[i] }
...
        -> &'_ i32 { &self.cells[r * 2 + c] }
...
fn grid_get(g: &'_ Grid, r: usize, c: usize) -> i32 { g[(r, c)] }
```

## In MIR

Built-in indexing is an explicit bounds check - read the length from the slice's
pointer metadata, `Lt`, `assert` - followed by an index projection `(*_1)[_2]` in a place:

```
    bb0: {
        _3 = PtrMetadata(copy _1);
        _4 = Lt(copy _2, copy _3);
        assert(move _4, "index out of bounds: the length is {} but the index is {}", move _3, copy _2) -> [success: bb1, unwind continue];
    }

    bb1: {
        _0 = copy (*_1)[_2];
        return;
    }
```

For an array the length is the constant `4` (inside the `index` impl):

```
        _9 = Lt(copy _5, const 4_usize);
        assert(move _9, "index out of bounds: the length is {} but the index is {}", const 4_usize, copy _5) -> [success: bb3, unwind continue];
...
        _0 = &((*_1).0: [i32; 4])[_5];
```

The overloaded `g[(r, c)]` is a trait method call followed by a built-in deref:

```
    bb0: {
        _5 = (copy _2, copy _3);
        _4 = <Grid as Index<(usize, usize)>>::index(copy _1, move _5) -> [return: bb1, unwind continue];
    }

    bb1: {
        _0 = copy (*_4);
        return;
    }
```

## In LLVM IR

The slice arrives as two arguments (`%s.0` pointer, `%s.1` length). The bounds check is
`icmp ult` + `br` to a cold path calling `panic_bounds_check`; the access is a
`getelementptr` + `load` (O0):

```llvm
define dso_local i32 @get(ptr align 4 %s.0, i64 %s.1, i64 %i) unnamed_addr #2 !guid !25 {
start:
  %_4 = icmp ult i64 %i, %s.1
  br i1 %_4, label %bb1, label %panic

bb1:                                              ; preds = %start
  %0 = getelementptr inbounds nuw i32, ptr %s.0, i64 %i
  %_0 = load i32, ptr %0, align 4
  ret i32 %_0
```

At O0 `grid_get` really calls the `Index` impl (the extra `@alloc_..` argument is the
source location for its panic message):

```llvm
; call <main::Grid as core::ops::index::Index<(usize, usize)>>::index
  %_4 = call align 4 ptr @_RNvXCsdshAkOQDhab_4mainNtB2_4GridINtNtNtCsiNekjdl96nZ_4core3ops5index5IndexTjjEE5index(ptr align 4 %g, i64 %r, i64 %c, ptr align 8 @alloc_9214ede5b69892cad00034005a98370d)
  %_0 = load i32, ptr %_4, align 4
```

At O2 it is inlined: `r * 2 + c` (as `shl` + `add`; the overflow checks are gone in
release), one bounds check against the constant 4, and a load:

```llvm
start:
  %_5 = shl i64 %r, 1
  %_4 = add i64 %_5, %c
  %_6 = icmp ult i64 %_4, 4
  br i1 %_6, label %bb1, label %panic

bb1:                                              ; preds = %start
  %0 = getelementptr inbounds nuw [4 x i8], ptr %g, i64 %_4
  %_0 = load i32, ptr %0, align 4, !noundef !15
  ret i32 %_0
```

The bounds check survives even at O2 because `i` is unknown; when LLVM can prove the
index is in range (e.g. in `for x in &s` loops) it disappears.

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
