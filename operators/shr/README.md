# `>>` (right shift)

`a >> n` shifts the bits of the integer `a` right by `n` places. For **signed** integers it is
an *arithmetic* shift (copies of the sign bit come in on the left, so `-16 >> 2 == -4`,
rounding toward negative infinity); for **unsigned** integers it is a *logical* shift (zeros
come in). In the [precedence table](https://doc.rust-lang.org/reference/expressions.html#expression-precedence) `<<`/`>>` bind looser than `+`/`-` and tighter than `&`, `^`, `|` and the
comparisons; left-associative. A shift amount `n >=` the bit width panics in debug builds and
is masked to `n & (bits - 1)` in release. Overloadable via
[`std::ops::Shr<Rhs>`](https://doc.rust-lang.org/std/ops/trait.Shr.html); `a >>= n` uses `ShrAssign`.

## Syntax and semantics of the example

```rust
use std::ops::Shr;

pub fn shr_i32(a: i32, n: u32) -> i32 { a >> n }   // arithmetic: -16 >> 2 = -4
pub fn shr_u32(a: u32, n: u32) -> u32 { a >> n }   // logical: 0xFFFFFFF0 >> 2 = 0x3ffffffc

#[derive(Clone, Copy, Debug)]
pub struct Bits(u8);

impl Shr<u32> for Bits {
    type Output = Bits;
    fn shr(self, n: u32) -> Bits { Bits(self.0.wrapping_shr(n)) }
}

pub fn shr_bits(a: Bits, n: u32) -> Bits { a >> n }  // = Shr::shr(a, n)
```

| Syntax | Meaning |
|---|---|
| `a >> n` on `i32` | arithmetic shift. In C, right-shifting a negative value was implementation-defined until C++20/C23; Rust guarantees it |
| `a >> n` on `u32` | logical shift, same as C on `unsigned` |
| `n: u32` | the amount's type is independent of `a`'s type |
| `wrapping_shr(n)` | masks the amount instead of panicking |
| `struct Bits(u8)`, `impl Shr<u32> for Bits` | tuple struct with an overloaded `>>` (like C++ `operator>>`) |
| `#[unsafe(no_mangle)]`, `#[inline(never)]`, `black_box`, `println!`, `fn main` | see [common boilerplate](../../README.md#common-boilerplate) |

To get a logical shift of a signed value, cast: `((a as u32) >> n) as i32`.

## In HIR

Same operator for both signednesses; the type decides later:

```
    a >> n // signed: copies of the sign bit come in on the left (LLVM `ashr`)
...
    a >> n // unsigned: zeros come in on the left (LLVM `lshr`)
...
fn shr_bits(a: Bits, n: u32) -> Bits { a >> n }
```

## In MIR

MIR still doesn't distinguish signed from unsigned: both functions are the identical
`Lt` + `assert` (debug overflow check) + `Shr` rvalue; only the local types differ:

```
fn shr_i32(_1: i32, _2: u32) -> i32 {
    debug a => _1;
    debug n => _2;
    let mut _0: i32;
    let mut _3: bool;

    bb0: {
        _3 = Lt(copy _2, const 32_u32);
        assert(move _3, "attempt to shift right by `{}`, which would overflow", copy _2) -> [success: bb1, unwind continue];
    }

    bb1: {
        _0 = Shr(copy _1, copy _2);
        return;
    }
}
```

The user type calls the trait method:

```
fn shr_bits(_1: Bits, _2: u32) -> Bits {
    debug a => _1;
    debug n => _2;
    let mut _0: Bits;

    bb0: {
        _0 = <Bits as Shr<u32>>::shr(copy _1, copy _2) -> [return: bb1, unwind continue];
    }

    bb1: {
        return;
    }
}
```

## In LLVM IR

LLVM is where signedness turns into different instructions: `ashr` for `i32`, `lshr` for `u32`
(LLVM integers have no sign; the instruction carries it). At O0 both keep the check and
the `and 31` mask (an LLVM shift by >= 32 would be poison):

```llvm
define dso_local i32 @shr_i32(i32 %a, i32 %n) unnamed_addr #2 !guid !35 {
start:
  %_3 = icmp ult i32 %n, 32
  br i1 %_3, label %bb1, label %panic

bb1:                                              ; preds = %start
  %0 = and i32 %n, 31
  %_0 = ashr i32 %a, %0
  ret i32 %_0

panic:                                            ; preds = %start
; call core::panicking::panic_const::panic_const_shr_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_shr_overflow(ptr align 8 @alloc_9019da78d8b73a6ff9f6d43bc7bee5a1) #11
  unreachable
}
```

At O2:

```llvm
define dso_local noundef i32 @shr_i32(i32 noundef %a, i32 noundef %n) unnamed_addr #3 !guid !28 {
start:
  %0 = and i32 %n, 31
  %_0 = ashr i32 %a, %0
  ret i32 %_0
}
```

```llvm
define dso_local noundef i32 @shr_u32(i32 noundef %a, i32 noundef %n) unnamed_addr #3 !guid !29 {
start:
  %0 = and i32 %n, 31
  %_0 = lshr i32 %a, %0
  ret i32 %_0
}
```

and the inlined `Bits` impl is a logical shift of an `i8`:

```llvm
define dso_local noundef i8 @shr_bits(i8 noundef %a, i32 noundef %n) unnamed_addr #3 !guid !27 {
start:
  %0 = trunc i32 %n to i8
  %1 = and i8 %0, 7
  %_3 = lshr i8 %a, %1
  ret i8 %_3
}
```

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
