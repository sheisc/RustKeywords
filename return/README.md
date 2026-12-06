# `return`

`return expr` exits the current function (or closure) immediately, giving `expr` as its result; a bare
`return` means `return ()`. The last expression of a function body (without a trailing `;`) is already
an implicit return, so idiomatic Rust uses `return` mainly for *early* exits. Before returning, values
owned by the function are dropped. `return` has type `!` (never). Inside an `async` block it returns
from the block, not the enclosing function; the `?` operator is essentially a conditional early `return`.

## Example

`safe_div(a, b)` does `if b == 0 { return -1; }` and otherwise yields `a / b` as its tail expression.
Output: `safe_div(10,3), safe_div(1,0) = (3, -1)`.

## In LLVM IR

**O0**: rustc lowers *every* function to a single `ret`. Both the early `return -1` and the implicit
tail return store into the return slot `%_0` and branch to the one exit block `bb5`:

```llvm
start:
  %_0 = alloca [4 x i8], align 4
  %_3 = icmp eq i32 %b, 0
  br i1 %_3, label %bb1, label %bb2
...
bb1:                                    ; return -1;
  store i32 -1, ptr %_0, align 4
  br label %bb5
...
bb4:                                    ; a / b (tail expression)
  %0 = sdiv i32 %a, %b
  store i32 %0, ptr %_0, align 4
  br label %bb5
...
bb5:                                    ; the only `ret`
  %1 = load i32, ptr %_0, align 4
  ret i32 %1
```

At O0 the `/` also re-checks `b == 0` (`panic_const_div_by_zero`) and checks `i32::MIN / -1`
(`panic_const_div_overflow`).

**O2**: the return slot becomes a `phi` in the exit block, one incoming value per return path
(`-1` from the early `return`, `%1` from the division). The redundant divide-by-zero check is removed
because the early `return` proves `b != 0`; the `MIN / -1` check stays because it is not an
overflow-check (it is always on, even in release):

```llvm
start:
  %0 = icmp eq i32 %b, 0
  br i1 %0, label %bb4, label %bb2
bb2:
  %_3 = icmp eq i32 %b, -1
  %_4 = icmp eq i32 %a, -2147483648
  %_5 = and i1 %_4, %_3
  br i1 %_5, label %panic, label %bb3
bb4:
  %_0.sroa.0.0 = phi i32 [ %1, %bb3 ], [ -1, %start ]
  ret i32 %_0.sroa.0.0
bb3:
  %1 = sdiv i32 %a, %b
  br label %bb4
```

## Build

    make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
    make run
