# `as`

`as` is Rust's explicit primitive cast operator (`expr as Type`). It converts between
numeric types, `bool`/`char` to integers, `u8` to `char`, raw pointers to/from integers
or other raw pointers, and fieldless enums to their discriminant. It never panics:
int->narrower int truncates, int->wider int sign- or zero-extends based on the *source*
signedness, float->int rounds toward zero and *saturates* (NaN -> 0), int->float rounds
to nearest. Rust has no implicit numeric conversions, so `as` (or `From`/`TryFrom` for
lossless/checked ones) is required. `as` also renames imports (`use a::b as c;`) and
appears in qualified paths (`<T as Trait>::item`) - both compile-time only.

## Syntax and semantics of the example

```rust
pub fn narrow(x: i32) -> u8 { x as u8 }      // truncation: keep the low 8 bits
pub fn widen(x: i8) -> i64 { x as i64 }      // sign extension (source is signed)
pub fn to_int(f: f64) -> i32 { f as i32 }    // toward zero, saturating; NaN -> 0

fn main() {
    let a = narrow(black_box(300));
    let b = widen(black_box(-5));
    let c = to_int(black_box(1e10));
    println!("300 as u8 = {a}, -5i8 as i64 = {b}, 1e10 as i32 = {c}");
}
```

| Syntax | Meaning |
|---|---|
| `i8`/`i32`/`i64`, `u8`, `f64` | fixed-width signed / unsigned integers and `double` |
| `x as u8` | cast expression; like a C cast `(uint8_t)x`, but fully defined for every input |
| body `{ x as u8 }` | the function body is a block whose tail expression is the result |
| `300`, `-5`, `1e10` | literals typed by inference from the parameter types (`i32`, `i8`, `f64`) |
| `let a = ..` | immutable bindings |
| `#[unsafe(no_mangle)]`, `#[inline(never)]`, `black_box`, `println!` | see [common boilerplate](../README.md#common-boilerplate) |

Results: `300 as u8 == 44`, `-5i8 as i64 == -5`, `1e10 as i32 == 2147483647`
(`i32::MAX`). In C, an out-of-range float->int conversion is undefined behavior.

## In HIR

HIR (High-level IR) is the source after name resolution and desugaring (macros expanded,
`for`/`while`/`if let` lowered); type checking runs on it, but the inferred types live in
side tables, so the HIR printout still looks untyped. `as` casts look the same as in the source:

```
fn narrow(x: i32)
    ->
        u8 {
    x as u8 // truncation: keep the low 8 bits
}
...
fn to_int(f: f64)
    ->
        i32 {
    f as i32 // float->int: round toward zero, saturating; NaN -> 0
}
```

HIR keeps `x as u8` as a cast expression. Which kind of cast it is (truncation, sign
extension, float->int) is decided by type checking on HIR, but the result lives in side
tables and is not printed. It becomes visible only in MIR below, where each `as` is a
`Cast` rvalue annotated with its kind (e.g. `IntToInt`, `FloatToInt`). The `as` in
`use ... as name` imports would also just remain on the `use` item in HIR.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) `as` stays visible as a `Cast`
rvalue annotated with its *kind*:

```
fn narrow(_1: i32) -> u8 {
    debug x => _1;
    let mut _0: u8;

    bb0: {
        _0 = copy _1 as u8 (IntToInt);
        return;
    }
}
```

```
        _0 = copy _1 as i64 (IntToInt);
```

```
        _0 = copy _1 as i32 (FloatToInt);
```

`_1` is the argument, `_0` the return place, `copy` reads the integer. Truncation and
sign extension are both `IntToInt`; which machine operation is needed is decided later
from the source and target types. Note there is no `assert` - unlike `+` or `*` in a debug
build, a cast cannot panic.

## In LLVM IR

Each MIR cast becomes a single LLVM instruction, identical at O0 and O2 (there is no check
to remove). From main.O0.ll:

```llvm
define dso_local i8 @narrow(i32 %x) unnamed_addr #2 !guid !23 {
start:
  %_0 = trunc i32 %x to i8
  ret i8 %_0
}

define dso_local i64 @widen(i8 %x) unnamed_addr #2 !guid !25 {
start:
  %_0 = sext i8 %x to i64
  ret i64 %_0
}

define dso_local i32 @to_int(double %f) unnamed_addr #2 !guid !24 {
start:
  %_0 = call i32 @llvm.fptosi.sat.i32.f64(double %f)
  ret i32 %_0
}
```

- `IntToInt` narrowing -> `trunc` (300 = 0x12C -> 0x2C = 44).
- `IntToInt` widening -> `sext` because the source `i8` is signed (unsigned gives `zext`).
- `FloatToInt` -> the *saturating* intrinsic `llvm.fptosi.sat`, not plain `fptosi`
  (whose out-of-range result is poison). That's how Rust makes `as` defined for all inputs.

At O2 the instructions are the same; LLVM only adds facts such as the range of `widen`'s
result:

```llvm
define dso_local noundef range(i64 -128, 128) i64 @widen(i8 noundef %x) unnamed_addr #3 !guid !20 {
```

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
