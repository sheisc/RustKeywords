# `-` (subtraction)

`a - b` is binary subtraction. On integers and floats it is built into the compiler; on any other
type it is a call to `std::ops::Sub::sub(a, b)` (the trait has an associated `type Output`, so the
result type may differ from the operands, and the operands are taken **by value**). In the
Reference precedence table `+` and `-` share one precedence level, below `*` `/` `%` and above the shifts `<<` `>>`; it is **left-associative** (`a - b - c` = `(a - b) - c`).
Integer overflow is never undefined behaviour as in C: with debug assertions (`cargo build`) it
panics, in release builds (`--release`, the default of `make run`) it wraps in two's complement.
Use `wrapping_sub` / `checked_sub` / `saturating_sub` / `overflowing_sub` to choose explicitly. Compound
assignment `a -= b` is a separate trait, `SubAssign`. Binary `-` is a different operator from unary negation `-x` (trait `Neg`, see [neg](../neg/README.md)).

## Syntax and semantics of the example

```rust
use std::hint::black_box;
use std::ops::Sub;

#[derive(Clone, Copy)]
pub struct V(i32, i32); // a tiny 2D vector

impl Sub for V {
    type Output = V;
    fn sub(self, o: V) -> V {
        V(self.0 - o.0, self.1 - o.1) // built-in `-` on the i32 fields
    }
}

// Built-in `-` on a primitive: a single MIR/LLVM instruction (plus checks).
#[unsafe(no_mangle)]
#[inline(never)]
pub fn sub_i32(a: i32, b: i32) -> i32 {
    a - b
}

// Overloaded `-`: a call to `<V as Sub>::sub`.
#[unsafe(no_mangle)]
#[inline(never)]
pub fn sub_v(p: V, q: V) -> V {
    p - q
}

fn main() {
    let r = sub_i32(black_box(2), black_box(3));
    // `make run` is a release build: overflow wraps (a debug build would panic here).
    let w = sub_i32(black_box(i32::MIN), black_box(1));
    let v = sub_v(black_box(V(1, 2)), black_box(V(10, 20)));
    println!("r = {r}, wrapped = {w}, v = ({}, {})", v.0, v.1);
}
```

| Syntax | Meaning |
|---|---|
| `use std::ops::Sub;` | bring the trait into scope so we can `impl` it (using `-` itself needs no import) |
| `#[derive(Clone, Copy)]` | `V` is copied bitwise like a C struct, so `p` and `q` stay usable after being passed by value |
| `pub struct V(i32, i32);` | tuple struct: fields are unnamed, accessed as `.0` / `.1` |
| `impl Sub for V { .. }` | implement the operator trait: from now on `p - q` compiles for `V`, like C++ `V operator-(V, V)` |
| `type Output = V;` | associated type: the result type of `V - V` |
| `fn sub(self, o: V) -> V` | `self` by value (the left operand), `o` the right operand |
| `a - b` on `i32` | built-in: no function call at all |
| `p - q` on `V` | rewritten by the type checker into `<V as Sub>::sub(p, q)` |
| `v.0`, `{r}`/`{}` in `println!` | tuple field; inline/positional format arguments |
| `#[unsafe(no_mangle)]`, `#[inline(never)]`, `black_box`, `println!`, `fn main` | see [common boilerplate](../../README.md#common-boilerplate) |

Output: `2 - 3 = -1`; `i32::MIN - 1` prints `2147483647 (i32::MAX)` because `make run` is a release build (a debug
build would panic with `attempt to subtract with overflow`).

## In HIR

HIR (High-level IR) is the source after name resolution and macro expansion; type checking
runs on it, but types live in side tables, so it still looks like untyped Rust. From `main.hir`:

```
fn sub_i32(a: i32, b: i32) -> i32 { a - b }

fn sub_v(p: V, q: V) -> V { p - q }
...
        V(self.0 - o.0, self.1 - o.1) // built-in `-` on the i32 fields
```

HIR still writes `p - q`: whether `-` is the built-in operator or a trait call is only decided
by type checking, which happens on HIR but is not printed. MIR shows the outcome.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals (`_0` = return value,
`_1`.. = arguments) and basic blocks. `main.mir` is the unoptimized (debug) build, so it contains
the debug-mode checks. Built-in `-` on `i32` is the checked rvalue `SubWithOverflow`, which returns
`(result, overflowed)`, followed by an `assert` terminator that panics if the flag is set:

```
fn sub_i32(_1: i32, _2: i32) -> i32 {
    ...
    bb0: {
        _3 = SubWithOverflow(copy _1, copy _2);
        assert(!move (_3.1: bool), "attempt to compute `{} - {}`, which would overflow", copy _1, copy _2) -> [success: bb1, unwind continue];
    }

    bb1: {
        _0 = move (_3.0: i32);
        return;
    }
}
```

(Release MIR would contain a plain `Sub(copy _1, copy _2)` without the assert.) The overloaded
`-` on `V` is an ordinary function call terminator to the trait method:

```
        _0 = <V as Sub>::sub(copy _1, copy _2) -> [return: bb1, unwind continue];
```

Inside `<V as Sub>::sub` (printed as `<impl at src/main.rs:9:1: 9:15>::sub`) each field `-` is
again an `SubWithOverflow` + `assert` pair, and `_0 = V(move _3, move _7);` builds the result.

## In LLVM IR

**O0**: the MIR check becomes the LLVM intrinsic `llvm.ssub.with.overflow.i32` (`s` = signed) and a
branch to a cold path calling `core::panicking::panic_const::panic_const_sub_overflow`:

```llvm
define dso_local i32 @sub_i32(i32 %a, i32 %b) unnamed_addr #2 !guid !25 {
start:
  %0 = call { i32, i1 } @llvm.ssub.with.overflow.i32(i32 %a, i32 %b)
  %_3.0 = extractvalue { i32, i1 } %0, 0
  %_3.1 = extractvalue { i32, i1 } %0, 1
  br i1 %_3.1, label %panic, label %bb1

bb1:                                              ; preds = %start
  ret i32 %_3.0

panic:                                            ; preds = %start
; call core::panicking::panic_const::panic_const_sub_overflow
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_sub_overflow(ptr align 8 @alloc_863518b7994660dc8718d145a1586a63) #8
  unreachable
}
```

`sub_v` calls the trait impl by its (v0-mangled) symbol name; the comment shows the demangled name:

```llvm
define dso_local { i32, i32 } @sub_v(i32 %p.0, i32 %p.1, i32 %q.0, i32 %q.1) unnamed_addr #2 !guid !26 {
start:
; call <main::V as core::ops::arith::Sub>::sub
  %0 = call { i32, i32 } @_RNvXCsiEr6LKc47VX_4mainNtB2_1VNtNtNtCsiNekjdl96nZ_4core3ops5arith3Sub3sub(i32 %p.0, i32 %p.1, i32 %q.0, i32 %q.1)
```

`V` (two `i32`s) is passed as two scalar arguments and returned as `{ i32, i32 }`.

**O2** (release): no overflow check is left, just a wrapping `sub` (no `nsw` flag, because
wrapping is the defined release semantics), and the trait call has been inlined into the same
two instructions you would get for two plain `i32`s - the operator overloading costs nothing:

```llvm
define dso_local noundef i32 @sub_i32(i32 noundef %a, i32 noundef %b) unnamed_addr #3 !guid !18 {
start:
  %_0 = sub i32 %a, %b
  ret i32 %_0
}

define dso_local { i32, i32 } @sub_v(i32 noundef %p.0, i32 noundef %p.1, i32 noundef %q.0, i32 noundef %q.1) unnamed_addr #3 !guid !19 {
start:
  %_3 = sub i32 %p.0, %q.0
  %_4 = sub i32 %p.1, %q.1
  %0 = insertvalue { i32, i32 } poison, i32 %_3, 0
  %1 = insertvalue { i32, i32 } %0, i32 %_4, 1
  ret { i32, i32 } %1
}
```

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
