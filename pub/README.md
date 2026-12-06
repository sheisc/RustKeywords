# `pub`

`pub` makes an item (function, struct, field, method, module, const, ...) visible outside the
module that defines it. Without it an item is private: accessible only within its defining module
and that module's descendants. Restricted forms narrow the scope: `pub(crate)` (anywhere in this
crate), `pub(super)` (the parent module), `pub(in path)` (a given ancestor). Visibility is checked
by the compiler (errors like E0603 "function is private", E0616 "field is private"); it is a
compile-time rule, not a runtime protection.

## Example

- `mod bank` has `pub struct Account` with a `pub owner` field and a **private** `cents` field,
  so outside code cannot forge a balance; it must go through `pub fn new` / `pub fn balance`.
- `pub(crate) fn deposit` (demo function) adds to `cents` via the private helper `checked`
  (clamps to 1_000_000). Calling `bank::checked` from `main` would not compile.
- Prints `ann has 250 cents`.

## In LLVM IR

`pub` does not produce any instruction, and in a binary crate it does not even change linkage:
public and private functions alike are `internal` (the crate is the whole program). From
main.O0.ll:

```llvm
define internal i64 @_RNvNtCsa7l8fdbySeS_4main4bank7checked(i64 %c) ...              ; private fn
define internal i64 @_RNvMNtCsa7l8fdbySeS_4main4bankNtB2_7Account7balance(ptr align 8 %self) ... ; pub fn
```

Only `#[unsafe(no_mangle)]` exports a symbol (`dso_local`, no `internal`), regardless of `pub(crate)`.
The private field is accessed exactly like any field - a byte offset:

```llvm
; main.O0.ll
define dso_local void @deposit(ptr align 8 %acc, i64 %cents) unnamed_addr #2 !guid !27 {
start:
; call main::bank::checked
  %_3 = call i64 @_RNvNtCsa7l8fdbySeS_4main4bank7checked(i64 %cents)
  %0 = getelementptr inbounds i8, ptr %acc, i64 16
  %1 = load i64, ptr %0, align 8
  %_4.0 = add i64 %1, %_3
  ...
; main.O2.ll
define dso_local void @deposit(ptr noalias nofree noundef align 8 captures(none) dereferenceable(24) %acc, i64 noundef %cents) ...
  %_3 = tail call i64 @llvm.umin.i64(i64 %cents, i64 1000000)
  %0 = getelementptr inbounds nuw i8, ptr %acc, i64 16
  %1 = load i64, ptr %0, align 8, !noundef !13
  %2 = add i64 %1, %_3
  store i64 %2, ptr %0, align 8
  ret void
```

`cents` is at offset 16 (the `&'static str` `owner` occupies bytes 0..16). At O2 the private
helper `checked` was inlined into `@llvm.umin.i64` and disappears. (The `noalias` on `%acc` comes
from `&mut`, not from `pub`.) Privacy is enforced entirely before codegen; a `pub` change never
changes the generated code of a binary. (In a library it decides what other crates may call,
which affects what gets exported/monomorphized there.)

## Build

```
make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
make run
```
