# `crate`

`crate` is a path keyword that names the root module of the current crate (the compilation unit:
one binary or library, rooted at `src/main.rs` here), so `crate::a::b` is an absolute path that
means the same thing from any module, however deeply nested (compare `self::` = current module,
`super::` = parent; in C++ terms it is like a leading `::` but scoped to your own crate). The same
keyword appears in the visibility `pub(crate)` (visible anywhere inside this crate, but not to
other crates) and in `$crate` inside `macro_rules!`. It only affects name resolution.

## Syntax and semantics of the example

```rust
pub(crate) const SCALE: u32 = 100;
mod deep {
    pub mod deeper {
        #[unsafe(no_mangle)]
        #[inline(never)]
        pub fn scaled(x: u32) -> u32 {
            x * crate::SCALE + crate::helpers::offset()
        }
    }
}
mod helpers {
    pub fn offset() -> u32 { 7 }
}
fn main() {
    let x = std::hint::black_box(3);
    println!("{}", crate::deep::deeper::scaled(x));
}
```

| Syntax | Meaning |
|---|---|
| `pub(crate) const SCALE: u32 = 100;` | Compile-time constant (type annotation mandatory), like `constexpr`; inlined at each use, it has no address of its own. Visible crate-wide. |
| `mod deep { pub mod deeper { .. } }` | Nested modules; `deeper` must be `pub` for `main` to reach into it from outside `deep`. |
| `pub fn scaled(x: u32) -> u32` | Function, `u32` parameter and return type. |
| `crate::SCALE`, `crate::helpers::offset()` | Absolute paths from the crate root. A plain `helpers::offset()` would fail here: relative paths start at the *current* module `deep::deeper`. |
| `x * .. + ..()` (no `;`) | Tail expression = return value; arithmetic is overflow-checked at O0. |
| `{ 7 }` | Function body that is just a tail expression. |
| `crate::deep::deeper::scaled(x)` | `crate::` also works in the root module itself; every step of the path (`deeper`, `scaled`) is `pub`, so `main` may name it. |
| `"{}"` | Format the argument with `Display`; prints `307`. |

`helpers` itself is private, but private items are visible to the module that contains them and
all its descendants, so `deep::deeper` (a descendant of the root) may use it.

Shared boilerplate (see [../README.md#common-boilerplate](../README.md#common-boilerplate)):
`#[unsafe(no_mangle)]` keeps the symbol name `scaled`; `#[inline(never)]` keeps it a separate
function; `std::hint::black_box` hides values from the optimizer; `println!` prints a formatted line.

## In HIR

HIR (High-level IR) is the crate after macro expansion, name resolution and desugaring; type
checking runs on it, but the inferred types live in side tables, so `main.hir` still looks like
untyped Rust source. `crate::` paths are printed exactly as in the source; the nested modules and
the `const` item are kept:

```hir
const SCALE: u32 = 100;

mod deep {
    mod deeper {
        ...
        fn scaled(x: u32)
            ->
                u32 {
            ...
            x * crate::SCALE + crate::helpers::offset()
        }
    }
}
...
                super let args = (&crate::deep::deeper::scaled(x),);
```

Name resolution has already bound each path to its item, but HIR keeps the user's spelling. The
top also shows the implicit `extern crate std;` and `use std::prelude::rust_2024::*;`, and
`println!` expanded into `format_arguments::new(...)`. In MIR, below, the paths are printed
relative to the crate root without the `crate::` prefix.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) Paths are already resolved:
`crate::helpers::offset` prints as `helpers::offset`, and the constant is kept symbolically as
`const SCALE` (it has its own MIR body, evaluated at compile time):

```mir
const SCALE: u32 = const 100_u32;

fn scaled(_1: u32) -> u32 {
    debug x => _1;
    let mut _0: u32;
    let mut _2: u32;
    let mut _3: (u32, bool);
    let mut _4: u32;
    let mut _5: (u32, bool);

    bb0: {
        _3 = MulWithOverflow(copy _1, const SCALE);
        assert(!move (_3.1: bool), "attempt to compute `{} * {}`, which would overflow", copy _1, const SCALE) -> [success: bb1, unwind continue];
    }

    bb1: {
        _2 = move (_3.0: u32);
        _4 = helpers::offset() -> [return: bb2, unwind continue];
    }

    bb2: {
        _5 = AddWithOverflow(copy _2, copy _4);
        assert(!move (_5.1: bool), "attempt to compute `{} + {}`, which would overflow", move _2, move _4) -> [success: bb3, unwind continue];
    }

    bb3: {
        _0 = move (_5.0: u32);
        return;
    }
}
```

`_0` is the return place, `_1` the argument `x` (`debug x => _1`), `_2.._5` temporaries. Each
checked operation is a `...WithOverflow` producing `(value, overflowed)` followed by an `assert`
terminator (continue on success, panic otherwise); `copy` reads a `Copy` value, `move` consumes a
temporary. The call to `offset` is a terminator with a `return:` successor. And `main`:

```mir
        _6 = scaled(copy _1) -> [return: bb2, unwind continue];
```

## In LLVM IR

`crate::` produces nothing. `const SCALE` is not a global either - it is folded into the
instruction as the literal `100`, and `crate::helpers::offset` is a call to the function's mangled
name (`main` is the crate name in the symbol). Each MIR `assert` became a `br` to a panic block:

```llvm
define dso_local i32 @scaled(i32 %x) unnamed_addr #2 !guid !22 {
start:
  %0 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %x, i32 100)
  %_3.0 = extractvalue { i32, i1 } %0, 0
  %_3.1 = extractvalue { i32, i1 } %0, 1
  br i1 %_3.1, label %panic, label %bb1
...
; call main::helpers::offset
  %_4 = call i32 @_RNvNtCs5Ltv3FuYJ5K_4main7helpers6offset()
  %_5.0 = add i32 %_3.0, %_4
  %_5.1 = icmp ult i32 %_5.0, %_3.0
  br i1 %_5.1, label %panic1, label %bb3
```

At O2 (release: no overflow checks) the call is inlined and only the arithmetic remains:

```llvm
define dso_local noundef i32 @scaled(i32 noundef %x) unnamed_addr #3 !guid !18 {
start:
  %_2 = mul i32 %x, 100
  %_0 = add i32 %_2, 7
  ret i32 %_0
}
```

The `pub(crate)` on `SCALE` likewise has no footprint in MIR or IR.

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
