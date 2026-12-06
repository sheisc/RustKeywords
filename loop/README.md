# `loop`

`loop { body }` is an unconditional infinite loop. It is left only by `break` (of this loop or via a
label), `return`, or a panic. Unlike `while`/`for`, a `loop` is an expression whose value comes from
`break value`; every `break` must supply the same type. A `loop` with no `break` has type `!` (never),
which the compiler knows diverges - this is why `loop` is preferred over `while true`.

## Example

`next_pow2(n)` doubles `p` from 1 until `p >= n`, then `break p` makes `p` the value of the `loop`,
which is also the function's tail expression. `next_pow2(100) = 128`.

## In LLVM IR

**O0**: the loop header `bb1` is a block that the body jumps back to unconditionally (`br label %bb1`).
There is no loop condition of its own - the only exit is the `if ... { break p; }` branch to `bb2`,
which loads `p` and returns it (the break value). Debug builds check `p *= 2` for overflow:

```llvm
start:
  %p = alloca [4 x i8], align 4
  store i32 1, ptr %p, align 4
  br label %bb1
bb1:                                  ; loop header
  %_4 = load i32, ptr %p, align 4
  %_3 = icmp uge i32 %_4, %n
  br i1 %_3, label %bb2, label %bb3   ; true -> break
bb3:
  %0 = load i32, ptr %p, align 4
  %1 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %0, i32 2)
  ...
  br i1 %_5.1, label %panic, label %bb4
bb2:                                  ; break p
  %_0 = load i32, ptr %p, align 4
  ret i32 %_0
bb4:
  store i32 %_5.0, ptr %p, align 4
  br label %bb1                       ; back edge: loop again
```

**O2**: the stack slot is replaced by a `phi` (SSA loop variable), the multiply by 2 becomes `shl`, and
the overflow check is gone (release profile has no overflow checks):

```llvm
bb1:
  %p.sroa.0.0 = phi i32 [ 1, %start ], [ %0, %bb1 ]
  %_2.not = icmp ult i32 %p.sroa.0.0, %n
  %0 = shl i32 %p.sroa.0.0, 1
  br i1 %_2.not, label %bb1, label %bb2
bb2:
  ret i32 %p.sroa.0.0
```

A self-loop `bb1 -> bb1` plus one exit: that is all `loop` + `break` is at the machine level.

## Build

    make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
    make run
