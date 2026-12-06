# `mut`

`mut` has two roles. In a binding (`let mut x`, `fn f(mut x: T)`, `ref mut` in a pattern)
it permits the binding to be reassigned or mutably borrowed. In a type, `&mut T` is a
*mutable reference*: an exclusive borrow through which the target may be written; while
it is live, no other reference to that place may be used (`*mut T` is the raw-pointer
equivalent without those guarantees). `mut` on a binding is purely a compile-time
permission check; `&mut T`'s exclusivity is also passed to LLVM as aliasing information.

## Syntax and semantics of the example

```rust
pub fn bump(counter: &mut i32, by: i32) {   // no `-> T`: returns `()` (like void)
    *counter += by;                         // `*` dereferences; compound assignment
}

pub fn sum_to(n: u32) -> u32 {
    let mut total = 0;                      // reassignable binding; type inferred u32
    let mut i = 1;
    while i <= n {                          // condition must be `bool`, no parentheses
        total += i;
        i += 1;                             // no `++` in Rust
    }
    total                                   // tail expression = return value
}

fn main() {
    let mut c = 10;                         // must be `mut` to lend out `&mut c`
    bump(&mut c, black_box(5));             // `&mut c`: explicit at the call site
    let s = sum_to(black_box(10));
    println!("c = {c}, sum_to(10) = {s}");
}
```

| Syntax | Meaning |
|---|---|
| `&mut i32` | exclusive, writable reference (like a C++ `int&` that the compiler guarantees is not aliased; never null) |
| `*counter += by` | write through the reference; unlike C++ references, deref is explicit |
| `u32` | 32-bit unsigned integer; `0`/`1` literals get their type from inference |
| `while cond { .. }` | loop; `while` is an expression of type `()` |
| `&mut c` | borrow `c` mutably for the duration of the call; `c` is usable again afterwards |
| `{c}` in `println!` | inline format argument (captured variable) |
| `#[unsafe(no_mangle)]`, `#[inline(never)]`, `black_box`, `println!` | see [common boilerplate](../README.md#common-boilerplate) |

Without `mut`, `total += i` or `&mut c` would be compile errors - nothing else changes.

## In HIR

HIR (High-level IR) is the source after name resolution and desugaring (macros expanded,
`for`/`while`/`if let` lowered); type checking runs on it, but the inferred types live in
side tables, so the HIR printout still looks untyped. `mut` is still spelled out here:

```
fn bump(counter: &'_ mut i32,
    by:
        i32) {
    *counter += by; // write through the mutable reference
}
...
    let mut total = 0; // `let mut`: this binding may be reassigned
    let mut i = 1;
    loop { if i <= n { total += i; i += 1; } else { break; } }
...
    let mut c = 10; // must be `mut` to hand out `&mut c`
    bump(&mut c, black_box(5));
```

`let mut` bindings and `&mut c` borrow expressions look exactly as in the source: HIR
keeps both roles of `mut`, because the "may this be mutated?" check happens later (in
borrowck, on MIR). Two things did change: the elided lifetime in `&mut i32` is made
explicit as `&'_ mut i32`, and the `while` loop is desugared into
`loop { if cond { .. } else { break; } }`. In MIR, `let mut` survives only as
`let mut _N` in the local declarations, and `&mut c` becomes a `&mut` borrow rvalue.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) Source `let mut` is kept as `let mut
_N` in the local declarations:

```
fn sum_to(_1: u32) -> u32 {
    debug n => _1;
    let mut _0: u32;
    let mut _2: u32;
    ...
    scope 1 {
        debug total => _2;
        let mut _3: u32;
        scope 2 {
            debug i => _3;
        }
    }

    bb0: {
        _2 = const 0_u32;
        _3 = const 1_u32;
        goto -> bb1;
    }

    bb1: {
        _5 = copy _3;
        _4 = Le(move _5, copy _1);
        switchInt(move _4) -> [0: bb5, otherwise: bb2];
    }
```

`_0` is the return place, `_1` the argument. The `while` loop is `goto -> bb1` back
edges plus `switchInt` on the condition (`0` = false leaves to `bb5`). Reassignment is
just another write to the same local (`_2 = move (_7.0: u32);` in `bb3`); `+=` is
`AddWithOverflow` + `assert` in this debug build.

A `&mut` borrow is an explicit rvalue, and the write in `bump` goes through the place
`(*_1)`:

```
    bb0: {
        _1 = const 10_i32;
        _3 = &mut _1;
        _4 = std::hint::black_box::<i32>(const 5_i32) -> [return: bb1, unwind continue];
    }

    bb1: {
        _2 = bump(copy _3, move _4) -> [return: bb2, unwind continue];
    }
```

```
fn bump(_1: &mut i32, _2: i32) -> () {
    ...
    bb0: {
        _3 = AddWithOverflow(copy (*_1), copy _2);
        assert(!move (_3.1: bool), "attempt to compute `{} + {}`, which would overflow", copy (*_1), copy _2) -> [success: bb1, unwind continue];
    }

    bb1: {
        (*_1) = move (_3.0: i32);
        return;
    }
```

Calls are
terminators: `-> [return: bb2, unwind continue]` names the successor block.

## In LLVM IR

**`let mut` at O0**: each mutable local gets a stack slot (`alloca`) and every
read/assignment is a `load`/`store` (MIR places -> memory); MIR `switchInt` -> `br`:

```llvm
define dso_local i32 @sum_to(i32 %n) unnamed_addr #2 !guid !26 {
start:
  %i = alloca [4 x i8], align 4
  %total = alloca [4 x i8], align 4
  store i32 0, ptr %total, align 4
  store i32 1, ptr %i, align 4
  br label %bb1
  ...
bb3:                                              ; preds = %bb2
  store i32 %_7.0, ptr %total, align 4
  %1 = load i32, ptr %i, align 4
  %_8.0 = add i32 %1, 1
  %_8.1 = icmp ult i32 %_8.0, %1
  br i1 %_8.1, label %panic1, label %bb4
```

(Unsigned overflow checks appear as `add` + `icmp ult` + panic branch.) At O2, SROA
removes the stack slots: `total`/`i` become `phi` nodes (`%total.sroa.0.06`,
`%i.sroa.0.05`), and the loop is even vectorized. So `mut` on a binding leaves no trace
in optimized code - it only allowed the reassignment.

**`&mut T`**: it's just a `ptr`. At O2 rustc adds `noalias` (exclusivity) and
`dereferenceable(4)` (a valid, non-null reference) to the parameter:

```llvm
define dso_local void @bump(ptr noalias nofree noundef align 4 captures(none) dereferenceable(4) %counter, i32 noundef %by) unnamed_addr #3 !guid !18 {
start:
  %0 = load i32, ptr %counter, align 4, !noundef !12
  %1 = add i32 %0, %by
  store i32 %1, ptr %counter, align 4
  ret void
}
```

The O0 signature is only `ptr align 4 %counter`; the aliasing attributes are emitted for
the optimizer, which is off at O0.

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
