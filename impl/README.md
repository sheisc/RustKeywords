# `impl`

`impl` attaches items to a type. An *inherent* impl (`impl Counter { ... }`) adds associated
functions and methods; a *trait* impl (`impl Trait for Type { ... }`) provides a trait's items for a
type. `impl Trait` in argument/return position means "some type implementing Trait" (an anonymous
generic parameter / opaque return type). Unlike C++ classes, data (`struct`) and behaviour (`impl`) are
declared separately, and a type may have several `impl` blocks. Methods are plain functions whose first
parameter is `self`, `&self` or `&mut self`.

## Syntax and semantics of the example

```rust
struct Counter {
    n: u32,
}

impl Counter {                       // inherent impl: items in Counter's namespace
    #[unsafe(no_mangle)]
    #[inline(never)]
    fn bump(&mut self, k: u32) {     // method; no `-> T` means it returns ()
        self.n += k;                 // compound assignment through the &mut borrow
    }
}

fn main() {
    let mut c = Counter { n: black_box(1) };   // `mut` needed: bump mutates c
    c.bump(black_box(41));                     // = Counter::bump(&mut c, 41)
    println!("n = {}", c.n);
}
```

| Syntax | Meaning |
|---|---|
| `impl Counter { ... }` | Defines `Counter::bump`. There is no implicit `this`; the receiver is an explicit parameter. |
| `&mut self` | Shorthand for `self: &mut Counter`: an exclusive (unique, writable) borrow, like a `Counter*` that nobody else may use meanwhile. |
| `self.n += k;` | Auto-deref field access; `+=` is a statement of type `()`. Overflow-checked in debug builds. The `;` makes the body's value `()`. |
| `let mut c` | Bindings are immutable by default; `&mut c` (taken implicitly by the call) requires `mut`. |
| `c.bump(k)` | Method-call syntax: the compiler auto-borrows `c` as `&mut c` to match the receiver. |
| `#[unsafe(no_mangle)]` on a method | Works on inherent methods: the symbol is just `bump`. See [../README.md#common-boilerplate](../README.md#common-boilerplate). |
| `#[inline(never)]`, `black_box`, `println!` | Shared boilerplate, see [../README.md#common-boilerplate](../README.md#common-boilerplate). |

## In HIR

HIR (High-level IR, `main.hir`) is the program after name resolution and desugaring. Type checking
runs on HIR, but its results are kept in side tables, so HIR still looks untyped. The `impl` block and the method call
look the same as in the source:

```
impl Counter {
    // A method: `c.bump(k)` is sugar for `Counter::bump(&mut c, k)`.
    #[attr = NoMangle]
    #[attr = Inline(Never)]
    fn bump(&mut self, k: u32) { self.n += k; }
}

fn main() {
    let mut c = Counter { n: black_box(1) };
    c.bump(black_box(41));
```

HIR keeps the `impl` as an item that holds the method. `c.bump(...)` is still a method call: method
lookup and auto-referencing (`&mut c`) are done by the type checker. Its result goes into side tables,
not into HIR, so you do not see `Counter::bump(&mut c, ...)` here. That explicit form appears in MIR
(next section), where the method is a plain function with the receiver as argument `_1`.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) The method is listed
under its impl block, and the receiver is simply argument `_1`:

```
fn <impl at src/main.rs:10:1: 10:13>::bump(_1: &mut Counter, _2: u32) -> () {
    debug self => _1;
    debug k => _2;
    let mut _0: ();
    let mut _3: (u32, bool);

    bb0: {
        _3 = AddWithOverflow(copy ((*_1).0: u32), copy _2);
        assert(!move (_3.1: bool), "attempt to compute `{} + {}`, which would overflow", copy ((*_1).0: u32), copy _2) -> [success: bb1, unwind continue];
    }

    bb1: {
        ((*_1).0: u32) = move (_3.0: u32);
        return;
    }
}
```

`self.n += k` reads the place `(*_1).0`, does a checked add (`assert`) and writes back to the same
place. The return place `_0: ()` is never assigned: unit has no data. In `main`, method-call sugar is
gone: the auto-borrow is an explicit `&mut`, and the call is a path call:

```
    bb1: {
        _1 = Counter { n: move _2 };
        _4 = &mut _1;
        _5 = std::hint::black_box::<u32>(const 41_u32) -> [return: bb2, unwind continue];
    }

    bb2: {
        _3 = Counter::bump(move _4, move _5) -> [return: bb3, unwind continue];
    }
```

`move _4`: a `&mut` is not `Copy`, so passing it moves it (the borrow checker then knows it is used up).

## In LLVM IR

`impl` itself emits nothing; it only scopes names. The receiver is the first argument `ptr %self`;
the MIR place `(*_1).0` is a `load`/`store` at offset 0. O0 (the MIR `assert` becomes `icmp` + `br`):

```llvm
define dso_local void @bump(ptr align 4 %self, i32 %k) unnamed_addr #2 !guid !21 {
start:
  %0 = load i32, ptr %self, align 4
  %_3.0 = add i32 %0, %k
  %_3.1 = icmp ult i32 %_3.0, %0
  br i1 %_3.1, label %panic, label %bb1

bb1:                                              ; preds = %start
  store i32 %_3.0, ptr %self, align 4
  ret void
```

(`icmp ult` is the unsigned overflow test: the sum wrapped iff it is smaller than an operand.) O2:

```llvm
define dso_local void @bump(ptr noalias nofree noundef align 4 captures(none) dereferenceable(4) %self, i32 noundef %k) unnamed_addr #3 !guid !18 {
start:
  %0 = load i32, ptr %self, align 4, !noundef !12
  %1 = add i32 %0, %k
  store i32 %1, ptr %self, align 4
  ret void
}
```

`noalias` on `%self` comes from `&mut self` being an exclusive borrow (like C `restrict`, but checked).

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
