# `&&` (logical AND)

`a && b` is the lazy (short-circuit) logical AND on `bool`: `a` is evaluated first,
and `b` is evaluated only if `a` is `true` - otherwise the result is already `false`.
In the [precedence table](https://doc.rust-lang.org/reference/expressions.html#expression-precedence) `&&` binds tighter than `||` and looser than the comparisons (`a == b && c < d` needs no parentheses); it is left-associative. It **cannot be overloaded** (there is no
`std::ops` trait for it, precisely because a method call would have to evaluate both operands);
the eager, overloadable `bool` version is `&`.

## Syntax and semantics of the example

```rust
pub fn check(x: u32) -> bool { x % 2 == 0 }

pub fn and_demo(a: bool, x: u32) -> bool {
    a && check(x)                    // check() runs only if a is `true`
}

pub fn and_guard(v: &[u32], i: usize) -> bool {
    i < v.len() && v[i] == 0         // v[i] is never evaluated out of bounds
}

// main: and_guard(&[1, 0, 3], 7) returns false instead of panicking
```

| Syntax | Meaning |
|---|---|
| `a && b` | both operands must be `bool` (no integer truthiness as in C); result is `bool` |
| `&[u32]` | a slice reference: pointer + length (a "fat" pointer) |
| `v.len()`, `v[i]` | slice length; indexing is bounds-checked and panics when out of range |
| `x % 2 == 0` | remainder, then comparison; `%`/`==` bind tighter than `&&` |
| `#[unsafe(no_mangle)]`, `#[inline(never)]`, `black_box`, `println!`, `fn main` | see [common boilerplate](../../README.md#common-boilerplate) |

Semantically identical to C/C++ `&&` on `bool`; C++ lets you overload `operator&&`, which loses
short-circuiting - Rust simply doesn't allow it.

## In HIR

`&&` survives HIR unchanged (it is *not* desugared into `if`):

```
fn and_demo(a: bool, x: u32) -> bool { a && check(x) }
...
fn and_guard(v: &'_ [u32], i: usize) -> bool { i < v.len() && v[i] == 0 }
```

## In MIR

MIR is where the laziness becomes visible: there is no `&&` rvalue at all (compare `&`,
which is a `BitAnd` rvalue). `&&` is lowered to `switchInt` on the left operand; one
edge assigns the constant `false`, the other evaluates the right operand:

```
fn and_demo(_1: bool, _2: u32) -> bool {
    debug a => _1;
    debug x => _2;
    let mut _0: bool;

    bb0: {
        switchInt(copy _1) -> [0: bb2, otherwise: bb1];
    }

    bb1: {
        _0 = check(copy _2) -> [return: bb3, unwind continue];
    }

    bb2: {
        _0 = const false;
        goto -> bb3;
    }

    bb3: {
        return;
    }
}
```

In the guard, the bounds-check `assert` sits in a block that is reached only when the
comparison allowed it:

```
    bb0: {
        _4 = PtrMetadata(copy _1);
        _3 = Lt(copy _2, move _4);
        switchInt(move _3) -> [0: bb2, otherwise: bb1];
    }

    bb1: {
        _6 = PtrMetadata(copy _1);
        _7 = Lt(copy _2, copy _6);
        assert(move _7, "index out of bounds: the length is {} but the index is {}", move _6, copy _2) -> [success: bb3, unwind continue];
    }

    bb2: {
        _0 = const false;
        goto -> bb4;
    }
```

## In LLVM IR

At O0 the `switchInt` becomes `br i1`, and the result goes through a stack slot:

```llvm
define dso_local zeroext i1 @and_demo(i1 zeroext %a, i32 %x) unnamed_addr #2 !guid !25 {
start:
  %_0 = alloca [1 x i8], align 1
  br i1 %a, label %bb1, label %bb2
```

At O2 the stack slot is gone; the two paths merge in a `phi` (`false` from `start`, the call
result from the other block). The call can't be turned into a branch-free `select`, because
it must not run when not needed:

```llvm
define dso_local noundef zeroext i1 @and_demo(i1 noundef zeroext %a, i32 noundef %x) unnamed_addr #3 !guid !21 {
start:
  br i1 %a, label %bb1, label %bb3

bb1:                                              ; preds = %start
  %0 = tail call noundef zeroext i1 @check(i32 noundef %x)
  br label %bb3

bb3:                                              ; preds = %start, %bb1
  %_0.sroa.0.0 = phi i1 [ %0, %bb1 ], [ false, %start ]
  ret i1 %_0.sroa.0.0
}
```

In the guard, the O0 code compares `i` with the length twice (once for `&&`, once for the bounds check) and
keeps a `panic_bounds_check` path. At O2 LLVM proves the second check redundant: no panic
path is left, only the `getelementptr` + `load` behind the first branch:

```llvm
define dso_local noundef zeroext i1 @and_guard(ptr noalias nofree noundef nonnull readonly align 4 captures(none) %v.0, i64 noundef range(i64 0, 2305843009213693952) %v.1, i64 noundef %i) unnamed_addr #4 !guid !22 {
start:
  %_3 = icmp ult i64 %i, %v.1
  br i1 %_3, label %bb1, label %bb3

bb1:                                              ; preds = %start
  %0 = getelementptr inbounds nuw [4 x i8], ptr %v.0, i64 %i
  %_5 = load i32, ptr %0, align 4, !noundef !13
  %1 = icmp eq i32 %_5, 0
  br label %bb3

bb3:                                              ; preds = %start, %bb1
  %_0.sroa.0.0 = phi i1 [ %1, %bb1 ], [ false, %start ]
  ret i1 %_0.sroa.0.0
}
```

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
