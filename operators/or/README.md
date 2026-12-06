# `||` (logical OR)

`a || b` is the lazy (short-circuit) logical OR on `bool`: `a` is evaluated first,
and `b` is evaluated only if `a` is `false` - otherwise the result is already `true`.
In the [precedence table](https://doc.rust-lang.org/reference/expressions.html#expression-precedence) `||` binds looser than `&&` and the comparisons, and tighter only than ranges, assignment and `return`/closures; it is left-associative. It **cannot be overloaded** (there is no
`std::ops` trait for it, precisely because a method call would have to evaluate both operands);
the eager, overloadable `bool` version is `|`.

## Syntax and semantics of the example

```rust
pub fn check(x: u32) -> bool { x % 2 == 0 }

pub fn or_demo(a: bool, x: u32) -> bool {
    a || check(x)                    // check() runs only if a is `false`
}

pub fn or_guard(v: &[u32], i: usize) -> bool {
    i >= v.len() || v[i] == 0         // v[i] is never evaluated out of bounds
}

// main: or_guard(&[1, 0, 3], 7) returns true instead of panicking
```

| Syntax | Meaning |
|---|---|
| `a \|\| b` | both operands must be `bool` (no integer truthiness as in C); result is `bool` |
| `&[u32]` | a slice reference: pointer + length (a "fat" pointer) |
| `v.len()`, `v[i]` | slice length; indexing is bounds-checked and panics when out of range |
| `x % 2 == 0` | remainder, then comparison; `%`/`==` bind tighter than `\|\|` |
| `#[unsafe(no_mangle)]`, `#[inline(never)]`, `black_box`, `println!`, `fn main` | see [common boilerplate](../../README.md#common-boilerplate) |

Semantically identical to C/C++ `||` on `bool`; C++ lets you overload `operator||`, which loses
short-circuiting - Rust simply doesn't allow it.

## In HIR

`||` survives HIR unchanged (it is *not* desugared into `if`):

```
fn or_demo(a: bool, x: u32) -> bool { a || check(x) }
...
fn or_guard(v: &'_ [u32], i: usize) -> bool { i >= v.len() || v[i] == 0 }
```

## In MIR

MIR is where the laziness becomes visible: there is no `||` rvalue at all (compare `|`,
which is a `BitOr` rvalue). `||` is lowered to `switchInt` on the left operand; one
edge assigns the constant `true`, the other evaluates the right operand:

```
fn or_demo(_1: bool, _2: u32) -> bool {
    debug a => _1;
    debug x => _2;
    let mut _0: bool;

    bb0: {
        switchInt(copy _1) -> [0: bb2, otherwise: bb1];
    }

    bb1: {
        _0 = const true;
        goto -> bb3;
    }

    bb2: {
        _0 = check(copy _2) -> [return: bb3, unwind continue];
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
        _3 = Ge(copy _2, move _4);
        switchInt(move _3) -> [0: bb2, otherwise: bb1];
    }

    bb1: {
        _0 = const true;
        goto -> bb4;
    }

    bb2: {
        _6 = PtrMetadata(copy _1);
        _7 = Lt(copy _2, copy _6);
        assert(move _7, "index out of bounds: the length is {} but the index is {}", move _6, copy _2) -> [success: bb3, unwind continue];
    }
```

## In LLVM IR

At O0 the `switchInt` becomes `br i1`, and the result goes through a stack slot:

```llvm
define dso_local zeroext i1 @or_demo(i1 zeroext %a, i32 %x) unnamed_addr #2 !guid !26 {
start:
  %_0 = alloca [1 x i8], align 1
  br i1 %a, label %bb1, label %bb2
```

At O2 the stack slot is gone; the two paths merge in a `phi` (`true` from `start`, the call
result from the other block). The call can't be turned into a branch-free `select`, because
it must not run when not needed:

```llvm
define dso_local noundef zeroext i1 @or_demo(i1 noundef zeroext %a, i32 noundef %x) unnamed_addr #3 !guid !22 {
start:
  br i1 %a, label %bb3, label %bb2

bb2:                                              ; preds = %start
  %0 = tail call noundef zeroext i1 @check(i32 noundef %x)
  br label %bb3

bb3:                                              ; preds = %start, %bb2
  %_0.sroa.0.0 = phi i1 [ %0, %bb2 ], [ true, %start ]
  ret i1 %_0.sroa.0.0
}
```

In the guard, the O0 code compares `i` with the length twice (once for `||`, once for the bounds check) and
keeps a `panic_bounds_check` path. At O2 LLVM proves the second check redundant: no panic
path is left, only the `getelementptr` + `load` behind the first branch:

```llvm
define dso_local noundef zeroext i1 @or_guard(ptr noalias nofree noundef nonnull readonly align 4 captures(none) %v.0, i64 noundef range(i64 0, 2305843009213693952) %v.1, i64 noundef %i) unnamed_addr #4 !guid !23 {
start:
  %_3.not = icmp ult i64 %i, %v.1
  br i1 %_3.not, label %bb3, label %bb4

bb3:                                              ; preds = %start
  %0 = getelementptr inbounds nuw [4 x i8], ptr %v.0, i64 %i
  %_5 = load i32, ptr %0, align 4, !noundef !13
  %1 = icmp eq i32 %_5, 0
  br label %bb4

bb4:                                              ; preds = %start, %bb3
  %_0.sroa.0.0 = phi i1 [ %1, %bb3 ], [ true, %start ]
  ret i1 %_0.sroa.0.0
}
```

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
