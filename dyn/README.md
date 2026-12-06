# `dyn`

`dyn Trait` names a *trait object* type: "some value implementing `Trait`, concrete type
unknown at compile time". It is unsized, so it is always used behind a pointer (`&dyn T`,
`Box<dyn T>`, `Arc<dyn T>`), which is a **fat pointer**: (data pointer, vtable pointer). The
vtable holds drop-in-place, size, align, then the trait's methods. Method calls load the
function pointer from the vtable and call it indirectly (**dynamic dispatch**). Since edition
2021 the `dyn` keyword is mandatory for trait object types.

## Example

Trait `Shape { fn area(&self) -> u32 }` with impls for `Square` and `Rect`.
`describe(s: &dyn Shape) -> u32` returns `s.area() + 1`; one compiled copy serves both types.
`main` puts `&Square` and `&Rect` in a `[&dyn Shape; 2]` and calls `describe` on each.

## In LLVM IR

The fat pointer arrives as two arguments: `%s.0` (data) and `%s.1` (vtable). The call loads
the slot at byte offset 24 (after drop/size/align) and does an **indirect call**. O2:

```llvm
define dso_local noundef i32 @describe(ptr noundef nonnull %s.0, ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(32) %s.1) ... {
start:
  %0 = getelementptr inbounds nuw i8, ptr %s.1, i64 24
  %1 = load ptr, ptr %0, align 8, !invariant.load !14, !nonnull !14
  %_2 = tail call noundef i32 %1(ptr noundef nonnull %s.0)
  %_0 = add i32 %_2, 1
  ret i32 %_0
}
```

O0 is identical except for the overflow check on `+ 1`. Even at O2 the call cannot be inlined:
the target is only known at run time. The vtables are constant globals (`main.O2.ll`):

```llvm
@vtable.1 = private unnamed_addr constant <{ [24 x i8], ptr }> <{ [24 x i8] c"\00...\04\00...\04\00...",
            ptr @_RNvXCsaRkuaDgDleZ_4mainNtB2_6SquareNtB2_5Shape4area }>   ; size 4, align 4
@vtable.2 = private unnamed_addr constant <{ [24 x i8], ptr }> <{ [24 x i8] c"\00...\08\00...\04\00...",
            ptr @_RNvXs_CsaRkuaDgDleZ_4mainNtB4_4RectNtB4_5Shape4area }>   ; size 8, align 4
```

(The first 8 bytes are a null drop pointer: neither type needs drop.) `main` stores
`@vtable.1`/`@vtable.2` next to the data pointer to build each `&dyn Shape`.
`dereferenceable(32)` = 24 header bytes + one method slot.

## Build

```sh
make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
make run
```
