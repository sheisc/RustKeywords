# `true`

`true` is one of the two literals of the primitive type `bool` (a keyword, not a
constant or enum variant). A `bool` is one byte whose only valid bit patterns are
`0x00` (`false`) and `0x01` (`true`); any other value is undefined behavior. `true as u8`
is `1`. Conditions in `if`/`while` must be `bool` - there's no truthiness for integers.

## Syntax and semantics of the example

```rust
pub fn is_adult(age: u32) -> bool {
    if age >= 18 {          // `if` needs a bool; no parentheses, braces mandatory
        return true;        // early return with the literal `true`
    }
    false                   // tail expression: the value when the `if` didn't return
}

fn main() {
    let a = is_adult(black_box(20));
    println!("is_adult(20) = {a}, true as u8 = {}", true as u8);
}
```

| Syntax | Meaning |
|---|---|
| `fn is_adult(age: u32) -> bool` | function taking a `u32` (`uint32_t`), returning `bool` |
| `age >= 18` | comparison, type `bool`; `18` is inferred as `u32` |
| `if cond { .. }` | `if` without `else` has type `()`, so it is used here as a statement |
| `return true;` | explicit early return (as in C) |
| `false` (no `;`) | the block's final expression is the function result |
| `let a = ..` | immutable binding, type `bool` inferred |
| `true as u8` | primitive cast: `1` |
| `{a}` / `{}` | format placeholders: captured variable / next positional argument |
| `#[unsafe(no_mangle)]`, `#[inline(never)]`, `black_box`, `println!` | see [common boilerplate](../README.md#common-boilerplate) |

## In HIR

HIR (High-level IR) is the source after name resolution and desugaring (macros expanded,
`for`/`while`/`if let` lowered); type checking runs on it, but the inferred types live in
side tables, so the HIR printout still looks untyped. `true` is just a literal and is unchanged:

```
fn is_adult(age: u32)
    ->
        bool {
    if age >= 18 {
        return true; // the literal `true`
    }
    false
}
```

Literals look the same in HIR as in the source; nothing is desugared for `bool`. The
`println!` call is expanded, though, and the argument `true as u8` is evaluated into the
macro's temporary tuple: `super let args = (&(true as u8), &a);`. Note that the
arguments are reordered by the format machinery (`args.1` is printed first). In MIR below,
`true` becomes the operand `const true` and the `if` becomes a `switchInt`.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) `true` is just the constant operand
`const true` assigned to the return place `_0`:

```
fn is_adult(_1: u32) -> bool {
    debug age => _1;
    let mut _0: bool;
    let mut _2: bool;

    bb0: {
        _2 = Ge(copy _1, const 18_u32);
        switchInt(move _2) -> [0: bb2, otherwise: bb1];
    }

    bb1: {
        _0 = const true;
        goto -> bb3;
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

`_1` is `age`, `_2` a temporary for the condition. `switchInt` on a `bool` treats it as an
integer: `0` (false) goes to `bb2`, anything else (`otherwise`, i.e. `true`) to `bb1`.
`return;` and the tail expression `false` both become "write `_0`, then `goto` the single
`return` block".

## In LLVM IR

A `bool` value in a register is `i1` (`true` = `1`); in memory it is an `i8` (`1`), and
it's converted with `trunc nuw` on load. At O0, the MIR return place `_0` becomes a
one-byte stack slot, so `_0 = const true` is literally `store i8 1`, and `switchInt`
becomes a `br`:

```llvm
define dso_local zeroext i1 @is_adult(i32 %age) unnamed_addr #2 !guid !21 {
start:
  %_0 = alloca [1 x i8], align 1
  %_2 = icmp uge i32 %age, 18
  br i1 %_2, label %bb1, label %bb2

bb2:                                              ; preds = %start
  store i8 0, ptr %_0, align 1
  br label %bb3

bb1:                                              ; preds = %start
  store i8 1, ptr %_0, align 1
  br label %bb3

bb3:                                              ; preds = %bb1, %bb2
  %0 = load i8, ptr %_0, align 1
  %1 = trunc nuw i8 %0 to i1
  ret i1 %1
}
```

`zeroext i1` tells the ABI the result is passed as a zero-extended byte (0 or 1).
At O2 LLVM sees "if cond then true else false" is just `cond`, so the literal disappears
into the comparison result:

```llvm
define dso_local noundef zeroext i1 @is_adult(i32 noundef %age) unnamed_addr #3 !guid !19 {
start:
  %_2 = icmp ugt i32 %age, 17
  ret i1 %_2
}
```

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
