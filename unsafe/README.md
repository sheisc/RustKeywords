# `unsafe`

`unsafe` marks code where the programmer, not the compiler, guarantees memory safety. An
`unsafe { }` block permits the five "unsafe superpowers": dereferencing a raw pointer, calling an
`unsafe fn` (including most foreign functions), accessing a `static mut`, implementing an
`unsafe trait`, and accessing `union` fields. `unsafe fn` declares that callers must uphold a
contract (documented under `# Safety`). Since edition 2024, the body of an `unsafe fn` is no longer
an implicit unsafe block: unsafe operations inside it need their own `unsafe { }`
(`unsafe_op_in_unsafe_fn` warns). `unsafe` also appears in `unsafe extern` and attributes such as
`#[unsafe(no_mangle)]`. It does not turn off the borrow checker or other checks.

## Example

`sum_raw(p, n)` is an `unsafe fn` (contract: `p` points to `n` valid aligned `u32`s). Its loop reads
`*p.add(i)` inside `unsafe { }` - raw pointer arithmetic and dereference, with no bounds check.
`main` calls it on a 4-element array inside `unsafe { }` with a `SAFETY:` comment; prints `10`.

## In LLVM IR

`unsafe` adds no instructions: a raw-pointer deref is just a `getelementptr` + `load`. But the
debug build inserts **UB checks** for the deref (rustc's `-Zub-checks`, on with debug assertions):

```llvm
; main.O0.ll, @sum_raw
bb5:                                              ; preds = %bb2
  %9 = getelementptr inbounds i8, ptr %_7, i64 8
  %i = load i64, ptr %9, align 8
  %_0.i = getelementptr inbounds nuw i32, ptr %p, i64 %i     ; p.add(i)
  %_15 = ptrtoint ptr %_0.i to i64
  %_17 = and i64 %_15, 3                                       ; aligned to 4?
  %_18 = icmp eq i64 %_17, 0
  br i1 %_18, label %bb9, label %panic
bb9:
  ...
  %_22 = icmp eq i64 %_20, 0                                   ; null?
  ...
  br i1 %_24, label %bb10, label %panic1
...
; call core::panicking::panic_misaligned_pointer_dereference
...
bb10:                                             ; preds = %bb9
  %_11 = load i32, ptr %_0.i, align 4                          ; *p.add(i)
```

These catch only misalignment and null; there is **no bounds check** against `n` - nothing in the
IR knows how big the allocation is. That is the contract `unsafe` shifts to you. At O2 the UB
checks are gone and LLVM, trusting the contract, vectorizes the loop (8 elements per iteration
using two `<4 x i32>` loads):

```llvm
define dso_local noundef i32 @sum_raw(ptr nofree noundef readonly captures(none) %p, i64 noundef %n) ...
vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %vector.body ]
  ...
  %0 = getelementptr inbounds nuw [4 x i8], ptr %p, i64 %index
  %1 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %wide.load = load <4 x i32>, ptr %0, align 4
  %wide.load7 = load <4 x i32>, ptr %1, align 4
  %2 = add <4 x i32> %wide.load, %vec.phi
  ...
middle.block:
  %5 = tail call i32 @llvm.vector.reduce.add.v4i32(<4 x i32> %bin.rdx)
```

`unsafe fn` vs. a safe fn makes no difference to the signature or attributes; it is a type-system
property only.

## Build

```
make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
make run
```
