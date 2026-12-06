# `*=` (compound assignment: multiplication)

`place *= value` performs multiplication in place: for primitive operands it evaluates `value`
first, then the place (for an overloaded `*=`, the place first), computes `place * value` and stores the result back. Unlike the expansion
`place = place * value`, the place expression is evaluated only **once** (so `v[f()] *= x`
calls `f` once and bounds-checks once). Like `=`, it has type `()`, the lowest binary
precedence in the Reference's precedence table (with `=` and the other compound
assignments), and is right-associative. It is overloadable through
`std::ops::MulAssign` (`fn mul_assign(&mut self, rhs: Rhs)`), which is independent of `Mul`:
implementing `Mul` does not give you `*=`. On primitive integers the result is
overflow-checked in debug builds (panic) and wraps in release builds, exactly like `*`.

## Syntax and semantics of the example

```rust
pub fn bump_at(v: &mut [i32], i: usize, x: i32) {
    v[i] *= x;                    // built-in: one bounds check, one overflow check
}

#[derive(Debug, Clone, Copy)]
pub struct Meters(pub i32);

impl MulAssign for Meters {
    fn mul_assign(&mut self, rhs: Meters) {
        self.0 *= rhs.0;          // built-in *= on the i32 field
    }
}

pub fn bump_meters(a: &mut Meters, b: Meters) {
    *a *= b;                      // <Meters as MulAssign>::mul_assign(a, b)
}

fn main() {
    let mut v = [10, 20, 30];
    bump_at(&mut v, black_box(1), black_box(3));
    let mut m = Meters(7);
    bump_meters(&mut m, black_box(Meters(2)));
    println!("v = {v:?}, m = {m:?}");
}
```

| Syntax | Meaning |
|---|---|
| `&mut [i32]` | mutable slice: a (pointer, length) pair, like C++20 `std::span<int>` |
| `v[i] *= x` | compound assignment on the indexed place; `v[i]` is bounds-checked (panics if `i >= len`) |
| `usize` | pointer-sized unsigned integer, the index type (like `size_t`) |
| `pub struct Meters(pub i32);` | tuple struct with one public field `.0` (a "newtype") |
| `#[derive(Debug, Clone, Copy)]` | generate `{:?}` formatting and make `Meters` copyable like an `int` |
| `impl MulAssign for Meters` | overload `*=`; `&mut self` is the left operand (like C++ `T& operator*=(const T&)`, but returns `()`) |
| `*a *= b` | `*=` on the place `*a`; the compiler passes `&mut *a` to `mul_assign` |
| `[10, 20, 30]` / `{v:?}` | array literal `[i32; 3]`, coerced to `&mut [i32]` at the call; `:?` = Debug format |
| `#[unsafe(no_mangle)]`, `#[inline(never)]`, `black_box`, `println!` | see [common boilerplate](../../README.md#common-boilerplate) |

C/C++ comparison: in C, signed overflow in `a *= b` is undefined behaviour and `a *= b` is
an expression yielding the new value; in Rust it is a defined panic (debug) or two's
complement wrap (release), and the expression is `()`.

## In HIR

HIR (High-level IR) is the program after name resolution and desugaring. Compound
assignment is **not** desugared to `a = a * b`; it stays as a compound-assignment node
for both the built-in and the overloaded case (the choice between them is made during type
checking, so it is not visible in the printout):

```
fn bump_at(v: &'_ mut [i32], i: usize, x: i32) { v[i] *= x; }
...
    fn mul_assign(&mut self, rhs: Meters) { self.0 *= rhs.0; }
...
fn bump_meters(a: &'_ mut Meters, b: Meters) { *a *= b; }
```

## In MIR

On `i32` (here through a slice index) MIR has one `Lt`/`assert` bounds check, then
`MulWithOverflow` + `assert`, and stores into the same place `(*_1)[_2]` - the place
is computed once, the index checked once:

```
    bb0: {
        _4 = &raw const (fake) (*_1);
        _5 = PtrMetadata(move _4);
        _6 = Lt(copy _2, copy _5);
        assert(move _6, "index out of bounds: the length is {} but the index is {}", move _5, copy _2) -> [success: bb1, unwind continue];
    }

    bb1: {
        _7 = MulWithOverflow(copy (*_1)[_2], copy _3);
        assert(!move (_7.1: bool), "attempt to compute `{} * {}`, which would overflow", copy (*_1)[_2], copy _3) -> [success: bb2, unwind continue];
    }

    bb2: {
        (*_1)[_2] = move (_7.0: i32);
        return;
    }
}
```

On `Meters`, `*=` is now an ordinary function call to the trait method, receiving the
`&mut Meters` (`copy _1`) and the right operand by value:

```
    bb0: {
        _3 = <Meters as MulAssign>::mul_assign(copy _1, copy _2) -> [return: bb1, unwind continue];
    }
```

The impl body `mul_assign` is the same `MulWithOverflow` + `assert` on the field place
`((*_1).0: i32)` as in `bump_at`.

## In LLVM IR

**O0**: the bounds check is `icmp ult` + `br` to `panic_bounds_check`; the overflow check is
the `llvm.smul.with.overflow.i32` intrinsic, whose `i1` flag branches to the panic:

```llvm
bb1:                                              ; preds = %start
  %0 = getelementptr inbounds nuw i32, ptr %v.0, i64 %i
  %1 = load i32, ptr %0, align 4
  %2 = call { i32, i1 } @llvm.smul.with.overflow.i32(i32 %1, i32 %x)
  %_7.0 = extractvalue { i32, i1 } %2, 0
  %_7.1 = extractvalue { i32, i1 } %2, 1
  br i1 %_7.1, label %panic1, label %bb2
```

The `panic1` block calls `panic_const_mul_overflow`.

The user type's `*=` is a real call to the (mangled) trait impl:

```llvm
define dso_local void @bump_meters(ptr align 4 %a, i32 %b) unnamed_addr #2 !guid !38 {
start:
; call <main::Meters as core::ops::arith::MulAssign>::mul_assign
  call void @_RNvXCs1voUDPdHmzu_4mainNtB2_6MetersNtNtNtCsiNekjdl96nZ_4core3ops5arith9MulAssign10mul_assign(ptr align 4 %a, i32 %b)
  ret void
}
```

**O2** (release, overflow checks off): the arithmetic becomes a plain wrapping `mul i32`
between one `load` and one `store` of the same `getelementptr` address; only the bounds
check remains:

```llvm
start:
  %_5 = icmp ult i64 %i, %v.1
  br i1 %_5, label %bb1, label %panic

bb1:                                              ; preds = %start
  %0 = getelementptr inbounds nuw [4 x i8], ptr %v.0, i64 %i
  %1 = load i32, ptr %0, align 4, !noundef !16
  %2 = mul i32 %1, %x
  store i32 %2, ptr %0, align 4
  ret void
```

The trait impl is inlined: `bump_meters` is the identical load / `mul` / store sequence -
the overloaded `*=` costs nothing over the built-in one:

```llvm
define dso_local void @bump_meters(ptr noalias nofree noundef align 4 captures(none) dereferenceable(4) %a, i32 noundef %b) unnamed_addr #3 !guid !41 {
start:
  %0 = load i32, ptr %a, align 4, !noundef !16
  %1 = mul i32 %0, %b
  store i32 %1, ptr %a, align 4
  ret void
}
```

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
