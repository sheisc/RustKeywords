# `<<` (left shift)

`a << n` shifts the bits of the integer `a` left by `n` places; bits shifted out are lost and
zeros come in on the right, so for in-range results it multiplies by 2ⁿ. In the [precedence table](https://doc.rust-lang.org/reference/expressions.html#expression-precedence)
`<<` and `>>` bind looser than `+`/`-` and tighter than `&`, `^`, `|` and the comparisons;
they are left-associative. A shift amount `n >= ` the bit width of `a` is an *overflow*:
debug builds panic ("attempt to shift left ... which would overflow"), release builds mask
the amount to `n & (bits - 1)`. It is never undefined behaviour, unlike in C. Overloadable via
[`std::ops::Shl<Rhs>`](https://doc.rust-lang.org/std/ops/trait.Shl.html); `a <<= n` uses `ShlAssign`.

## Syntax and semantics of the example

```rust
use std::ops::Shl;

pub fn shl_u32(a: u32, n: u32) -> u32 {
    a << n                                     // n >= 32: panic (debug) / masked (release)
}

#[derive(Clone, Copy, Debug)]
pub struct Bits(u8);

impl Shl<u32> for Bits {                      // generic Rhs: shift a Bits by a u32
    type Output = Bits;
    fn shl(self, n: u32) -> Bits {
        Bits(self.0.wrapping_shl(n))           // explicit masking, never panics
    }
}

pub fn shl_bits(a: Bits, n: u32) -> Bits { a << n }   // = Shl::shl(a, n)

// main: shl_u32(1, 4) = 16; shl_u32(1, 33) = 2 with `make run` (release)
```

| Syntax | Meaning |
|---|---|
| `a << n` | left shift; unlike `+`, the operands may have *different* integer types (`u32 << u8` is fine) |
| `1 << 33` | in C, shifting by >= the width is undefined behaviour; in Rust a debug panic or a defined mask |
| `wrapping_shl(n)` | the explicit "mask the amount" variant; `checked_shl` returns `None` instead |
| `struct Bits(u8)`, `#[derive(...)]` | tuple struct; `Copy` = passed by value, `Debug` = `{b:?}` |
| `impl Shl<u32> for Bits` | overload `<<` for `Bits << u32`, like C++ `operator<<` (but not used for streams) |
| `#[unsafe(no_mangle)]`, `#[inline(never)]`, `black_box`, `println!`, `fn main` | see [common boilerplate](../../README.md#common-boilerplate) |

`make run` uses the release binary, so `1 << 33` prints `2` (`33 & 31 = 1`); `cargo run` (debug)
would panic at that line instead.

## In HIR

HIR still has the operator unchanged, for both the primitive and the user type:

```
    a << n // bits shifted out are lost; zeros come in on the right
...
fn shl_bits(a: Bits, n: u32) -> Bits { a << n }
```

## In MIR

The (debug) MIR inserts the overflow check before the shift: `Lt(n, 32)` and an `assert`
terminator that panics with the overflow message, then the primitive `Shl` rvalue:

```
fn shl_u32(_1: u32, _2: u32) -> u32 {
    debug a => _1;
    debug n => _2;
    let mut _0: u32;
    let mut _3: bool;

    bb0: {
        _3 = Lt(copy _2, const 32_u32);
        assert(move _3, "attempt to shift left by `{}`, which would overflow", copy _2) -> [success: bb1, unwind continue];
    }

    bb1: {
        _0 = Shl(copy _1, copy _2);
        return;
    }
}
```

For `Bits` the operator is a trait call, `<Bits as Shl<u32>>::shl` - note the `Rhs` type
parameter in the path:

```
fn shl_bits(_1: Bits, _2: u32) -> Bits {
    debug a => _1;
    debug n => _2;
    let mut _0: Bits;

    bb0: {
        _0 = <Bits as Shl<u32>>::shl(copy _1, copy _2) -> [return: bb1, unwind continue];
    }

    bb1: {
        return;
    }
}
```

## In LLVM IR

At O0 the assert becomes `icmp ult` + `br` to a `panic_const_shl_overflow` call. Even on the
checked path rustc still emits `and i32 %n, 31`, because LLVM's `shl` with an amount >= 32 is
poison; Rust's semantics are defined, LLVM's are not:

```llvm
define dso_local i32 @shl_u32(i32 %a, i32 %n) unnamed_addr #2 !guid !32 {
start:
  %_3 = icmp ult i32 %n, 32
  br i1 %_3, label %bb1, label %panic

bb1:                                              ; preds = %start
  %0 = and i32 %n, 31
  %_0 = shl i32 %a, %0
  ret i32 %_0

panic:                                            ; preds = %start
; call core::panicking::panic_const::panic_const_shl_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_shl_overflow(ptr align 8 @alloc_1817a389837195d82a4b991a8a502526) #11
  unreachable
}
```

At O2 (no overflow checks) only the mask remains - this is the "masked in release" rule:

```llvm
define dso_local noundef i32 @shl_u32(i32 noundef %a, i32 noundef %n) unnamed_addr #3 !guid !28 {
start:
  %0 = and i32 %n, 31
  %_0 = shl i32 %a, %0
  ret i32 %_0
}
```

The `Bits` impl (with `wrapping_shl` masking to `n & 7`) is inlined into `shl_bits`; the `u32`
amount is truncated to `i8` first:

```llvm
define dso_local noundef i8 @shl_bits(i8 noundef %a, i32 noundef %n) unnamed_addr #3 !guid !27 {
start:
  %0 = trunc i32 %n to i8
  %1 = and i8 %0, 7
  %_3 = shl i8 %a, %1
  ret i8 %_3
}
```

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
