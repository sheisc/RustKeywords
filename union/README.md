# `union`

A `union` declares a type whose fields all overlap at offset 0; its size is that of the largest
field (rounded up to alignment). Unlike an `enum` there is no tag: the compiler does not know which
field is "active". Hence writing a field (or constructing the union) is safe, but *reading* a field
is `unsafe` - the programmer must guarantee the bytes are valid for the field's type. Fields must
be `Copy` or wrapped in `ManuallyDrop` (unions never run field destructors). `union` is a
contextual keyword: it only means this when followed by an item name.

## Syntax and semantics of the example

```rust
#[repr(C)]
pub union FloatBits { f: f32, u: u32 }   // like C `union { float f; uint32_t u; }`

#[unsafe(no_mangle)] #[inline(never)]
pub fn float_bits(x: f32) -> u32 {
    let v = FloatBits { f: x };           // initialize exactly one field
    unsafe { v.u }                        // read another field: unsafe; tail expr = return value
}
fn main() {
    let b = float_bits(std::hint::black_box(1.0));
    println!("bits = {b:#010x}, size = {}", size_of::<FloatBits>());
}
```

| Syntax | Meaning |
|---|---|
| `#[repr(C)]` | Attribute: use C layout, so it is ABI-compatible with a C union. |
| `pub union FloatBits { f: f32, u: u32 }` | Union item with two fields; `f32`/`u32` are `float`/`uint32_t`. |
| `fn float_bits(x: f32) -> u32` | Function taking an `f32` by value, returning `u32`. |
| `let v = FloatBits { f: x };` | Union literal: exactly one field must be given. Immutable binding, type inferred. |
| `unsafe { v.u }` | Reading a union field requires `unsafe`; the block's value is the field value. In Rust this type punning is defined behavior (in C++ it is UB; C allows it). |
| no `;` after `unsafe { v.u }` | Implicit return of the final expression. |
| `1.0` | Float literal, inferred as `f32` from `float_bits`'s parameter type. |
| `{b:#010x}` | Format spec: `#` adds `0x`, `0` pads with zeros, width 10, `x` lowercase hex (`printf("%#010x")`). |
| `size_of::<FloatBits>()` | Generic function with explicit type argument (`::<>` "turbofish"), like `sizeof(FloatBits)`; in the 2024 prelude. |

Boilerplate (see [../README.md#common-boilerplate](../README.md#common-boilerplate)):
`#[unsafe(no_mangle)]` keeps the symbol name `float_bits`; `#[inline(never)]` keeps it a separate
function; `std::hint::black_box` hides `1.0` from the optimizer; `println!` prints formatted text.

## In HIR

HIR (High-level IR) is the crate after name resolution and desugaring; type checking runs on it,
but types are kept in side tables, so HIR still looks like untyped Rust. A `union` is an item, and
HIR keeps items as they are, so it looks the same as in the source:

```text
#[attr = Repr {reprs: [ReprC]}]
union FloatBits {
    f: f32,
    u: u32,
}
...
    let v = FloatBits { f: x }; // initialize one field
    // SAFETY: every bit pattern is a valid u32.
    unsafe { v.u }
```

- Only `#[repr(C)]` changed, into the parsed form `#[attr = Repr {reprs: [ReprC]}]` (and the
  pretty-printer omits `pub`).
- `FloatBits { f: x }` and `v.u` are ordinary struct-literal and field expressions; that they are
  union accesses is known only from the resolved type. The `unsafe` block is still here, because
  the "union field read needs `unsafe`" check runs later, on THIR.
- In MIR (below) the field names are replaced by indices (`copy (_2.1: u32)`) and the `unsafe`
  block is gone.
- `println!` is already expanded; `size_of::<FloatBits>()` became a plain argument in
  `super let args = (&size_of::<FloatBits>(), &b);`.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) The whole function is one basic
block:

```text
fn float_bits(_1: f32) -> u32 {
    debug x => _1;
    let mut _0: u32;
    let _2: FloatBits;
    scope 1 {
        debug v => _2;
    }

    bb0: {
        _2 = FloatBits { f: copy _1 };
        _0 = copy (_2.1: u32);
        return;
    }
}
```

- `_0` is the return place, `_1` the argument `x`, `_2` the local `v` (`scope 1` = scope of `let v`).
- `FloatBits { f: copy _1 }` is an aggregate that writes only field `f` (field #0).
- `copy (_2.1: u32)` reads field #1 (`u`) of the same local: a field projection, no tag check,
  no `assert`, no conversion. The `unsafe` block itself leaves no trace in MIR.
- No `StorageLive`/`drop` is needed: the union is `Copy`-like data with no destructor.

## In LLVM IR

At O0 (main.O0.ll) the MIR local `_2` became a 4-byte untyped `alloca`; both field projections are
the same address, differing only in the type of the store/load - type punning through memory:

```llvm
define dso_local i32 @float_bits(float %x) unnamed_addr #2 !guid !21 {
start:
  %v = alloca [4 x i8], align 4
  store float %x, ptr %v, align 4
  %_0 = load i32, ptr %v, align 4
  ret i32 %_0
}
```

At O2 (main.O2.ll) the store/load pair is folded into a single bit reinterpretation:

```llvm
define dso_local noundef i32 @float_bits(float noundef %x) unnamed_addr #3 !guid !19 {
start:
  %0 = bitcast float %x to i32
  ret i32 %0
}
```

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
