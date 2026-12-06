# `pub`

`pub` makes an item (function, struct, field, method, module, const, ...) visible outside the
module that defines it. Without it an item is private: accessible only within its defining module
and that module's descendants. Restricted forms narrow the scope: `pub(crate)` (anywhere in this
crate), `pub(super)` (the parent module), `pub(in path)` (a given ancestor). Visibility is checked
by the compiler (errors like E0603 "function is private", E0616 "field is private"); it is a
compile-time rule, not a runtime protection. Compared with C++, privacy is per *module*, not per
class: all code in `mod bank` sees the private field, there is no `friend`.

## Syntax and semantics of the example

```rust
mod bank {
    pub struct Account {
        pub owner: &'static str,      // public field
        cents: u64,                   // private field
    }
    impl Account {
        pub fn new(owner: &'static str) -> Self { Account { owner, cents: 0 } }
        pub fn balance(&self) -> u64 { self.cents }
    }
    #[unsafe(no_mangle)]
    #[inline(never)]
    pub(crate) fn deposit(acc: &mut Account, cents: u64) { acc.cents += checked(cents); }
    fn checked(c: u64) -> u64 { c.min(1_000_000) }   // private helper
}
fn main() {
    let mut acc = bank::Account::new("ann");
    bank::deposit(&mut acc, std::hint::black_box(250));
    println!("{} has {} cents", acc.owner, acc.balance());
}
```

| Syntax | Meaning |
|---|---|
| `mod bank { ... }` | Inline module = namespace + privacy boundary. |
| `pub struct Account { pub owner: .., cents: .. }` | Struct type visible outside `bank`; visibility is per field. Since `cents` is private, code outside `bank` can neither read it nor build an `Account { .. }` literal - it must call `new`. |
| `&'static str` | Shared reference to a string slice (pointer + length) living for the whole program, e.g. a literal `"ann"`. |
| `impl Account { ... }` | Inherent methods/associated functions (like C++ member functions, defined outside the struct). |
| `-> Self` | `Self` = the type being implemented (`Account`). |
| `Account { owner, cents: 0 }` | Struct literal; `owner` is shorthand for `owner: owner`. Tail expression = return value. |
| `&self` | Method receiver: `self: &Account`, a read-only borrow (like a `const` member function's `this`). |
| `pub(crate)` | Visible anywhere in this crate, not to other crates. |
| `acc: &mut Account` | Exclusive mutable borrow (like a non-null `Account*` that nobody else may use meanwhile). |
| `acc.cents += ..` | `.` auto-dereferences the reference (no `->` in Rust); `+=` is overflow-checked at O0. |
| `c.min(1_000_000)` | Method call `Ord::min`; `_` is a digit separator. |
| `let mut acc` | Mutable binding: required to take `&mut acc`. |
| `bank::Account::new("ann")` | Path to an associated function (like a static member function). |
| `&mut acc` | Creates the mutable borrow; it ends after the call, so `acc` is usable again. |
| `acc.balance()` | Auto-borrows `&acc` for the `&self` method. |

Shared boilerplate (see [../README.md#common-boilerplate](../README.md#common-boilerplate)):
`#[unsafe(no_mangle)]` keeps the symbol name `deposit`; `#[inline(never)]` keeps it a separate
function; `std::hint::black_box` hides values from the optimizer; `println!` prints
`ann has 250 cents` (each `{}` formats the next argument via `Display`).

## In HIR

HIR (High-level IR) is the crate after macro expansion, name resolution and desugaring; type
checking runs on it, but the inferred types live in side tables, so `main.hir` still looks like
untyped Rust source. HIR keeps items, fields and methods with their structure, but this
pretty-printer does **not** print visibility: every `pub`, and the `pub(crate)` on `deposit`, is
missing, so public and private items look the same:

```hir
mod bank {
    struct Account {
        owner: &'static str,
        ...
        cents: u64, // private field: only code inside `bank` can touch it
    }

    impl Account {
        fn new(owner: &'static str) -> Self { Account { owner, cents: 0 } }
        fn balance(&self) -> u64 { self.cents }
    }
    ...
    fn deposit(acc: &'_ mut Account,
        cents: u64) { acc.cents += checked(cents); }
```

The visibility is still recorded in the compiler (privacy errors E0603/E0616 are reported against
it), just not printed. Other visible changes: the elided lifetime in `&mut Account` is made explicit
as `&'_ mut Account`, attributes appear as `#[attr = NoMangle]` / `#[attr = Inline(Never)]`, and
`println!` is expanded into `format_arguments::new(...)`. As MIR shows next, visibility leaves no
trace in generated code either.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) Privacy checking ran even earlier,
so MIR has no notion of `pub` at all. Fields are just numbered by declaration order (`owner` = `.0`,
`cents` = `.1`):

```mir
fn deposit(_1: &mut Account, _2: u64) -> () {
    debug acc => _1;
    debug cents => _2;
    let mut _0: ();
    let mut _3: u64;
    let mut _4: (u64, bool);

    bb0: {
        _3 = checked(copy _2) -> [return: bb1, unwind continue];
    }

    bb1: {
        _4 = AddWithOverflow(copy ((*_1).1: u64), copy _3);
        assert(!move (_4.1: bool), "attempt to compute `{} + {}`, which would overflow", copy ((*_1).1: u64), move _3) -> [success: bb2, unwind continue];
    }

    bb2: {
        ((*_1).1: u64) = move (_4.0: u64);
        return;
    }
}
```

`_0` is the return place (`()` here), `_1`, `_2` the arguments. The call to the private helper is a
terminator that continues at `bb1`. `acc.cents += x` became: read the place `(*_1).1` (deref the
`&mut`, take field 1), `AddWithOverflow`, an `assert` that panics on overflow, then a store back to
the same place. The getter is just a copy out of the borrowed struct:

```mir
        _0 = copy ((*_1).1: u64);
```

In `main`, `&mut acc` and `&acc` are explicit borrow statements (`_1` is `acc`):

```mir
        _3 = &mut _1;
        ...
        _2 = deposit(copy _3, move _4) -> [return: bb3, unwind continue];
        ...
        _11 = &_1;
        _10 = Account::balance(move _11) -> [return: bb4, unwind continue];
```

## In LLVM IR

`pub` does not produce any instruction, and in a binary crate it does not even change linkage:
public and private functions alike are `internal` (the crate is the whole program). From
main.O0.ll, the private `checked` and the `pub` method `balance`:

```llvm
define internal i64 @_RNvNtCsa7l8fdbySeS_4main4bank7checked(i64 %c) unnamed_addr #1 !guid !22 {
define internal i64 @_RNvMNtCsa7l8fdbySeS_4main4bankNtB2_7Account7balance(ptr align 8 %self) unnamed_addr #1 !guid !21 {
```

Only `#[unsafe(no_mangle)]` exports a symbol (`dso_local`, no `internal`), regardless of
`pub(crate)`. The MIR place `(*_1).1` becomes a `getelementptr` byte offset; the MIR `assert`
becomes `icmp` + `br` to a panic block (O0):

```llvm
define dso_local void @deposit(ptr align 8 %acc, i64 %cents) unnamed_addr #2 !guid !27 {
start:
  %_3 = call i64 @_RNvNtCsa7l8fdbySeS_4main4bank7checked(i64 %cents)
  %0 = getelementptr inbounds i8, ptr %acc, i64 16
  %1 = load i64, ptr %0, align 8
  %_4.0 = add i64 %1, %_3
  %_4.1 = icmp ult i64 %_4.0, %1
  br i1 %_4.1, label %panic, label %bb2
```

O2:

```llvm
define dso_local void @deposit(ptr noalias nofree noundef align 8 captures(none) dereferenceable(24) %acc, i64 noundef %cents) unnamed_addr #3 !guid !20 {
start:
  %_3 = tail call i64 @llvm.umin.i64(i64 %cents, i64 1000000)
  %0 = getelementptr inbounds nuw i8, ptr %acc, i64 16
  %1 = load i64, ptr %0, align 8, !noundef !13
  %2 = add i64 %1, %_3
  store i64 %2, ptr %0, align 8
  ret void
}
```

`cents` is field `.1` in MIR but sits at offset 16 (the `&'static str` `owner` occupies bytes
0..16); layout is decided after MIR. At O2 the private helper `checked` was inlined into
`@llvm.umin.i64` and disappears, and release mode drops the overflow check. (`noalias` on `%acc`
comes from `&mut`, not from `pub`.) A `pub` change never changes the generated code of a binary.

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
