# `ref`

`ref` is a binding-mode annotation inside a pattern: `ref x` binds `x` as a shared
reference (`&T`) to the matched place instead of moving or copying the value into `x`;
`ref mut x` binds a mutable reference (`&mut T`). It is the pattern-side counterpart of
`&` in expressions. Since Rust 2018's "default binding modes" (match ergonomics), matching
a reference with a non-reference pattern (`let (name, _) = pair;` where `pair: &(..)`)
binds by reference automatically, so `ref` is now mostly needed when matching a place by
value. In edition 2024, writing `ref` explicitly *inside* a pattern that is already in
by-reference default mode is an error.

## Syntax and semantics of the example

```rust
pub fn name_len(pair: &(String, u32)) -> usize {
    let (ref name, _) = *pair;         // name: &String, points into *pair
    name.len()                         // method call; auto-deref of &String
}

pub fn add_one(opt: &mut Option<u32>) {
    if let Some(ref mut v) = *opt {    // v: &mut u32 into the Option's payload
        *v += 1;
    }
}

fn main() {
    let pair = (String::from(black_box("ferris")), 7);
    let n = name_len(&pair);
    let mut o = black_box(Some(41));
    add_one(&mut o);
    println!("{} has len {n}; o = {o:?}", pair.0);
}
```

| Syntax | Meaning |
|---|---|
| `&(String, u32)` | shared (read-only) reference to a tuple; like `const std::pair<std::string,uint32_t>&` |
| `String` / `String::from(..)` | owned, heap-allocated UTF-8 string (like `std::string`); `::` calls an associated function |
| `usize` | pointer-sized unsigned integer (`size_t`) |
| `*pair` | the tuple *place* behind the reference (not a copy - a `String` cannot be moved out of a borrow) |
| `(ref name, _)` | tuple pattern; `ref` borrows field 0, `_` ignores field 1 |
| `Option<u32>`, `Some(41)` | generic enum: `None` or `Some(value)` (like `std::optional<uint32_t>`) |
| `if let PAT = EXPR { .. }` | run the block only if the (refutable) pattern matches |
| `*v += 1` | write through the `&mut u32` |
| `pair.0` | tuple field access by index |
| `{o:?}` | `Debug` formatting (prints `Some(42)`); `{}` is `Display` |
| `#[unsafe(no_mangle)]`, `#[inline(never)]`, `black_box`, `println!` | see [common boilerplate](../README.md#common-boilerplate) |

`pair` owns its `String`; it is dropped (freed) automatically at the end of `main` (RAII).

## In HIR

HIR (High-level IR) is the source after name resolution and desugaring (macros expanded,
`for`/`while`/`if let` lowered); type checking runs on it, but the inferred types live in
side tables, so the HIR printout still looks untyped. `ref` is still part of the patterns:

```
fn name_len(pair: &'_ (String, u32))
    ->
        usize {
...
    let (ref name, _) = *pair;
    name.len()
}
...
fn add_one(opt:
        &'_ mut Option<u32>) {
...
    if let Some(ref mut v) = *opt { *v += 1; }
}
```

HIR keeps `ref` / `ref mut` as binding modes on the pattern; the borrow they produce is
not yet an explicit `&` expression (in MIR it becomes a borrow rvalue such as
`&mut (((*_1) as Some).0: u32)`).
The `if let` is printed as written here, and the elided lifetimes in the parameter types are
made explicit as `&'_`. Default binding modes (match ergonomics) are also resolved during
type checking on HIR, but the result is stored in side tables, so a pattern like
`let (name, _) = pair;` would not show an implicit `ref` in this printout.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) `ref` simply turns the binding into
a borrow rvalue `&place`:

```
fn name_len(_1: &(String, u32)) -> usize {
    debug pair => _1;
    let mut _0: usize;
    let _2: &std::string::String;
    scope 1 {
        debug name => _2;
    }

    bb0: {
        _2 = &((*_1).0: std::string::String);
        _0 = String::len(copy _2) -> [return: bb1, unwind continue];
    }
```

`(*_1).0` is the place "field 0 of what `_1` points to"; `&` takes its address. The
call is a terminator that continues in `bb1`. For `if let Some(ref mut v)`, MIR reads the
enum tag with `discriminant(..)`, branches with `switchInt`, and borrows the payload
through a downcast `as Some`:

```
    bb0: {
        _2 = discriminant((*_1));
        switchInt(move _2) -> [1: bb1, 0: bb3, otherwise: bb4];
    }

    bb1: {
        _3 = &mut (((*_1) as Some).0: u32);
        _4 = AddWithOverflow(copy (*_3), const 1_u32);
        assert(!move (_4.1: bool), "attempt to compute `{} + {}`, which would overflow", copy (*_3), const 1_u32) -> [success: bb2, unwind continue];
    }

    bb2: {
        (*_3) = move (_4.0: u32);
        goto -> bb3;
    }
```

`bb4` is `unreachable` (no other discriminant exists). In `main`, `pair` (`_1`) is later
destroyed by `drop(_1) -> [return: bb11, unwind continue];`.

## In LLVM IR

`ref` is compile-time only: binding "by reference" simply means using the pointer to the
place; there is no copy. `name` is a pointer to the tuple's first field (offset 0), so at
O0 the pointer `%pair` is handed straight to `String::len`:

```llvm
define dso_local i64 @name_len(ptr align 8 %pair) unnamed_addr #2 !guid !60 {
start:
; call <alloc::string::String>::len
  %_0 = call i64 @_RNvMNtCs5SeityxpVkl_5alloc6stringNtB2_6String3lenCsdSChkX2FisK_4main(ptr align 8 %pair)
  ret i64 %_0
}
```

For `ref mut v`, the MIR place `((*_1) as Some).0` becomes a `getelementptr` to the
payload (offset 4, after the discriminant) and the increment writes through it:

```llvm
bb1:                                              ; preds = %start
  %v = getelementptr inbounds i8, ptr %opt, i64 4
  %4 = load i32, ptr %v, align 4
  %_4.0 = add i32 %4, 1
  ...
bb2:                                              ; preds = %bb1
  store i32 %_4.0, ptr %v, align 4
```

At O2 `name_len` is inlined down to one load of the String's length field (offset 16):

```llvm
  %0 = getelementptr inbounds nuw i8, ptr %pair, i64 16
  %_0 = load i64, ptr %0, align 8, !noundef !16
```

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
