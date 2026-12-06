# `self`

`self` (lowercase) has two roles:

1. **Method receiver**: the first parameter of a method. `&self` is `self: &Self` (shared
   borrow), `&mut self` is `self: &mut Self` (exclusive borrow), `self` is `self: Self` (takes
   ownership - the caller's value is moved). Other forms like `self: Box<Self>` are allowed.
   A function with a receiver can be called with method syntax `x.m()`.
2. **Path segment**: the current module (`self::helper()`, `use std::io::{self, Read}`).

## Example

`Account { balance: u64 }` with `deposit(&mut self, amount)` which mutates through the borrow,
and `close(self) -> u64` which consumes the account. After `a.close()` in `main`, `a` is moved
and can no longer be used (a compile-time check).

## In LLVM IR

`self` is just the first parameter, named `%self`. Its *kind* decides the IR type:

`&mut self` -> a pointer; the field is loaded and stored through it. O2:

```llvm
define dso_local void @deposit(ptr noalias nofree noundef align 8 captures(none) dereferenceable(8) %self, i64 noundef %amount) ... {
start:
  %0 = load i64, ptr %self, align 8, !noundef !12
  %1 = add i64 %0, %amount
  store i64 %1, ptr %self, align 8
  ret void
}
```

(`noalias` = exclusive borrow. O0 additionally has an `icmp ult` overflow check + panic branch.)

`self` by value -> the struct itself is passed; this 8-byte struct travels as a plain `i64`:

```llvm
define dso_local noundef i64 @close(i64 noundef returned %self) unnamed_addr #3 !guid !18 {
start:
  ret i64 %self
}
```

The *move* semantics (`a` unusable after `close`) leave no trace in the IR: ownership is
enforced by the borrow checker, and `Account` has no `Drop`, so nothing runs when it is consumed.
The call site in `main.O2.ll` passes the local's address for `&mut self`:
`call void @deposit(ptr noalias ... %a, i64 noundef %1)`.

## Build

```sh
make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
make run
```
