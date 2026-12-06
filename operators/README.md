# Rust operators, down to HIR, MIR and LLVM IR

Each subdirectory demonstrates one Rust operator with the same layout and build as the
[keyword examples](../README.md): `src/main.rs`, the generated `main.hir`, `main.renumber.mir`, `main.nll.mir`,
`main.mir`, `main.O0.ll` and `main.O2.ll`, and a `README.md` explaining the syntax, semantics and what each intermediate representation
shows. Build any of them with `make` and run with `make run` (see [Build](../README.md#build)).

Most operators can be overloaded for your own types by implementing a trait from `std::ops` or `std::cmp`.
Where that's possible, the example shows both the built-in operator on a primitive type and a small user
type implementing the trait, so you can compare a built-in operation with a trait method call.

## Operators by precedence

From strongest to weakest binding, following the precedence table in
[The Rust Reference: Expressions](https://doc.rust-lang.org/reference/expressions.html#expression-precedence).

| Operator | Directory | Meaning | Overloading trait | Associativity |
| :------- | :-------- | :------ | :---------------- | :------------ |
| `.` | [field](field/README.md) | Field access (also tuple index `.0`), with auto-deref | — | left to right |
| `()` | [call](call/README.md) | Function call | `Fn`, `FnMut`, `FnOnce` (not implementable on stable) | — |
| `[]` | [index](index/README.md) | Indexing, bounds-checked | `Index`, `IndexMut` | — |
| `?` | [question_mark](question_mark/README.md) | Error propagation: early return on `None`/`Err` | `Try` (unstable) | — |
| `-` (unary) | [neg](neg/README.md) | Negation | `Neg` | — |
| `!` | [not](not/README.md) | Logical NOT (`bool`), bitwise NOT (integers) | `Not` | — |
| `*` (unary) | [deref](deref/README.md) | Dereference | `Deref`, `DerefMut` | — |
| `&` | [borrow](borrow/README.md) | Shared borrow | — | — |
| `&mut` | [borrow_mut](borrow_mut/README.md) | Mutable (exclusive) borrow | — | — |
| `as` | [../as](../as/README.md) | Primitive cast (a keyword, see the keyword example) | — | left to right |
| `*` | [mul](mul/README.md) | Multiplication | `Mul` | left to right |
| `/` | [div](div/README.md) | Division | `Div` | left to right |
| `%` | [rem](rem/README.md) | Remainder | `Rem` | left to right |
| `+` | [add](add/README.md) | Addition | `Add` | left to right |
| `-` | [sub](sub/README.md) | Subtraction | `Sub` | left to right |
| `<<` | [shl](shl/README.md) | Shift left | `Shl` | left to right |
| `>>` | [shr](shr/README.md) | Shift right (arithmetic for signed, logical for unsigned) | `Shr` | left to right |
| `&` | [bitand](bitand/README.md) | Bitwise AND (non-short-circuit AND on `bool`) | `BitAnd` | left to right |
| `^` | [bitxor](bitxor/README.md) | Bitwise XOR | `BitXor` | left to right |
| `\|` | [bitor](bitor/README.md) | Bitwise OR (non-short-circuit OR on `bool`) | `BitOr` | left to right |
| `==` | [eq](eq/README.md) | Equal | `PartialEq` | requires parentheses |
| `!=` | [ne](ne/README.md) | Not equal | `PartialEq` | requires parentheses |
| `<` | [lt](lt/README.md) | Less than | `PartialOrd` | requires parentheses |
| `>` | [gt](gt/README.md) | Greater than | `PartialOrd` | requires parentheses |
| `<=` | [le](le/README.md) | Less than or equal | `PartialOrd` | requires parentheses |
| `>=` | [ge](ge/README.md) | Greater than or equal | `PartialOrd` | requires parentheses |
| `&&` | [and](and/README.md) | Lazy (short-circuit) AND | — | left to right |
| `\|\|` | [or](or/README.md) | Lazy (short-circuit) OR | — | left to right |
| `..` | [range](range/README.md) | Half-open range `a..b` | — | requires parentheses |
| `..=` | [range_inclusive](range_inclusive/README.md) | Closed range `a..=b` | — | requires parentheses |
| `=` | [assign](assign/README.md) | Assignment (drops the old value) | — | right to left |
| `+=` | [add_assign](add_assign/README.md) | Add and assign | `AddAssign` | right to left |
| `-=` | [sub_assign](sub_assign/README.md) | Subtract and assign | `SubAssign` | right to left |
| `*=` | [mul_assign](mul_assign/README.md) | Multiply and assign | `MulAssign` | right to left |
| `/=` | [div_assign](div_assign/README.md) | Divide and assign | `DivAssign` | right to left |
| `%=` | [rem_assign](rem_assign/README.md) | Remainder and assign | `RemAssign` | right to left |
| `&=` | [bitand_assign](bitand_assign/README.md) | Bitwise AND and assign | `BitAndAssign` | right to left |
| `\|=` | [bitor_assign](bitor_assign/README.md) | Bitwise OR and assign | `BitOrAssign` | right to left |
| `^=` | [bitxor_assign](bitxor_assign/README.md) | Bitwise XOR and assign | `BitXorAssign` | right to left |
| `<<=` | [shl_assign](shl_assign/README.md) | Shift left and assign | `ShlAssign` | right to left |
| `>>=` | [shr_assign](shr_assign/README.md) | Shift right and assign | `ShrAssign` | right to left |

The raw borrow operators `&raw const` and `&raw mut` are covered by the [`raw`](../raw/README.md) keyword
example.

## Things worth comparing

- **Overflow:** `+`, `-`, `*` and unary `-` are checked in debug builds (`AddWithOverflow` + `assert` in
  MIR) and wrap in release builds. `/` and `%` check for a zero divisor and `MIN / -1` in **every** build,
  because LLVM's `sdiv`/`srem` are undefined behaviour in those cases.
- **Shifts:** shifting by the bit width or more panics in debug builds and is masked in release builds
  (`and i32 %n, 31`), because such a shift is poison in LLVM.
- **Short-circuit vs not:** `&&` and `||` have no MIR operation of their own; they become a `switchInt`
  branch. `&` and `|` on `bool` evaluate both sides and become plain `and`/`or` instructions.
- **Built-in vs overloaded:** on primitives an operator is a MIR rvalue (`Add(..)`, `Lt(..)`); on a user
  type it is a trait method call (`<Point as Add>::add(..)`), which `-O2` usually inlines to the same
  instruction.
- **Borrows carry guarantees into LLVM:** `&` parameters become `readonly`, and `&mut` parameters become
  `noalias`, which lets LLVM skip reloads.
