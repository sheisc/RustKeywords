# `const`

`const NAME: T = expr;` declares a compile-time constant. Its initializer is evaluated by
the compiler (const evaluation; a failure such as overflow is a compile error), and the
value is *inlined* at every use - a `const` has no fixed address (each `&CONST` may yield
a fresh temporary, unlike a `static`). `const fn` marks a function that *may* be called in
const contexts; called at runtime, it's an ordinary function. `const` also appears in
`const { .. }` blocks, const generics (`<const N: usize>`), and `*const T` raw pointers.

## Example

`SECS_PER_HOUR` is computed by calling the `const fn minutes(60)` at compile time.
`to_secs(h, m)` uses that constant and also calls `minutes(m)` at runtime. Prints
`2h30m = 9000 s`.

## In LLVM IR

No global exists for `SECS_PER_MIN` or `SECS_PER_HOUR`: the names don't appear anywhere in
the `.ll` files. Even at O0 the computed value `3600` is an immediate operand, while
`minutes(m)` with a runtime argument is a real call:

```llvm
define dso_local i64 @to_secs(i64 %h, i64 %m) unnamed_addr #2 !guid !23 {
start:
  %0 = call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %h, i64 3600)
  ...
bb1:                                              ; preds = %start
; call main::minutes
  %_5 = call i64 @_RNvCs1jncfiK3wUw_4main7minutes(i64 %m)
```

And the `const fn` itself is a normal (internal) function with `60` inlined:

```llvm
define internal i64 @_RNvCs1jncfiK3wUw_4main7minutes(i64 %m) unnamed_addr #1 !guid !19 {
start:
  %0 = call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %m, i64 60)
```

At O2 `minutes` is inlined too:

```llvm
define dso_local noundef i64 @to_secs(i64 noundef %h, i64 noundef %m) unnamed_addr #3 !guid !18 {
start:
  %_3 = mul i64 %h, 3600
  %_4 = mul i64 %m, 60
  %_0 = add i64 %_4, %_3
  ret i64 %_0
}
```

## Build

    make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
    make run
