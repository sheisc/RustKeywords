# `let`

`let` introduces new variable bindings in the current block scope. It takes an
irrefutable *pattern* (`let x = ..`, `let (a, b) = ..`), and optionally a type
(`let x: i32 = ..`). Bindings are immutable unless written `let mut`. A later `let`
with the same name *shadows* the earlier binding: it creates a new variable (it may
even have a different type) rather than mutating the old one. `let PAT = EXPR else { .. };`
(let-else) and `if let` / `while let` accept refutable patterns.

## Example

`hypot_sq(a, b)` binds `aa` and `bb`, destructures a tuple with `let (x, y) = ..`, and
then shadows `aa` with a new binding holding `x + y`. `main` passes `black_box`ed
inputs so the call isn't constant-folded, and prints `25`.

## In LLVM IR

A binding is just a name for a value; `let` itself emits no instruction. Even at
O0, rustc's MIR passes turn these immutable, non-borrowed locals into plain SSA values
(no `alloca`). What you do see at O0 is the dev profile's overflow checks:

```llvm
define dso_local i32 @hypot_sq(i32 %a, i32 %b) unnamed_addr #2 !guid !23 {
start:
  %0 = call { i32, i1 } @llvm.smul.with.overflow.i32(i32 %a, i32 %a)
  %_4.0 = extractvalue { i32, i1 } %0, 0
  %_4.1 = extractvalue { i32, i1 } %0, 1
  br i1 %_4.1, label %panic, label %bb1
  ...
bb2:                                              ; preds = %bb1
  %2 = call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 %_4.0, i32 %_6.0)
  ...
bb3:                                              ; preds = %bb2
  ret i32 %_10.0
```

The tuple `(x, y)` never exists in memory: destructuring is resolved at compile time.

At O2 (no overflow checks in release) the binding names survive as SSA value names.
Note the shadowed `aa` became `%aa1` - a distinct value, not an overwrite of `%aa`:

```llvm
define dso_local noundef i32 @hypot_sq(i32 noundef %a, i32 noundef %b) unnamed_addr #3 !guid !18 {
start:
  %aa = mul i32 %a, %a
  %bb = mul i32 %b, %b
  %aa1 = add i32 %bb, %aa
  ret i32 %aa1
}
```

## Build

    make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
    make run
