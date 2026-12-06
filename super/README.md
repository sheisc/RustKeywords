# `super`

`super` is a relative path keyword meaning "the parent of the current module" (like `..` in a
file path). Inside `crate::outer::inner`, `super::bonus` is `crate::outer::bonus`, and it chains:
`super::super::base` is `crate::base`. It is commonly used as `use super::*;` in a `mod tests`
block, and in the visibility `pub(super)`. Because a child module may see all items of its
ancestors, `super::` can reach even *private* items of the parent. It is resolved at compile time.
(Not to be confused with C++/Java "superclass": Rust has no inheritance.)

## Syntax and semantics of the example

```rust
fn base() -> u32 { 40 }                 // private, in the crate root
mod outer {
    pub fn bonus() -> u32 { 2 }
    pub mod inner {
        #[unsafe(no_mangle)]
        #[inline(never)]
        pub fn total(x: u32) -> u32 {
            x + super::bonus() + super::super::base()
        }
    }
}
fn main() {
    let x = std::hint::black_box(1);
    println!("{}", outer::inner::total(x));
}
```

| Syntax | Meaning |
|---|---|
| `fn base() -> u32 { 40 }` | Private function at the root; body is a tail expression (no `;`) = return value. |
| `mod outer { .. pub mod inner { .. } }` | Nested modules `crate::outer` and `crate::outer::inner`. |
| `pub fn` | Exported from its module; `main` needs `inner` and `total` to be `pub` to call them. |
| `super::bonus()` | Parent of `inner` = `outer`, so this is `crate::outer::bonus`. |
| `super::super::base()` | Grandparent = crate root. `base` is private but `inner` is a descendant of the root, so access is allowed. |
| `x + .. + ..` | `u32` additions, left to right; overflow-checked at O0. |
| `outer::inner::total(x)` | Relative path from the root (where `main` lives). |
| `"{}"` | Format with `Display`; prints `43`. |

Shared boilerplate (see [../README.md#common-boilerplate](../README.md#common-boilerplate)):
`#[unsafe(no_mangle)]` keeps the symbol name `total`; `#[inline(never)]` keeps it a separate
function; `std::hint::black_box` hides values from the optimizer; `println!` prints a formatted line.

## In HIR

HIR (High-level IR) is the crate after macro expansion, name resolution and desugaring; type
checking runs on it, but the inferred types live in side tables, so `main.hir` still looks like
untyped Rust source. `super::` paths are printed exactly as in the source; the module nesting is
kept:

```hir
mod outer {
    fn bonus() -> u32 { 2 }

    mod inner {
        ...
        fn total(x: u32)
            ->
                u32 {
            ...
            x + super::bonus() + super::super::base()
        }
    }
}
...
                super let args = (&outer::inner::total(x),);
```

Each path is already resolved to its item; HIR only keeps the spelling. Note the second, unrelated
use of the keyword: the expanded `println!` uses `super let`, an unstable, compiler-internal form of
`let` that extends the temporary's lifetime to the enclosing block (the same trick is used by
`pin!`). In MIR, below, `super` is gone and the calls target `bonus()` and `base()` directly.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) `super` is gone - the calls target
the resolved functions, printed simply as `bonus()` and `base()`:

```mir
fn total(_1: u32) -> u32 {
    debug x => _1;
    let mut _0: u32;
    let mut _2: u32;
    let mut _3: u32;
    let mut _4: (u32, bool);
    let mut _5: u32;
    let mut _6: (u32, bool);

    bb0: {
        _3 = bonus() -> [return: bb1, unwind continue];
    }

    bb1: {
        _4 = AddWithOverflow(copy _1, copy _3);
        assert(!move (_4.1: bool), "attempt to compute `{} + {}`, which would overflow", copy _1, move _3) -> [success: bb2, unwind continue];
    }

    bb2: {
        _2 = move (_4.0: u32);
        _5 = base() -> [return: bb3, unwind continue];
    }
```

`_0` is the return place, `_1` the argument `x`, `_2.._6` compiler temporaries (`let mut` in MIR
just means "a local slot"). Each basic block ends in a terminator: a call with its `return:`
successor block, or an `assert` that continues on success and panics on overflow. Note the
evaluation order is explicit: call `bonus`, add, *then* call `base`, add. The callees are trivial:

```mir
fn base() -> u32 {
    let mut _0: u32;

    bb0: {
        _0 = const 40_u32;
        return;
    }
}
```

## In LLVM IR

The calls target the resolved absolute paths, visible in the mangled names and in rustc's comments
(main.O0.ll). The MIR `assert`s became `icmp` + `br` to a panic block, one MIR block per IR block:

```llvm
define dso_local i32 @total(i32 %x) unnamed_addr #2 !guid !23 {
start:
; call main::outer::bonus
  %_3 = call i32 @_RNvNtCs2KnI5vFGf3I_4main5outer5bonus()
  %_4.0 = add i32 %x, %_3
  %_4.1 = icmp ult i32 %_4.0, %x
  br i1 %_4.1, label %panic, label %bb2

bb2:                                              ; preds = %start
; call main::base
  %_5 = call i32 @_RNvCs2KnI5vFGf3I_4main4base()
  %_6.0 = add i32 %_4.0, %_5
  %_6.1 = icmp ult i32 %_6.0, %_4.0
```

The callees are ordinary `internal` functions (`define internal i32 @_RNvCs2KnI5vFGf3I_4main4base()`):
`base` being private to the root did not stop the grandchild from calling it. At O2 both
callees are inlined and their constants folded (2 + 40):

```llvm
define dso_local noundef i32 @total(i32 noundef %x) unnamed_addr #3 !guid !18 {
start:
  %_0 = add i32 %x, 42
  ret i32 %_0
}
```

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
