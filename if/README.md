# `if`

`if cond { A } else { B }` evaluates the `bool` expression `cond` (no implicit truthiness: integers or
pointers are not accepted) and runs exactly one of the blocks. `if` is an *expression*: when an `else`
is present, both blocks must have the same type and the chosen block's value is the value of the whole
`if`. Without `else` the block must have type `()`. Edition 2024 also allows `if let` chains
(`if let Some(x) = a && x > 0`).

## Example

`max_of(a, b)` returns `if a > b { a } else { b }` - the `if` itself is the function's tail
expression, so no `return` and no temporary variable are needed. `main` passes `black_box`ed inputs and
prints `max_of(3, 7) = 7`.

## In LLVM IR

**O0** (`main.O0.ll`): a literal translation. The condition becomes an `icmp`, the `if` becomes a
conditional branch, each arm stores its value into the result slot `%_0`, and both arms join at `bb3`:

```llvm
define dso_local i32 @max_of(i32 %a, i32 %b) ... {
start:
  %_0 = alloca [4 x i8], align 4
  %_3 = icmp sgt i32 %a, %b
  br i1 %_3, label %bb1, label %bb2
bb2:
  store i32 %b, ptr %_0, align 4
  br label %bb3
bb1:
  store i32 %a, ptr %_0, align 4
  br label %bb3
bb3:
  %0 = load i32, ptr %_0, align 4
  ret i32 %0
}
```

`sgt` = *signed* greater-than, because the operands are `i32`; for `u32` you would see `ugt`.

**O2** (`main.O2.ll`): the branch is gone. LLVM recognises "pick the larger" and uses an intrinsic:

```llvm
define dso_local noundef i32 @max_of(i32 noundef %a, i32 noundef %b) ... {
start:
  %a.b = tail call i32 @llvm.smax.i32(i32 %a, i32 %b)
  ret i32 %a.b
}
```

So `if` is control flow (`br`) in principle, but because it is an expression with no side effects in
its arms the optimiser is free to turn it into branch-free code (`select`, `smax`, ...).

## Build

    make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
    make run
