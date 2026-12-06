# `?` (question mark / try operator)

Postfix `expr?` unwraps a "success" value or returns early from the enclosing function
with the "failure". On `Option<T>`, `Some(v)?` is `v` and `None?` returns `None`; on
`Result<T, E>`, `Ok(v)?` is `v` and `Err(e)?` returns `Err(From::from(e))`, converting the
error type. It is defined by the (still unstable to implement) traits
`std::ops::Try` (`branch`) and `FromResidual` (`from_residual`), so it also works on
`ControlFlow` and `Poll`. The function's return type must accept the residual (you cannot
use `?` on an `Option` in a function returning `i32`). `?` is postfix and binds very
tightly: after method calls, field access, calls and indexing, but before all unary
operators, so `-x?` is `-(x?)` and `a? + b?` is `(a?) + (b?)`. It is like Swift's/C#'s `?.`
only superficially; the closest C/C++ equivalent is a macro `if (!ok) return err;`.

## Syntax and semantics of the example

```rust
pub fn add_opt(a: Option<i32>, b: Option<i32>) -> Option<i32> {
    Some(a? + b?)                       // any None -> return None
}

pub fn checked_half(x: i32) -> Result<i32, u32> {
    let even: Result<i32, u8> = if x % 2 == 0 { Ok(x) } else { Err(1) };
    Ok(even? / 2)                       // Err(e: u8) -> return Err(u32::from(e))
}
```

| Syntax | Meaning |
|---|---|
| `Option<i32>` | enum `Some(i32)` or `None` (a nullable value without a null pointer) |
| `Result<i32, u32>` | enum `Ok(i32)` or `Err(u32)` (value or error, like `std::expected<int, unsigned>`) |
| `a?` | `match Try::branch(a) { Continue(v) => v, Break(r) => return FromResidual::from_residual(r) }` |
| `Some(..)`, `Ok(..)`, `Err(..)` | enum variant constructors (in the prelude, no `Option::` prefix needed) |
| `if c { .. } else { .. }` as a value | `if` is an expression, like C's `c ? a : b` |
| `{s:?}` in `println!` | `Debug` formatting, prints e.g. `Some(5)` |
| `#[unsafe(no_mangle)]`, `#[inline(never)]`, `black_box`, `println!`, `fn main` | see [common boilerplate](../../README.md#common-boilerplate) |

`main` prints `Some(5) None Ok(5) Err(1)`.

## In HIR

HIR shows the desugaring in full: every `?` became a `match` on `branch(..)`, with a
`return from_residual(residual)` in the `Break` arm:

```
    Some(match branch(a) {
                Break {  0: residual } => #[allow(unreachable_code)]
                    return from_residual(residual),
                Continue {  0: val } => #[allow(unreachable_code)]
                    val,
            } +
            match branch(b) {
```

`branch` and `from_residual` are lang items (`Try::branch`, `FromResidual::from_residual`),
printed by their short names.

## In MIR

Each `?` is a call to `<.. as Try>::branch`, a `switchInt` on the discriminant of the
returned `ControlFlow`, and in the `Break` arm a call to `from_residual` that writes the
return place `_0` and jumps straight to the `return` block `bb9` (the early return):

```
    bb0: {
        _4 = <Option<i32> as Try>::branch(copy _1) -> [return: bb1, unwind continue];
    }

    bb1: {
        _5 = discriminant(_4);
        switchInt(move _5) -> [0: bb3, 1: bb4, otherwise: bb2];
    }
...
    bb3: {
        _6 = copy ((_4 as Continue).0: i32);
        _7 = <Option<i32> as Try>::branch(copy _2) -> [return: bb5, unwind continue];
    }

    bb4: {
        _0 = <Option<i32> as FromResidual<Option<!>>>::from_residual(const Option::<!>::None) -> [return: bb9, unwind continue];
    }
```

The residual types use `!` (never): `Option<!>` can only be `None`, `Result<!, u8>` only
`Err(u8)`. For `Result`, the error conversion is inside `from_residual` (`u8` -> `u32` via
`From`):

```
    bb9: {
        _13 = copy ((_10 as Break).0: std::result::Result<!, u8>);
        _0 = <Result<i32, u32> as FromResidual<Result<!, u8>>>::from_residual(copy _13) -> [return: bb12, unwind continue];
    }
```

## In LLVM IR

At O0 `?` really is a function call plus a branch on the discriminant:

```llvm
; call <core::option::Option<i32> as core::ops::try_trait::Try>::branch
  %0 = call { i32, i32 } @_RNvXsJ_NtCsiNekjdl96nZ_4core6optionINtB5_6OptionlENtNtNtB7_3ops9try_trait3Try6branchCskS6dLgLv1bj_4main(i32 %a.0, i32 %a.1)
...
  %_5 = zext i32 %4 to i64
  %7 = trunc nuw i64 %_5 to i1
  br i1 %7, label %bb4, label %bb3
```

At O2 everything is inlined and the early returns disappear into branch-free code. An
`Option<i32>` is passed as two `i32`s (discriminant, payload); the result is `Some` only if
both discriminants are 1 (`and`), and the payload is chosen with `select`:

```llvm
define dso_local { i32, i32 } @add_opt(i32 noundef range(i32 0, 2) %0, i32 %1, i32 noundef range(i32 0, 2) %2, i32 %3) unnamed_addr #3 !guid !40 {
start:
  %4 = and i32 %2, %0
  %or.cond.not.not = icmp eq i32 %4, 0
  %_3 = add i32 %3, %1
  %_0.sroa.4.1 = select i1 %or.cond.not.not, i32 undef, i32 %_3
```

`checked_half` likewise becomes: discriminant = `x & 1` (odd -> `Err`), payload =
`select(odd, 1, x >> 1)`; the `u8` -> `u32` conversion is free:

```llvm
  %0 = trunc i32 %x to i1
  %_4 = ashr exact i32 %x, 1
  %_0.sroa.3.0 = select i1 %0, i32 1, i32 %_4
  %_0.sroa.0.0 = and i32 %x, 1
```

So `?` is zero-cost error propagation: no exceptions, no unwinding tables, just ordinary
values and (here, not even) branches.

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
