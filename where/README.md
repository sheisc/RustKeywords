# `where`

A `where` clause lists constraints on generic parameters (or on any type, e.g. `where Vec<T>: Debug`)
after the signature, instead of inline in `<...>`. It is used on functions, impls, traits, structs and
enums. `fn f<T>(x: T) where T: Copy` means exactly the same as `fn f<T: Copy>(x: T)`; it only improves
readability and allows bounds that cannot be written inline. Bounds are checked at compile time: the
generic body may only use what the bounds promise (like a C++20 `requires` clause, but enforced on the
body too), and a call with a type violating them is a type error at the call site.

## Syntax and semantics of the example

```rust
use std::hint::black_box;
use std::ops::Add;                    // the trait behind the `+` operator

#[inline(never)]
fn sum3<T>(a: T, b: T, c: T) -> T     // generic parameter T
where
    T: Add<Output = T> + Copy,        // bounds: T + T yields T, and T is copyable
{
    a + b + c                         // (a + b) + c, i.e. Add::add(Add::add(a, b), c)
}

fn main() {
    let x = sum3(black_box(1u32), 2, 3);       // T = u32
    let y = sum3(black_box(1.5f64), 2.0, 3.0); // T = f64
    println!("{x} {y}");
}
```

| Syntax | Meaning |
|---|---|
| `fn sum3<T>(...)` | Generic function; `T` is chosen per call by inference. |
| `where T: A + B` | `T` must implement both traits; `+` combines bounds. |
| `Add<Output = T>` | Trait with an associated type constrained to `T`: `a + b` returns a `T`, so `+ c` type-checks. |
| `Copy` | Values are duplicated bitwise instead of moved; harmless here (all args used once), but lets `T` be used like a C scalar. |
| `1u32`, `1.5f64` | Literal suffixes fix the type; `2`, `3`, `2.0` are then inferred as `T`. |
| `{x} {y}` | Inline format arguments naming local variables. |
| `#[inline(never)]`, `black_box`, `println!` | Shared boilerplate, see [../README.md#common-boilerplate](../README.md#common-boilerplate). |

Being generic, `sum3` cannot be `#[unsafe(no_mangle)]`; find its instances with `grep 4sum3` (v0
mangling: `...4sum3mE...` = `sum3::<u32>`, `...4sum3dE...` = `sum3::<f64>`).

## In HIR

HIR (High-level IR, `main.hir`) is the program after name resolution and desugaring. Type checking
runs on HIR, but its results are kept in side tables, so HIR still looks untyped. The `where` clause stays in HIR:

```
#[attr = Inline(Never)]
fn sum3<T>(a: T, b: T, c: T) -> T where T: Add<Output = T> +
    Copy { a + b + c }

fn main() {
    let x = sum3(black_box(1u32), 2, 3); // sum3::<u32>
    let y = sum3(black_box(1.5f64), 2.0, 3.0); // sum3::<f64>
```

In HIR, inline bounds like `<T: Bound>` are also written as `where` clauses (for example, see `trait/`),
so both spellings end up as the same predicates. `a + b + c` is still the `+` operator. The type checker
resolves it to `Add::add` through the bound, and the turbofish `sum3::<u32>` is inferred and kept in
side tables. In MIR (next section), `+` becomes an explicit `<T as Add>::add` call.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) MIR is generic: there is a single
`sum3`, and `+` is a call through the bound:

```
fn sum3(_1: T, _2: T, _3: T) -> T {
    debug a => _1;
    debug b => _2;
    debug c => _3;
    let mut _0: T;
    let mut _4: T;

    bb0: {
        _4 = <T as Add>::add(copy _1, copy _2) -> [return: bb1, unwind continue];
    }

    bb1: {
        _0 = <T as Add>::add(move _4, copy _3) -> [return: bb2, unwind continue];
    }

    bb2: {
        return;
    }
}
```

- The `where` clause is gone; it was consumed by type checking. What remains is `<T as Add>::add`,
  the operator resolved to the trait method the bound made available.
- `copy _1`: the arguments are read with `copy` because of `T: Copy`. The temporary `_4` (`a + b`) is
  used once, so it is `move`d.
- No overflow `assert` here, unlike `../fn`: for a generic `T`, overflow checking lives inside each
  type's `Add::add`.

`main` names the two instantiations:

```
    bb1: {
        _1 = sum3::<u32>(move _2, const 2_u32, const 3_u32) -> [return: bb2, unwind continue];
    }
```
```
    bb3: {
        _3 = sum3::<f64>(move _4, const 2f64, const 3f64) -> [return: bb4, unwind continue];
    }
```

## In LLVM IR

`where` leaves nothing behind. What you see is monomorphization: one function per concrete `T`, with
`<T as Add>::add` replaced by the concrete `Add` impl. O0:

```llvm
define internal i32 @_RINvCsgUQ5dFs6yWl_4main4sum3mEB2_(i32 %a, i32 %b, i32 %c) unnamed_addr #0 !guid !10 {
start:
; call <u32 as core::ops::arith::Add>::add
  %_4 = call i32 @_RNvXs1_NtNtCsiNekjdl96nZ_4core3ops5arithmNtB5_3Add3addCsgUQ5dFs6yWl_4main(i32 %a, i32 %b, ptr align 8 @alloc_6cd040015f1332c2e584147d30fa3046)
; call <u32 as core::ops::arith::Add>::add
  %_0 = call i32 @_RNvXs1_NtNtCsiNekjdl96nZ_4core3ops5arithmNtB5_3Add3addCsgUQ5dFs6yWl_4main(i32 %_4, i32 %c, ptr align 8 @alloc_6cd040015f1332c2e584147d30fa3046)
  ret i32 %_0
}
```

(The `ptr @alloc_...` argument is the source location for a possible overflow panic.) The `f64`
instance `@_RINvCsgUQ5dFs6yWl_4main4sum3dEB2_(double %a, double %b, double %c)` has the same shape.

O2: the `Add::add` calls are inlined to raw `add`/`fadd`, and since each instance is `internal` with
constant `b`, `c` at its only call site, LLVM even dropped those parameters:

```llvm
define internal fastcc noundef i32 @_RINvCsd5EuZrOPovi_4main4sum3mEB2_(i32 noundef %a) unnamed_addr #0 !guid !8 {
start:
  %_3.0.i1 = add i32 %a, 5
  ret i32 %_3.0.i1
}
```
```llvm
define internal fastcc noundef double @_RINvCsd5EuZrOPovi_4main4sum3dEB2_(double noundef %a) unnamed_addr #0 !guid !7 {
start:
  %_0.i = fadd double %a, 2.000000e+00
  %_0.i1 = fadd double %_0.i, 3.000000e+00
  ret double %_0.i1
}
```

Integer adds were reassociated (`2 + 3` = `5`); float adds were not, because that would change rounding.
Writing the bound inline (`<T: Add<Output = T> + Copy>`) produces the same MIR and IR.

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
