# `self`

`self` (lowercase) has two roles:

1. **Method receiver**: the first parameter of a method. `&self` is `self: &Self` (shared borrow),
   `&mut self` is `self: &mut Self` (exclusive borrow), `self` is `self: Self` (takes ownership: the
   caller's value is moved). Other forms like `self: Box<Self>` are allowed. Unlike C++ `this`, it is
   explicit, and its kind is part of the method's contract.
2. **Path segment**: the current module (`self::helper()`, `use std::io::{self, Read}`).

## Syntax and semantics of the example

```rust
struct Account {
    balance: u64,
}

impl Account {
    #[unsafe(no_mangle)]
    #[inline(never)]
    fn deposit(&mut self, amount: u64) {   // self: &mut Account
        self.balance += amount;            // write through the borrow
    }

    #[unsafe(no_mangle)]
    #[inline(never)]
    fn close(self) -> u64 {                // self: Account, by value
        self.balance                       // tail expression; Account dropped at end
    }
}

fn main() {
    let mut a = Account { balance: black_box(10) };
    a.deposit(black_box(5));               // auto-borrow: Account::deposit(&mut a, 5)
    println!("closed with {}", a.close()); // moves a into close
}
```

| Syntax | Meaning |
|---|---|
| `&mut self` | Exclusive borrow: the method may modify the account; the caller keeps ownership. |
| `self.balance += amount;` | Auto-deref field update; `u64` = `uint64_t`; overflow-checked in debug builds. |
| `self` (by value) | The method takes ownership. After `a.close()`, using `a` is a compile error ("use of moved value"). |
| `let mut a` | Needed because `deposit` takes `&mut a`; `close` consuming `a` does not need `mut`. |
| `a.deposit(..)` / `a.close()` | Method syntax: the compiler inserts `&mut a` or moves `a`, matching the receiver. |
| `#[unsafe(no_mangle)]` on methods | Symbols are just `deposit` / `close`. See [../README.md#common-boilerplate](../README.md#common-boilerplate). |
| `#[inline(never)]`, `black_box`, `println!` | Shared boilerplate, see [../README.md#common-boilerplate](../README.md#common-boilerplate). |

## In HIR

HIR (High-level IR, `main.hir`) is the program after name resolution and desugaring. Type checking
runs on HIR, but its results are kept in side tables, so HIR still looks untyped. Receivers are printed in their
shorthand form:

```
impl Account {
    // `&mut self` == `self: &mut Account`: the method gets a pointer.
    #[attr = NoMangle]
    #[attr = Inline(Never)]
    fn deposit(&mut self, amount: u64) { self.balance += amount; }

    // `self` by value: the method consumes the Account.
    #[attr = NoMangle]
    #[attr = Inline(Never)]
    fn close(self) -> u64 { self.balance }
}

fn main() {
    let mut a = Account { balance: black_box(10) };
    a.deposit(black_box(5)); // `a` is moved; unusable afterwards
```

- `&mut self` and `self` are kept as written, not expanded to `self: &mut Account` / `self: Account`.
- The calls `a.deposit(...)` and `a.close()` (inside the lowered `println!` arguments) are still method
  calls. The auto-borrow `&mut a` for `deposit` and the move of `a` into `close` are recorded only in
  side tables.
- The comment `` // `a` is moved; unusable afterwards `` belongs to the `println!` line in `src/main.rs`.
  The HIR pretty-printer attached it to the previous statement.

In MIR (next section), `self` becomes local `_1` with an explicit type.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) `self` is just local `_1`, and its
type shows the receiver kind:

```
fn <impl at src/main.rs:10:1: 10:13>::deposit(_1: &mut Account, _2: u64) -> () {
    debug self => _1;
    debug amount => _2;
    let mut _0: ();
    let mut _3: (u64, bool);

    bb0: {
        _3 = AddWithOverflow(copy ((*_1).0: u64), copy _2);
        assert(!move (_3.1: bool), "attempt to compute `{} + {}`, which would overflow", copy ((*_1).0: u64), copy _2) -> [success: bb1, unwind continue];
    }

    bb1: {
        ((*_1).0: u64) = move (_3.0: u64);
        return;
    }
}

fn <impl at src/main.rs:10:1: 10:13>::close(_1: Account) -> u64 {
    debug self => _1;
    let mut _0: u64;

    bb0: {
        _0 = copy (_1.0: u64);
        return;
    }
}
```

`deposit` accesses `(*_1).0` (through a pointer); `close` accesses `_1.0` (the value itself). No
`drop(_1)` appears in `close` because `Account` has no destructor. In `main`, method syntax becomes an
explicit `&mut` for one call and a `move` for the other:

```
    bb1: {
        _1 = Account { balance: move _2 };
        _4 = &mut _1;
        _5 = std::hint::black_box::<u64>(const 5_u64) -> [return: bb2, unwind continue];
    }

    bb2: {
        _3 = Account::deposit(move _4, move _5) -> [return: bb3, unwind continue];
    }

    bb3: {
        _11 = move _1;
        _10 = Account::close(move _11) -> [return: bb4, unwind continue];
    }
```

After `_11 = move _1`, the borrow checker treats `_1` (`a`) as uninitialized; any later use would be
rejected.

## In LLVM IR

`self` is the first parameter, named `%self`; its kind decides the IR type. `&mut self` is a pointer;
the MIR place `(*_1).0` is a `load`/`store` through it. O2:

```llvm
define dso_local void @deposit(ptr noalias nofree noundef align 8 captures(none) dereferenceable(8) %self, i64 noundef %amount) unnamed_addr #4 !guid !19 {
start:
  %0 = load i64, ptr %self, align 8, !noundef !12
  %1 = add i64 %0, %amount
  store i64 %1, ptr %self, align 8
  ret void
}
```

(`noalias` = exclusive borrow. O0 additionally has the MIR `assert` as `icmp ult` + `br` to a panic.)

`self` by value passes the struct itself; this 8-byte struct travels as a plain `i64`, so `_1.0` is just
the argument:

```llvm
define dso_local noundef i64 @close(i64 noundef returned %self) unnamed_addr #3 !guid !18 {
start:
  ret i64 %self
}
```

The move leaves no trace in the IR: ownership is a compile-time property. `main.O0.ll` shows both call
styles: `call void @deposit(ptr align 8 %a, i64 %_5)` (address) and `%0 = call i64 @close(i64 %_11)`
(value).

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
