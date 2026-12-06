# `/=` (compound assignment: division)

`place /= value` replaces `place` with `place / value` in place; the place expression is
evaluated only once. On integers the result is the quotient truncated toward zero: `-17 / 5 == -3`. Integer `/` and `/=` panic
in **every** build (debug and release) when the divisor is zero, and for signed types also
for `MIN / -1` (the result `-MIN` does not fit); there is no wrapping mode for these
checks. Floats follow IEEE 754 and never panic. Like `=`, `/=` has type `()`, the
lowest binary precedence in the Reference's precedence table (shared with `=` and the
other compound assignments), and is right-associative. It is overloadable through
`std::ops::DivAssign` (`fn div_assign(&mut self, rhs: Rhs)`), independent of `Div`.

## Syntax and semantics of the example

```rust
pub fn div_assign_int(x: &mut i32, y: i32) {
    *x /= y;                        // built-in: checks y == 0 and (x == MIN && y == -1)
}

#[derive(Debug, Clone, Copy)]
pub struct Meters(pub i32);

impl DivAssign for Meters {
    fn div_assign(&mut self, rhs: Meters) {
        self.0 /= rhs.0;            // built-in /= on the i32 field
    }
}

pub fn div_assign_meters(a: &mut Meters, b: Meters) {
    *a /= b;                        // <Meters as DivAssign>::div_assign(a, b)
}

fn main() {
    let mut x = -17;
    div_assign_int(&mut x, black_box(5));
    let mut m = Meters(17);
    div_assign_meters(&mut m, black_box(Meters(5)));
    println!("x = {x}, m = {m:?}");
}
```

| Syntax | Meaning |
|---|---|
| `*x /= y` | compound assignment on the place `*x` (explicit deref, unlike a C++ `int&`) |
| `&mut i32` | exclusive, writable reference |
| `pub struct Meters(pub i32);` | tuple struct ("newtype") with one public field `.0` |
| `#[derive(Debug, Clone, Copy)]` | generate `{:?}` formatting; make `Meters` copyable like an `int` |
| `impl DivAssign for Meters` | overload `/=`; `&mut self` is the left operand (like C++ `T& operator/=(const T&)`, but returns `()`) |
| `#[unsafe(no_mangle)]`, `#[inline(never)]`, `black_box`, `println!` | see [common boilerplate](../../README.md#common-boilerplate) |

C/C++ comparison: same truncating semantics as C99, but `x /= 0` and `INT_MIN /= -1`,
which are undefined behaviour in C (often a SIGFPE trap), are a defined panic in Rust.

## In HIR

HIR (High-level IR) is the program after name resolution and desugaring. `/=` is not
expanded to `x = x / y`; built-in and overloaded uses look the same:

```
fn div_assign_int(x: &'_ mut i32, y: i32) { *x /= y; }
...
    fn div_assign(&mut self, rhs: Meters) { self.0 /= rhs.0; }
...
fn div_assign_meters(a: &'_ mut Meters, b: Meters) { *a /= b; }
```

## In MIR

For `i32`, MIR guards the plain `Div` with two `assert`s: divisor zero, then the
`MIN / -1` overflow (`BitAnd` of two `Eq`s). Note there is no `DivWithOverflow`:
these asserts are emitted even with overflow checks off:

```
    bb0: {
        _3 = Eq(copy _2, const 0_i32);
        assert(!move _3, "attempt to divide `{}` by zero", copy (*_1)) -> [success: bb1, unwind continue];
    }

    bb1: {
        _4 = Eq(copy _2, const -1_i32);
        _5 = Eq(copy (*_1), const i32::MIN);
        _6 = BitAnd(move _4, move _5);
        assert(!move _6, "attempt to compute `{} / {}`, which would overflow", copy (*_1), copy _2) -> [success: bb2, unwind continue];
    }

    bb2: {
        (*_1) = Div(copy (*_1), copy _2);
        return;
    }
}
```

The place `(*_1)` is read and written in place. For `Meters`, `/=` is a trait method call:

```
        _3 = <Meters as DivAssign>::div_assign(copy _1, copy _2) -> [return: bb1, unwind continue];
```

## In LLVM IR

**O0**: the asserts become `icmp eq` + `br` to panic blocks; `-2147483648` is `i32::MIN`:

```llvm
define dso_local void @div_assign_int(ptr align 4 %x, i32 %y) unnamed_addr #2 !guid !30 {
start:
  %_3 = icmp eq i32 %y, 0
  br i1 %_3, label %panic, label %bb1

bb1:                                              ; preds = %start
  %_4 = icmp eq i32 %y, -1
  %0 = load i32, ptr %x, align 4
  %_5 = icmp eq i32 %0, -2147483648
  %_6 = and i1 %_4, %_5
  br i1 %_6, label %panic1, label %bb2
```

```llvm
panic:                                            ; preds = %start
; call core::panicking::panic_const::panic_const_div_by_zero
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const23panic_const_div_by_zero(ptr align 8 @alloc_9019da78d8b73a6ff9f6d43bc7bee5a1) #7
  unreachable
```

```llvm
bb2:                                              ; preds = %bb1
  %1 = load i32, ptr %x, align 4
  %2 = sdiv i32 %1, %y
  store i32 %2, ptr %x, align 4
  ret void
```

The user type calls the trait impl:

```llvm
; call <main::Meters as core::ops::arith::DivAssign>::div_assign
  call void @_RNvXCsj0I6EXAk8mx_4mainNtB2_6MetersNtNtNtCsiNekjdl96nZ_4core3ops5arith9DivAssign10div_assign(ptr align 4 %a, i32 %b)
```

**O2**: unlike `+`/`-`/`*`, the checks are still there in the release build (LLVM's
`sdiv` is undefined behaviour for those inputs, so Rust must branch around it). The O2
`div_assign_int` keeps the same `icmp`/`and`/`br` structure; only the second `load` is gone (`%0` is
reused). With the trait impl inlined, `div_assign_meters` is identical, down to:

```llvm
bb2:                                              ; preds = %bb1
  %1 = sdiv i32 %0, %b
  store i32 %1, ptr %a, align 4
  ret void
```

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
