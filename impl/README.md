# `impl`

`impl` attaches items to a type. An *inherent* impl (`impl Counter { ... }`) adds associated
functions and methods; a *trait* impl (`impl Trait for Type { ... }`) provides a trait's items for
a type. `impl Trait` in argument/return position means "some type implementing Trait"
(an anonymous generic / opaque type). Methods are just functions whose first parameter is
`self`, `&self` or `&mut self`; `c.bump(k)` is sugar for `Counter::bump(&mut c, k)`.

## Example

`impl Counter { fn bump(&mut self, k: u32) { self.n += k; } }`. `main` creates a counter and calls
`c.bump(..)`. (`no_mangle` works on inherent methods too, so the symbol is `@bump`.)

## In LLVM IR

`impl` itself emits nothing; it only scopes names. The method is an ordinary function whose
receiver is the first argument, `ptr %self`. O0:

```llvm
define dso_local void @bump(ptr align 4 %self, i32 %k) unnamed_addr #2 !guid !21 {
start:
  %0 = load i32, ptr %self, align 4
  %_3.0 = add i32 %0, %k
  %_3.1 = icmp ult i32 %_3.0, %0           ; unsigned overflow check
  br i1 %_3.1, label %panic, label %bb1

bb1:
  store i32 %_3.0, ptr %self, align 4
  ret void
...
```

O2:

```llvm
define dso_local void @bump(ptr noalias nofree noundef align 4 captures(none) dereferenceable(4) %self, i32 noundef %k) ... {
start:
  %0 = load i32, ptr %self, align 4, !noundef !12
  %1 = add i32 %0, %k
  store i32 %1, ptr %self, align 4
  ret void
}
```

`noalias` on `%self` comes from `&mut self` being an exclusive borrow.

## Build

```sh
make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
make run
```
