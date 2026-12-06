# `_`

`_` is the wildcard pattern: it matches any value and binds nothing - so the value is
not moved or borrowed by the pattern. It's used for ignored tuple fields `(0, _)`,
catch-all `match` arms, ignored parameters `|_| ..`, and `let _ = expr;` (which, unlike
`let _x = expr;`, does not keep the value alive: a temporary is dropped at the end of the
statement). In type position `_` asks the compiler to infer the type (`Vec<_>`), in
`use Trait as _` it imports a trait without a name, and in literals like `1_000` it's a
digit separator. All of these are compile-time only.

## Example

`classify((x, y))` matches `(0, 0)`, then `(0, _) | (_, 0)` ("one coordinate is zero,
the other anything"), then the catch-all `_`. `main` also shows `let _ =`, a `Vec<_>`
inferred type and `1_000`, printing `[1, 1, 2]`.

## In LLVM IR

A wildcard generates *no* test: it only means "don't inspect this". The match compiles
to comparisons of exactly the fields that real patterns name; every `_` is a missing
compare. At O0 (one `store` per arm into the result slot):

```llvm
define dso_local i32 @classify(i32 %p.0, i32 %p.1) unnamed_addr #2 !guid !80 {
start:
  %_0 = alloca [4 x i8], align 4
  %0 = icmp eq i32 %p.0, 0
  br i1 %0, label %bb2, label %bb1

bb2:                                              ; preds = %start
  %1 = icmp eq i32 %p.1, 0
  br i1 %1, label %bb5, label %bb4

bb1:                                              ; preds = %start
  %2 = icmp eq i32 %p.1, 0
  br i1 %2, label %bb4, label %bb3
  ...
bb3:                                              ; preds = %bb1
  store i32 2, ptr %_0, align 4
  br label %bb6
}
```

The catch-all `_ => 2` is not a test at all - it is simply the fall-through block
(`bb3`) reached when no other arm matched. At O2 the arms collapse into a `phi`:

```llvm
bb6:                                              ; preds = %bb1, %bb2, %bb4
  %_0.sroa.0.0 = phi i32 [ 0, %bb2 ], [ 1, %bb4 ], [ 2, %bb1 ]
  ret i32 %_0.sroa.0.0
```

`Vec<_>` and `1_000` leave nothing special in the IR: they are resolved to `Vec<u32>` and
the constant `1000` before codegen.

## Build

    make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
    make run
