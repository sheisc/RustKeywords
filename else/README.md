# `else`

`else` introduces the alternative block of an `if` (or `if let`) expression; it runs when the condition
is false (or the pattern does not match). `else if` is not a separate construct: it is just an `else`
whose block is another `if` expression, so a chain tests conditions in order and the first true one
wins. If an `if` is used as a value of non-`()` type, the `else` is mandatory. `else` is also used by
`let ... else { diverge }` (let-else), where the `else` block must diverge (`return`, `break`, panic...).

## Example

`classify(n)` returns 0 for negative, 1 for zero, 2 for positive using an `if / else if / else` chain.
The final `else` makes the chain exhaustive so it can be the function's value. Output:
`classify(-5, 0, 9) = (0, 1, 2)`.

## In LLVM IR

**O0**: each `else` is literally the *false* edge of a `br`. The `else if` produces a second test
(`bb2`) that is only reached when the first one failed; the last `else` is the false edge of that:

```llvm
start:
  %_0 = alloca [4 x i8], align 4
  %_2 = icmp slt i32 %n, 0
  br i1 %_2, label %bb1, label %bb2      ; false -> else
bb2:
  %_3 = icmp eq i32 %n, 0
  br i1 %_3, label %bb3, label %bb4      ; false -> final else
bb1:
  store i32 0, ptr %_0, align 4
  br label %bb5
bb4:
  store i32 2, ptr %_0, align 4
  br label %bb5
bb3:
  store i32 1, ptr %_0, align 4
  br label %bb5
bb5:
  %0 = load i32, ptr %_0, align 4
  ret i32 %0
```

**O2**: the chain becomes two nested `select`s. The ordering is preserved: the outer `select` (the
first `if`) takes priority over the inner one (the `else if`). LLVM even annotates the result with
`range(i32 0, 3)` since only 0, 1, 2 are possible:

```llvm
define dso_local noundef range(i32 0, 3) i32 @classify(i32 noundef %n) ... {
start:
  %_2 = icmp slt i32 %n, 0
  %0 = icmp eq i32 %n, 0
  %. = select i1 %0, i32 1, i32 2
  %_0.sroa.0.0 = select i1 %_2, i32 0, i32 %.
  ret i32 %_0.sroa.0.0
}
```

## Build

    make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
    make run
