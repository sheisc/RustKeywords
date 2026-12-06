# `macro_rules`

`macro_rules!` defines a *declarative macro*: a list of `(pattern) => { expansion }` rules matched
against the invocation's tokens. Fragments such as `$x:expr`, `$t:ty`, `$i:ident` capture syntax,
and `$( ... ),*` repeats. Expansion happens at compile time, before name resolution and type
checking finish; macros may recurse and are hygienic for local variables. (Strictly, `macro_rules`
is not a reserved keyword but a built-in macro-definition form.)

## Example

`sum!` has a base rule `() => 0` and a recursive rule that peels off the head expression.
In `sum3`, `sum!(a, b, c)` expands to `a + (b + (c + 0))` - ordinary code, then type-checked.

## In LLVM IR

The macro itself leaves nothing: no symbol named `sum` exists in either .ll file (the only
matches are the `"sum = "` format string and `@sum3`). What you see is the *expanded* code.
At O0 the right-nested shape of the expansion is literally visible: `c + 0` first, then `b + _`,
then `a + _`, each with debug-profile overflow checks:

```llvm
define dso_local i32 @sum3(i32 %a, i32 %b, i32 %c) ... {
start:
  %0 = call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 %c, i32 0)
  ...
  %1 = call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 %b, i32 %_6.0)
  ...
  %2 = call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 %a, i32 %_7.0)
  ...
panic:
  call void @..panic_const_add_overflow(ptr align 8 @alloc_a140...) #8
```

At O2 (no overflow checks in release) the `+ 0` vanishes and the adds are reassociated:

```llvm
define dso_local noundef i32 @sum3(i32 noundef %a, i32 noundef %b, i32 noundef %c) ... {
start:
  %_4 = add i32 %b, %a
  %_0 = add i32 %_4, %c
  ret i32 %_0
}
```

That is identical to writing `a + b + c` by hand: macros have zero runtime cost because they are
pure source-to-source rewriting.

## Build

    make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
    make run
