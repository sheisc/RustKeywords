# `!` (not)

Prefix `!x` is **both** logical and bitwise NOT: on `bool` it is logical negation (C's `!`), on
integers it flips every bit (C's `~`; Rust has no `~` operator). It is overloadable through
`std::ops::Not::not(x)` (operand by value, result type `Output`). In the Reference precedence table
the unary operators `-` `!` `*` `&` `&mut` form one level, below method calls, field access, `?` and
function calls, and above `as`; prefix operators have no associativity (`!!b` just nests). So
`!v.is_empty()` is `!(v.is_empty())`. `!` can never overflow or panic. Unlike C, `!` does not
accept integers as truth values: `!5` is `-6` (`!5i32`), not `0`, and `if !n` doesn't compile for an
integer `n`. (`!` is also the never type and the macro-call marker in `println!`; those are unrelated.)

## Syntax and semantics of the example

```rust
use std::hint::black_box;
use std::ops::Not;

#[derive(Clone, Copy)]
pub struct Flags(u8); // a tiny bit set

impl Not for Flags {
    type Output = Flags;
    fn not(self) -> Flags {
        Flags(!self.0) // built-in bitwise `!` on the u8
    }
}

// (each demo fn is #[unsafe(no_mangle)] #[inline(never)])
pub fn not_bool(b: bool) -> bool { !b }
pub fn not_u8(x: u8) -> u8 { !x }
pub fn not_flags(f: Flags) -> Flags { !f }   // overloaded: <Flags as Not>::not(f)

fn main() {
    let b = not_bool(black_box(true));
    let x = not_u8(black_box(0b1010_0000));
    let f = not_flags(black_box(Flags(0x0f)));
    println!("!true = {b}, !0b1010_0000 = {x:#010b}, !Flags(0x0f) = {:#04x}", f.0);
}
```

| Syntax | Meaning |
|---|---|
| `use std::ops::Not;` | bring the trait into scope so we can `impl` it |
| `struct Flags(u8)` | a newtype (one-field tuple struct) around a byte; `derive(Clone, Copy)` makes it copyable |
| `impl Not for Flags { type Output = Flags; fn not(self) .. }` | overload `!` (C++ `operator~`/`operator!`) |
| `!b` on `bool` | logical NOT |
| `!x` on `u8` | bitwise NOT (one's complement) |
| `0b1010_0000`, `0x0f` | binary / hex literals; `_` is a digit separator |
| `{x:#010b}`, `{:#04x}` | format as `0b`-prefixed binary padded to 10 chars / `0x`-prefixed hex |
| `#[unsafe(no_mangle)]`, `#[inline(never)]`, `black_box`, `println!`, `fn main` | see [common boilerplate](../../README.md#common-boilerplate) |

Output of `make run`: `!true = false, !0b1010_0000 = 0b01011111, !Flags(0x0f) = 0xf0`.

## In HIR

HIR (High-level IR) is the source after name resolution and macro expansion; type checking runs
on it, but types live in side tables, so it still looks like untyped Rust. From `main.hir`:

```
fn not_bool(b: bool) -> bool { !b }
...
fn not_u8(x: u8) -> u8 { !x }
...
fn not_flags(f: Flags) -> Flags { !f }
```

The same `!` in all three; the type decides what it means.

## In MIR

MIR has a single `Not` unary rvalue for both meanings - and no assert, because `!` cannot overflow:

```
fn not_bool(_1: bool) -> bool {
    debug b => _1;
    let mut _0: bool;

    bb0: {
        _0 = Not(copy _1);
        return;
    }
}
fn not_u8(_1: u8) -> u8 {
    debug x => _1;
    let mut _0: u8;

    bb0: {
        _0 = Not(copy _1);
        return;
    }
}
```

On `Flags` it is a call terminator to the trait method:

```
        _0 = <Flags as Not>::not(copy _1) -> [return: bb1, unwind continue];
```

## In LLVM IR

LLVM has no "not" instruction either: both meanings become `xor` with all-ones. For `bool` (an
`i1`) all-ones is `true`, for `u8` it is `-1` (`0xff`). Identical at O0 and O2:

```llvm
define dso_local zeroext i1 @not_bool(i1 zeroext %b) unnamed_addr #2 !guid !24 {
start:
  %_0 = xor i1 %b, true
  ret i1 %_0
}
```

```llvm
define dso_local i8 @not_u8(i8 %x) unnamed_addr #2 !guid !26 {
start:
  %_0 = xor i8 %x, -1
  ret i8 %_0
}
```

`zeroext` says a `bool` is passed as a byte that is 0 or 1. The newtype `Flags` is passed as a
bare `i8`; at O0 `!f` is a call to the impl:

```llvm
; call <main::Flags as core::ops::bit::Not>::not
  %_0 = call i8 @_RNvXCsc1TV9056SAo_4mainNtB2_5FlagsNtNtNtCsiNekjdl96nZ_4core3ops3bit3Not3not(i8 %f)
```

At O2 it is inlined into exactly the same instruction as `not_u8` - the wrapper type is free:

```llvm
define dso_local noundef i8 @not_flags(i8 noundef %f) unnamed_addr #3 !guid !20 {
start:
  %_2 = xor i8 %f, -1
  ret i8 %_2
}
```

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
