# `mut`

`mut` has two roles. In a binding (`let mut x`, `fn f(mut x: T)`, `ref mut` in a pattern)
it permits the binding to be reassigned or mutably borrowed. In a type, `&mut T` is a
*mutable reference*: an exclusive borrow through which the target may be written; while
it is live, no other reference to that place may be used (`*mut T` is the raw-pointer
equivalent without those guarantees). `mut` on a binding is purely a compile-time
permission check; `&mut T`'s exclusivity is also passed to LLVM as aliasing information.

## Example

- `bump(counter: &mut i32, by)` writes through an exclusive reference.
- `sum_to(n)` uses two `let mut` locals in a `while` loop.
- `main` declares `let mut c` because `&mut c` requires a mutable binding. Prints
  `c = 15, sum_to(10) = 55`.

## In LLVM IR

**`let mut` at O0**: each mutable local gets a stack slot (`alloca`) and every
read/assignment is a `load`/`store`:

```llvm
define dso_local i32 @sum_to(i32 %n) unnamed_addr #2 !guid !26 {
start:
  %i = alloca [4 x i8], align 4
  %total = alloca [4 x i8], align 4
  store i32 0, ptr %total, align 4
  store i32 1, ptr %i, align 4
  br label %bb1
  ...
bb3:                                              ; preds = %bb2
  store i32 %_7.0, ptr %total, align 4
  %1 = load i32, ptr %i, align 4
  %_8.0 = add i32 %1, 1
  %_8.1 = icmp ult i32 %_8.0, %1
  br i1 %_8.1, label %panic1, label %bb4
```

(Unsigned overflow checks appear as `add` + `icmp ult` + panic branch.) At O2, SROA
removes the stack slots: `total`/`i` become `phi` nodes (`%total.sroa.0.06`,
`%i.sroa.0.05`), and the loop is even vectorized. So `mut` on a binding leaves no trace
in optimized code - it only allowed the reassignment.

**`&mut T`**: it's just a `ptr`. At O2 rustc adds `noalias` (exclusivity) and
`dereferenceable(4)` (a valid, non-null reference) to the parameter:

```llvm
define dso_local void @bump(ptr noalias nofree noundef align 4 captures(none) dereferenceable(4) %counter, i32 noundef %by) unnamed_addr #3 !guid !18 {
start:
  %0 = load i32, ptr %counter, align 4, !noundef !12
  %1 = add i32 %0, %by
  store i32 %1, ptr %counter, align 4
  ret void
}
```

The O0 signature is only `ptr align 4 %counter`; the aliasing attributes are emitted for
the optimizer, which is off at O0.

## Build

    make        # builds ./main, main.O0.ll (unoptimized), main.O2.ll (optimized)
    make run
