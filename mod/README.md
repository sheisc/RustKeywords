# `mod`

`mod` declares a module: a named namespace that groups items (functions, types, consts, other
modules) and is the unit of privacy. `mod name { ... }` defines the module inline; `mod name;`
tells the compiler to read its body from `src/name.rs` (or `src/name/mod.rs`). A source file is
part of the crate only if some `mod` declaration reaches it - unlike C/C++ there is no "compile
every `.c` file" and no `#include`: the module tree *is* the crate's structure. Items inside are
private by default and are named by path (`geometry::area`). Modules exist only at compile time.

## Syntax and semantics of the example

`src/main.rs` (crate root) and `src/geometry.rs`:

```rust
mod geometry;                       // load module `geometry` from src/geometry.rs
mod units {                         // inline module
    pub fn cm_to_mm(cm: u32) -> u32 {
        cm * 10                     // tail expression = return value
    }
}
fn main() {
    let w = std::hint::black_box(3);
    let h = std::hint::black_box(4);
    let a = geometry::area(w, h);   // path module::item
    println!("area = {a}, 3cm = {}mm", units::cm_to_mm(w));
}
// src/geometry.rs
#[unsafe(no_mangle)]
#[inline(never)]
pub fn area(w: u32, h: u32) -> u32 { w * h }
```

| Syntax | Meaning |
|---|---|
| `mod geometry;` | Declares child module `crate::geometry`; body is the file `src/geometry.rs` (the file itself has no `mod` header). |
| `mod units { ... }` | Inline module `crate::units`; like a C++ `namespace`, but also a privacy boundary. |
| `pub fn` | The function is visible outside its module; without `pub`, `main` could not call `units::cm_to_mm`. |
| `fn f(cm: u32) -> u32` | Function item; parameters are `name: Type`, return type after `->`. `u32` = `uint32_t`. |
| `cm * 10` (no `;`) | Block's tail expression: its value is returned (no `return` needed). Adding `;` would make it a statement of type `()` and be a type error. |
| `fn main()` | Program entry; returns `()` (unit, like `void`). |
| `let w = ...;` | Immutable binding; type `u32` inferred from use (`area` takes `u32`). |
| `geometry::area(w, h)` | Relative path from the current module (the crate root) to an item; `::` as in C++. `u32` is `Copy`, so `w` is still usable afterwards. |
| `"{a}"`, `"{}"` | Format string: `{a}` captures variable `a`, `{}` takes the next argument, both via `Display`. |
| `w * h` on `u32` | In the dev profile (O0) overflow is checked and panics; in release it wraps. |

Shared boilerplate (see [../README.md#common-boilerplate](../README.md#common-boilerplate)):
`#[unsafe(no_mangle)]` keeps the symbol name `area`; `#[inline(never)]` keeps it a separate
function; `std::hint::black_box` hides values from the optimizer; `println!` prints a formatted line.

## In HIR

HIR (High-level IR) is the crate after macro expansion, name resolution and desugaring; type
checking runs on it, but the inferred types live in side tables, so `main.hir` still looks like
untyped Rust source. Modules are still there: HIR keeps the item tree, so both the file module
`mod geometry;` (its body from `src/geometry.rs` is now inlined) and the inline `mod units` appear
as `mod name { ... }` blocks, and calls still use module paths:

```hir
extern crate std;
#[attr = PreludeImport]
use std::prelude::rust_2024::*;
...
mod geometry {
    ...
    #[attr = NoMangle]
    #[attr = Inline(Never)]
    fn area(w: u32, h: u32) -> u32 { w * h }
}
mod units {
    fn cm_to_mm(cm: u32) -> u32 { cm * 10 }
}
fn main() {
    ...
    let a = geometry::area(w, h);
```

Also visible: the implicit `extern crate std;` and prelude import, attributes as `#[attr = ...]`,
and `println!` expanded into `::std::io::_print` + `format_arguments::new(...)`. Note that this
pretty-printer omits visibility, so the `pub` on `area` and `cm_to_mm` is not shown (privacy was
already checked). In MIR, below, the module structure disappears entirely.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) Modules leave no trace: functions
are printed by bare name (`fn area`, `fn cm_to_mm`), as if they were in one namespace:

```mir
fn area(_1: u32, _2: u32) -> u32 {
    debug w => _1;
    debug h => _2;
    let mut _0: u32;
    let mut _3: (u32, bool);

    bb0: {
        _3 = MulWithOverflow(copy _1, copy _2);
        assert(!move (_3.1: bool), "attempt to compute `{} * {}`, which would overflow", copy _1, copy _2) -> [success: bb1, unwind continue];
    }

    bb1: {
        _0 = move (_3.0: u32);
        return;
    }
}
```

`_0` is the return place, `_1`/`_2` the arguments (`debug w => _1` maps them to source names),
`_3` a temporary. `w * h` became `MulWithOverflow` producing `(result, overflowed)` plus an
`assert` terminator that either continues to `bb1` or panics. `copy _1` reads a `Copy` value;
`move (_3.0: u32)` moves a field of the tuple temporary. In `main`, the cross-module calls are
plain call terminators; each call names the block to continue at:

```mir
    bb2: {
        _3 = area(copy _1, copy _2) -> [return: bb3, unwind continue];
    }

    bb3: {
        _8 = cm_to_mm(copy _1) -> [return: bb4, unwind continue];
    }
```

`unwind continue` means "if this call panics, just keep unwinding" (nothing to drop here).

## In LLVM IR

There is no IR construct for a module. The whole crate (all modules, all files) becomes **one**
LLVM module (`main.O0.ll`); the Rust module path survives only inside mangled symbol names.
`units::cm_to_mm` in main.O0.ll:

```llvm
define internal i32 @_RNvNtCsl5y6OLd6z9k_4main5units8cm_to_mm(i32 %cm) unnamed_addr #1 !guid !20 {
```

`_RNvNt..4main5units8cm_to_mm` is the v0 mangling of the path `main::units::cm_to_mm` - that is
all that is left of `mod units` (MIR printed just `cm_to_mm`). `area` lives in `main::geometry`,
but `#[unsafe(no_mangle)]` removes even that, so the module leaves no trace at all:

```llvm
define dso_local i32 @area(i32 %w, i32 %h) unnamed_addr #2 !guid !24 {
start:
  %0 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %w, i32 %h)
  br i1 %_3.1, label %panic, label %bb1
```

```llvm
define dso_local noundef i32 @area(i32 noundef %w, i32 noundef %h) unnamed_addr #3 !guid !18 {
start:
  %_0 = mul i32 %h, %w
  ret i32 %_0
}
```

The first is O0 (lines elided): MIR's `MulWithOverflow` became `llvm.umul.with.overflow`, and the
MIR `assert` became a `br` to a `%panic` block. The second is O2: plain `mul`. Putting `area` in a
separate file/module changed nothing in the code: modules are purely compile-time namespacing and
privacy. At O2 `cm_to_mm` was inlined into `main` and no longer exists as a function.

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
