# `&` (bitwise AND)

`a & b` is the binary AND operator. On integers it combines the two operands bit by bit;
on `bool` it is the *eager* logical version: unlike `&&`, both operands are always
evaluated. In the [precedence table](https://doc.rust-lang.org/reference/expressions.html#expression-precedence) `&` binds tighter than `^` and `|`, and looser than `<<`/`>>` and `+`/`-`; it is left-associative. Unlike C, it also binds tighter than the comparisons, so `x & 1 == 0` means `(x & 1) == 0`. It is overloadable through
[`std::ops::BitAnd`](https://doc.rust-lang.org/std/ops/trait.BitAnd.html) (`fn bitand(self, rhs) -> Self::Output`);
the compound form `a &= b` uses `BitAndAssign`. And can never overflow, so
unlike `+` there is no debug-mode check.

## Syntax and semantics of the example

```rust
use std::ops::BitAnd;                           // bring the trait into scope to implement it

pub fn bitand_u32(a: u32, b: u32) -> u32 { a & b }
pub fn bitand_bool(a: bool, b: bool) -> bool { a & b }   // no short-circuit

#[derive(Clone, Copy, Debug)]
pub struct Flags(u8);                          // tuple struct wrapping one u8

impl BitAnd for Flags {
    type Output = Flags;                       // associated type: result of `&`
    fn bitand(self, rhs: Flags) -> Flags {
        Flags(self.0 & rhs.0)                 // `.0`: first tuple field
    }
}

pub fn bitand_flags(a: Flags, b: Flags) -> Flags { a & b }  // = BitAnd::bitand(a, b)
```

| Syntax | Meaning |
|---|---|
| `a & b` on `u32` | bitwise AND, exactly like C's `&`; both operands must have the *same* type (no implicit promotion as in C) |
| `a & b` on `bool` | logical AND; both sides are evaluated (C has no `bool` `&` other than the integer one) |
| `0b1100` | binary literal; `{r:#06b}` prints it back as `0b....` |
| `struct Flags(u8)` | tuple struct; fields are accessed as `.0`, `.1`, ... |
| `#[derive(Clone, Copy, Debug)]` | generate trait impls: `Copy` makes `Flags` copied (not moved) by value, `Debug` enables `{f:?}` |
| `impl BitAnd for Flags` | operator overloading, like C++ `Flags operator&(Flags, Flags)`; `Output` names the result type |
| `#[unsafe(no_mangle)]`, `#[inline(never)]`, `black_box`, `println!`, `fn main` | see [common boilerplate](../../README.md#common-boilerplate) |

In C, `a & b == 0` parses as `a & (b == 0)`; Rust fixed that precedence, and the `bool` version is a well-defined way to get a branch-free AND. `&` in prefix position (`&x`) is the unrelated borrow operator.

## In HIR

HIR is the program after name resolution and macro expansion. Operators are still
operators here, both for the built-in types and for `Flags` - the choice between the
primitive operation and the trait call is made after type checking:

```
fn bitand_u32(a: u32, b: u32) -> u32 { a & b }
...
fn bitand_bool(a: bool, b: bool)
    ->
        bool {
    a & b // no short-circuit (unlike && / ||)
}
...
    fn bitand(self, rhs: Flags) -> Flags { Flags(self.0 & rhs.0) }
...
fn bitand_flags(a: Flags, b: Flags) -> Flags { a & b }
```

## In MIR

In MIR the two cases are separated. On primitives `&` is the `BitAnd` rvalue (there is no
overflow assertion - compare `AddWithOverflow` for `+`), and the `bool` version is the very
same rvalue, with no branch:

```
fn bitand_u32(_1: u32, _2: u32) -> u32 {
    debug a => _1;
    debug b => _2;
    let mut _0: u32;

    bb0: {
        _0 = BitAnd(copy _1, copy _2);
        return;
    }
}

fn bitand_bool(_1: bool, _2: bool) -> bool {
    debug a => _1;
    debug b => _2;
    let mut _0: bool;

    bb0: {
        _0 = BitAnd(copy _1, copy _2);
        return;
    }
}
```

On `Flags` the operator is resolved to a trait method call, a block terminator with a
`return`/`unwind` edge (the impl body is `_3 = BitAnd(move _4, move _5);` on the `u8` fields):

```
fn bitand_flags(_1: Flags, _2: Flags) -> Flags {
    debug a => _1;
    debug b => _2;
    let mut _0: Flags;

    bb0: {
        _0 = <Flags as BitAnd>::bitand(copy _1, copy _2) -> [return: bb1, unwind continue];
    }

    bb1: {
        return;
    }
}
```

## In LLVM IR

At O0 the built-in operator is one `and` instruction:

```llvm
define dso_local i32 @bitand_u32(i32 %a, i32 %b) unnamed_addr #2 !guid !29 {
start:
  %_0 = and i32 %a, %b
  ret i32 %_0
}
```

(`bitand_bool` is the same with `i1` operands.)

and `bitand_flags` calls the (mangled) trait impl, which is itself just an `and i8`:

```llvm
define dso_local i8 @bitand_flags(i8 %a, i8 %b) unnamed_addr #2 !guid !28 {
start:
; call <main::Flags as core::ops::bit::BitAnd>::bitand
  %_0 = call i8 @_RNvXCs8hQvqJiHPDt_4mainNtB2_5FlagsNtNtNtCsiNekjdl96nZ_4core3ops3bit6BitAnd6bitand(i8 %a, i8 %b)
  ret i8 %_0
}
```

```llvm
define internal i8 @_RNvXCs8hQvqJiHPDt_4mainNtB2_5FlagsNtNtNtCsiNekjdl96nZ_4core3ops3bit6BitAnd6bitand(i8 %self, i8 %rhs) unnamed_addr #1 !guid !22 {
start:
  %_3 = and i8 %self, %rhs
  ret i8 %_3
}
```

At O2 the impl is inlined, so the user type costs nothing: `bitand_flags` is the same single
`and` as `bitand_u32`, only on `i8` (a one-field struct is passed as its field):

```llvm
define dso_local noundef i8 @bitand_flags(i8 noundef %a, i8 noundef %b) unnamed_addr #3 !guid !29 {
start:
  %_3 = and i8 %b, %a
  ret i8 %_3
}
```

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
