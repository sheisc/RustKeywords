# `use`

`use` brings a path into scope under a local name, so `use std::cmp::max;` lets you write
`max(a, b)` instead of `std::cmp::max(a, b)`. It creates a *name binding*, nothing else: no
import at runtime, no copy, no linking step - closer to C++ `using std::max;` than to `#include`.
`use path as Name` renames, `use a::{b, c}` groups, `use a::*` glob-imports, and `pub use`
re-exports a name from the current module. Imports are scoped to the module (or block) where they
appear. (`use<..>` is also precise-capture syntax in `impl Trait` bounds - not shown here.)

## Syntax and semantics of the example

```rust
use std::cmp::max;
use std::collections::HashMap as Map;
mod shapes {
    pub fn perimeter(w: u32, h: u32) -> u32 { 2 * (w + h) }
}
use shapes::perimeter;

#[unsafe(no_mangle)]
#[inline(never)]
pub fn biggest(a: u32, b: u32) -> u32 {
    max(a, b) + perimeter(a, b)
}
fn main() {
    let a = std::hint::black_box(3);
    let b = std::hint::black_box(7);
    let mut m = Map::new();
    m.insert("result", biggest(a, b));
    println!("{:?}", m);
}
```

| Syntax | Meaning |
|---|---|
| `use std::cmp::max;` | Binds the name `max` in this module to the generic function `std::cmp::max`. |
| `use .. HashMap as Map;` | Imports the type `HashMap` under the local name `Map` (like `using Map = std::unordered_map;`, but for any item). |
| `mod shapes { pub fn .. }` | Inline module with a public function; `use shapes::perimeter;` is a relative path from the crate root. |
| `fn f(a: u32, b: u32) -> u32` | Function with typed parameters and return type; `u32` = `uint32_t`. |
| `max(a, b) + perimeter(a, b)` | Tail expression (no `;`) = return value. `max::<u32>` is inferred. `+`, `*` are overflow-checked at O0. |
| `let mut m = Map::new();` | Mutable binding; `Map::new()` is an associated function (static member). Key/value types (`&str`, `u32`) are inferred from the later `insert`. |
| `m.insert("result", ..)` | Method call; auto-borrows `&mut m`. Its return value (`Option<u32>`, the old value) is ignored. |
| `"{:?}"` | Format with `Debug` (`HashMap` has no `Display`): prints `{"result": 27}`. |
| end of `main` | `m` owns heap memory; it is dropped (destructor, like RAII) at scope end. |

Shared boilerplate (see [../README.md#common-boilerplate](../README.md#common-boilerplate)):
`#[unsafe(no_mangle)]` keeps the symbol name `biggest`; `#[inline(never)]` keeps it a separate
function; `std::hint::black_box` hides values from the optimizer; `println!` prints a formatted line.

## In HIR

HIR (High-level IR) is the crate after macro expansion, name resolution and desugaring; type
checking runs on it, but the inferred types live in side tables, so `main.hir` still looks like
untyped Rust source. `use` items are kept as written, including the renaming `as` and the
implicit prelude import that every module gets:

```hir
extern crate std;
#[attr = PreludeImport]
use std::prelude::rust_2024::*;
...
use std::cmp::max;
use std::collections::HashMap as Map;
...
use shapes::perimeter;
...
    max(a, b) + perimeter(a, b)
...
    let mut m = Map::new();
```

The printed call sites still use the short names (`max`, `Map::new`), although each path has
already been resolved to its definition (`std::cmp::max`, `HashMap::new`) behind the scenes. Type
checking then infers the generic arguments, which is why MIR, below, shows `std::cmp::max::<u32>`
and `HashMap` and no `use` at all.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) Name resolution is long done: the
short names are replaced by the resolved items, `max` shows up as `std::cmp::max::<u32>` (with its
inferred generic argument) and `Map` as `HashMap`:

```mir
fn biggest(_1: u32, _2: u32) -> u32 {
    debug a => _1;
    debug b => _2;
    let mut _0: u32;
    let mut _3: u32;
    let mut _4: u32;
    let mut _5: (u32, bool);

    bb0: {
        _3 = std::cmp::max::<u32>(copy _1, copy _2) -> [return: bb1, unwind continue];
    }

    bb1: {
        _4 = perimeter(copy _1, copy _2) -> [return: bb2, unwind continue];
    }

    bb2: {
        _5 = AddWithOverflow(copy _3, copy _4);
        assert(!move (_5.1: bool), "attempt to compute `{} + {}`, which would overflow", move _3, move _4) -> [success: bb3, unwind continue];
    }
```

`_0` is the return place, `_1`/`_2` the arguments, `_3.._5` temporaries; each call is a block
terminator naming its successor. In `main`, the `Map` local `_3` needs a destructor, so MIR
contains explicit `drop`s - both on the normal path and on a `cleanup` path that runs if a later
call panics (calls now say `unwind: bb10` instead of `unwind continue`):

```mir
        _3 = HashMap::<&str, u32>::new() -> [return: bb3, unwind continue];
    }

    bb3: {
        _5 = &mut _3;
        _6 = biggest(copy _1, copy _2) -> [return: bb4, unwind: bb10];
    }

    bb4: {
        _4 = HashMap::<&str, u32>::insert(move _5, const "result", move _6) -> [return: bb5, unwind: bb10];
...
    bb8: {
        drop(_3) -> [return: bb9, unwind continue];
    }
...
    bb10 (cleanup): {
        drop(_3) -> [return: bb11, unwind terminate(cleanup)];
    }

    bb11 (cleanup): {
        resume;
    }
```

`_5 = &mut _3` is the auto-borrow for the `insert` method call, made explicit.

## In LLVM IR

`use` itself leaves nothing. The calls resolve to the **full** paths, which you can read back in
the mangled names and the comments rustc emits (main.O0.ll):

```llvm
define dso_local i32 @biggest(i32 %a, i32 %b) unnamed_addr #6 !guid !234 {
start:
; call core::cmp::max::<u32>
  %_3 = call i32 @_RINvNtCsiNekjdl96nZ_4core3cmp3maxmECsfnerkZZtbHL_4main(i32 %a, i32 %b)
; call main::shapes::perimeter
  %_4 = call i32 @_RNvNtCsfnerkZZtbHL_4main6shapes9perimeter(i32 %a, i32 %b)
  %_5.0 = add i32 %_3, %_4
  %_5.1 = icmp ult i32 %_5.0, %_3
  br i1 %_5.1, label %panic, label %bb3
```

Note `std::cmp::max` is really `core::cmp::max` (std re-exports it with `pub use`), and the
local name `max` is gone. The MIR `AddWithOverflow` + `assert` became `add` + `icmp` + `br` to a
panic block. At O2 both calls are inlined and the check is gone:

```llvm
define dso_local noundef i32 @biggest(i32 noundef %a, i32 noundef %b) unnamed_addr #8 !guid !286 {
start:
  %_3 = tail call i32 @llvm.umax.i32(i32 %a, i32 %b)
  %_5 = add i32 %b, %a
  %_4 = shl i32 %_5, 1
  %_0 = add i32 %_4, %_3
  ret i32 %_0
}
```

`max` became `@llvm.umax.i32` and `2 * (w + h)` became `shl ..., 1`. Writing the full paths
instead of `use` would produce identical MIR and IR.

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
