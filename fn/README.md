# `fn`

`fn` declares a function: a named item with typed parameters and an optional return type
(`-> T`; omitted means `()`). The body is a block whose final expression (without `;`) is the
return value; `return` exits early. Functions are items: they can be called before their
definition in the file, and their types (`fn(i32, i32) -> i32`) are first-class function pointers.

## Example

`src/main.rs` defines `add(a: i32, b: i32) -> i32` whose body is the tail expression `a + b`.
It is `#[unsafe(no_mangle)]` (symbol is just `@add`) and `#[inline(never)]` so it survives in the IR.
`main` passes `black_box`ed arguments so the call isn't constant-folded.

## In LLVM IR

A Rust `fn` becomes an LLVM `define`; parameters become SSA arguments, the tail expression a `ret`.
At O0 (dev profile, overflow checks on) `+` is checked:

```llvm
define dso_local i32 @add(i32 %a, i32 %b) unnamed_addr #2 !guid !21 {
start:
  %0 = call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 %a, i32 %b)
  %_3.0 = extractvalue { i32, i1 } %0, 0
  %_3.1 = extractvalue { i32, i1 } %0, 1
  br i1 %_3.1, label %panic, label %bb1

bb1:                                              ; preds = %start
  ret i32 %_3.0

panic:                                            ; preds = %start
  call void @_RNvNtNtCsiNekjdl96nZ_4core9panicking11panic_const24panic_const_add_overflow(...)
  unreachable
}
```

At O2 (release: no overflow checks, wrapping add) it is a single instruction:

```llvm
define dso_local noundef i32 @add(i32 noundef %a, i32 noundef %b) unnamed_addr #3 !guid !18 {
start:
  %_0 = add i32 %b, %a
  ret i32 %_0
}
```

`dso_local` + the plain name come from `no_mangle`; without it the symbol would be a mangled
`_R...` name with `internal` linkage. `noundef` records that Rust values are never uninitialized.

## Build

```sh
make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
make run
```
