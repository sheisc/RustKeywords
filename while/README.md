# `while`

`while cond { body }` evaluates the `bool` `cond` before each iteration and runs `body` while it is
true; if `cond` is false at the start the body runs zero times. `while let PAT = expr` loops as long as
the pattern matches. A `while` loop always has type `()` - `break` inside it cannot carry a value
(use `loop` for that). `break` and `continue` work as usual.

## Example

`gcd(a, b)` is Euclid's algorithm: `while b != 0 { t = a % b; a = b; b = t; }`, then returns `a`.
`gcd(48, 18) = 6`.

## In LLVM IR

**O0**: the condition is tested at the *top*, in its own header block `bb1`. True enters the body
(`bb2`), false leaves the loop (`bb4`). The body ends with a back edge to the header. Note the `%`
operator also gets a divide-by-zero check, even though the `while` condition already guarantees `b != 0`
- at O0 nothing is proven:

```llvm
bb1:                                   ; while header
  %_4 = load i32, ptr %b, align 4
  %_3 = icmp ne i32 %_4, 0
  br i1 %_3, label %bb2, label %bb4
bb4:                                   ; loop exit
  %_0 = load i32, ptr %a, align 4
  ret i32 %_0
bb2:
  ...
  %_8 = icmp eq i32 %_7, 0
  br i1 %_8, label %panic, label %bb3
bb3:
  %t = urem i32 %_6, %_7
  %_9 = load i32, ptr %b, align 4
  store i32 %_9, ptr %a, align 4
  store i32 %t, ptr %b, align 4
  br label %bb1                        ; back edge
```

**O2**: LLVM *rotates* the loop: the first `b != 0` test is hoisted to `start` as a guard, and the
condition for later iterations is checked at the *bottom* (`%t == 0`, since the new `b` is `t`). The
rem-by-zero panic disappeared because the `while` condition proves `b != 0`. `a`/`b` became `phi`s:

```llvm
start:
  %2 = icmp eq i32 %1, 0
  br i1 %2, label %bb4, label %bb3        ; zero iterations?
bb4:
  %a.sroa.0.0.lcssa = phi i32 [ %0, %start ], [ %b.sroa.0.04, %bb3 ]
  ret i32 %a.sroa.0.0.lcssa
bb3:
  %a.sroa.0.05 = phi i32 [ %b.sroa.0.04, %bb3 ], [ %0, %start ]
  %b.sroa.0.04 = phi i32 [ %t, %bb3 ], [ %1, %start ]
  %t = urem i32 %a.sroa.0.05, %b.sroa.0.04
  %3 = icmp eq i32 %t, 0
  br i1 %3, label %bb4, label %bb3
```

## Build

    make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
    make run
