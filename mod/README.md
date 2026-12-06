# `mod`

`mod` declares a module: a named namespace that groups items (functions, types, consts, other
modules) and is the unit of privacy. `mod name { ... }` defines the module inline; `mod name;`
tells the compiler to read its body from `src/name.rs` (or `src/name/mod.rs`). Every source file
in a crate is part of the module tree only if some `mod` declaration reaches it - there is no
implicit "compile every file". Items inside are private by default and are referred to by path
(`geometry::area`). Modules exist only at compile time.

## Example

- `mod geometry;` loads `src/geometry.rs`, which defines `pub fn area(w, h) -> u32` (the demo
  function, `#[unsafe(no_mangle)]` + `#[inline(never)]`).
- `mod units { pub fn cm_to_mm(..) }` is an inline module in `main.rs`.
- `main` calls both through their paths and prints `area = 12, 3cm = 30mm`.

## In LLVM IR

There is no IR construct for a module. The whole crate (all modules, all files) becomes **one**
LLVM module (`main.O0.ll`); the Rust module path survives only inside mangled symbol names.
`units::cm_to_mm` in main.O0.ll:

```llvm
define internal i32 @_RNvNtCsl5y6OLd6z9k_4main5units8cm_to_mm(i32 %cm) unnamed_addr #1 !guid !20 {
```

`_RNvNt..4main5units8cm_to_mm` is the v0 mangling of the path `main::units::cm_to_mm` - that is
all that is left of `mod units`. `area` lives in `main::geometry`, but `#[unsafe(no_mangle)]`
removes even that, so the module leaves no trace at all:

```llvm
; main.O0.ll
define dso_local i32 @area(i32 %w, i32 %h) unnamed_addr #2 !guid !24 {
start:
  %0 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %w, i32 %h)
  ...
  br i1 %_3.1, label %panic, label %bb1
...
; main.O2.ll
define dso_local noundef i32 @area(i32 noundef %w, i32 noundef %h) unnamed_addr #3 !guid !18 {
start:
  %_0 = mul i32 %h, %w
  ret i32 %_0
}
```

The body is just the multiplication (with the dev-profile overflow check + panic branch at O0,
plain `mul` at O2). Putting `area` in a separate file/module changed nothing in the code:
modules are purely a compile-time namespacing and privacy mechanism. At O2 `cm_to_mm` was
inlined into `main` and no longer exists as a function.

## Build

```
make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
make run
```
