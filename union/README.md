# `union`

A `union` declares a type whose fields all overlap at offset 0; its size is that of the largest
field (rounded up to alignment). Unlike an `enum` there is no tag: the compiler does not know which
field is "active". Hence writing a field (or constructing the union) is safe, but *reading* a field
is `unsafe` - the programmer must guarantee the bytes are valid for the field's type. Fields must
be `Copy` or wrapped in `ManuallyDrop` (unions never run field destructors). `union` is a
contextual keyword: it only means this when followed by an item name.

## Example

`FloatBits` overlays `f32` and `u32` (size 4, printed by `main`). `float_bits` writes `f` and reads
`u`, reinterpreting the bit pattern - what `f32::to_bits` does. `1.0` gives `0x3f800000`.

## In LLVM IR

At O0 (main.O0.ll) the union is a 4-byte untyped stack slot; the field access is just the type of
the load/store on the same address - type punning through memory:

```llvm
define dso_local i32 @float_bits(float %x) ... {
start:
  %v = alloca [4 x i8], align 4
  store float %x, ptr %v, align 4      ; FloatBits { f: x }
  %_0 = load i32, ptr %v, align 4      ; unsafe { v.u }
  ret i32 %_0
}
```

No tag, no check: the `unsafe` read compiles to a plain load. At O2 (main.O2.ll) the store/load
pair through memory is folded into a single bit reinterpretation:

```llvm
define dso_local noundef i32 @float_bits(float noundef %x) ... {
start:
  %0 = bitcast float %x to i32
  ret i32 %0
}
```

## Build

    make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
    make run
