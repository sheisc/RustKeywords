# `type`

`type Name = Existing;` declares a type **alias**: another name for the same type, like C `typedef`
or C++ `using Name = Existing;`. It is not a new type (for a distinct type use a newtype struct,
`struct Meters(u32);`). Aliases may be generic (`type Result<T> = std::result::Result<T, MyError>;`).
Inside traits, `type Item;` declares an associated type, which each `impl` defines with
`type Item = ...;`.

## Syntax and semantics of the example

```rust
use std::hint::black_box;

type Meters = u32;                  // alias item: Meters == u32

#[unsafe(no_mangle)]
#[inline(never)]
fn double(m: Meters) -> Meters {    // exactly fn double(m: u32) -> u32
    m * 2                           // tail expression; `2` is inferred as u32
}

fn main() {
    let plain: u32 = black_box(21); // explicit type annotation `: u32`
    let d = double(plain);          // u32 accepted where Meters is expected
    println!("double(21) = {d}");   // inline format argument
}
```

| Syntax | Meaning |
|---|---|
| `type Meters = u32;` | Item declaring the alias; usable anywhere a type is expected. |
| `let plain: u32 = ...;` | Binding with an explicit type annotation (otherwise inferred). |
| `m * 2` | Integer literals take their type from context, so `2` is `u32`. Overflow panics in debug builds, wraps in release. |
| `double(plain)` | Compiles because `Meters` and `u32` are the same type; a newtype would be rejected. |
| `#[unsafe(no_mangle)]`, `#[inline(never)]`, `black_box`, `println!` | Shared boilerplate, see [../README.md#common-boilerplate](../README.md#common-boilerplate). |

## In HIR

HIR (High-level IR, `main.hir`) is the program after name resolution and desugaring. Type checking
runs on HIR, but its results are kept in side tables, so HIR still looks untyped. A `type` alias is still there:

```
type Meters = u32;

#[attr = NoMangle]
#[attr = Inline(Never)]
fn double(m: Meters) -> Meters { m * 2 }

fn main() {
    let plain: u32 = black_box(21);
    let d = double(plain); // a plain u32 is accepted: same type
```

HIR keeps items and the paths as written: `Meters` is resolved to the alias item, but it is not
replaced by `u32` in the text. Because the alias is not a new type, the type checker accepts
`double(plain)` with a `u32` argument. Aliases are expanded during type checking, so the difference
shows up only in the next stage: `Meters` is still present in `main.hir` but gone from `main.mir`.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) Aliases are expanded during type
checking, so MIR already says `u32`; `Meters` does not occur in `main.mir`:

```
fn double(_1: u32) -> u32 {
    debug m => _1;
    let mut _0: u32;
    let mut _2: (u32, bool);

    bb0: {
        _2 = MulWithOverflow(copy _1, const 2_u32);
        assert(!move (_2.1: bool), "attempt to compute `{} * {}`, which would overflow", copy _1, const 2_u32) -> [success: bb1, unwind continue];
    }

    bb1: {
        _0 = move (_2.0: u32);
        return;
    }
}
```

`_0` is the return place, `_1` the argument `m`, `_2` the `(value, overflowed)` temporary. The literal
is `const 2_u32` (its inferred type is spelled out). The checked multiply is the `assert` terminator.
In `main`, the call passes the plain `u32` local without any conversion:

```
    bb1: {
        _2 = double(copy _1) -> [return: bb2, unwind continue];
    }
```

## In LLVM IR

Nothing of the alias remains (`grep -c Meters *.ll` gives 0). The MIR `assert` becomes an overflow
intrinsic and a `br` to a panic call at O0:

```llvm
define dso_local i32 @double(i32 %m) unnamed_addr #2 !guid !21 {
start:
  %0 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %m, i32 2)
  %_2.0 = extractvalue { i32, i1 } %0, 0
  %_2.1 = extractvalue { i32, i1 } %0, 1
  br i1 %_2.1, label %panic, label %bb1
```

O2 (no overflow checks; multiply by 2 becomes a shift):

```llvm
define dso_local noundef range(i32 0, -1) i32 @double(i32 noundef %m) unnamed_addr #3 !guid !18 {
start:
  %_0 = shl i32 %m, 1
  ret i32 %_0
}
```

(`range(i32 0, -1)` = result is never 0xFFFFFFFF, since `x << 1` is always even.)

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
