# `false`

`false` is one of the two literals of the primitive type `bool`. A `bool` occupies one
byte; `false` is the bit pattern `0x00` (and `true` is `0x01`; other patterns are
undefined behavior). `false as u8` is `0`, and `bool::default()` is `false`.

## Syntax and semantics of the example

```rust
pub fn has_zero(xs: &[i32]) -> bool {
    let mut found = false;     // mutable binding initialized with the literal
    for &x in xs {             // iterate the slice; pattern `&x` copies each i32 out
        if x == 0 {
            found = true;      // reassignment (needs `mut`)
        }
    }
    found                      // tail expression = return value
}

fn main() {
    let r = has_zero(black_box(&[3, 1, 4]));
    println!("has_zero([3,1,4]) = {r}, false as u8 = {}", false as u8);
}
```

| Syntax | Meaning |
|---|---|
| `&[i32]` | slice reference: a fat pointer (data pointer + length), like `std::span<const int32_t>` |
| `let mut found = false;` | reassignable `bool` binding |
| `for PAT in EXPR { .. }` | loop over an iterator; `xs` (a `&[i32]`) yields `&i32` items |
| `&x` | reference pattern: matches `&i32` and binds `x: i32` (a copy) |
| `x == 0` | comparison giving `bool` |
| `&[3, 1, 4]` | reference to an array literal `[i32; 3]`, coerced to `&[i32]` |
| `false as u8` | primitive cast: `0` |
| `#[unsafe(no_mangle)]`, `#[inline(never)]`, `black_box`, `println!` | see [common boilerplate](../README.md#common-boilerplate) |

## In HIR

HIR (High-level IR) is the source after name resolution and desugaring (macros expanded,
`for`/`while`/`if let` lowered); type checking runs on it, but the inferred types live in
side tables, so the HIR printout still looks untyped. `false` itself is unchanged, but the `for` loop around it is desugared:

```
    let mut found = false; // start with the literal `false`
    {
        let _t =
            match into_iter(xs) {
                mut iter =>
                    loop {
                        match next(&mut iter) {
                            None {} => break,
                            Some {  0: &x } => { if x == 0 { found = true; } }
                        }
                    },
            };
        _t
    };
    found
```

The literals `false` / `true` look exactly as in the source. The `for &x in xs` loop has
become `match into_iter(xs) { mut iter => loop { match next(&mut iter) { .. } } }`, and the
pattern `&x` is now the payload of `Some {  0: &x }`. The parameter type is printed as
`&'_ [i32]` (elided lifetime made explicit). In MIR below, `false` is `const false` and
`into_iter`/`next` are real calls with their own basic blocks.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) `false` is the constant operand
`const false`. `found` is `let mut _2`; the `for` loop is desugared into explicit
`IntoIterator::into_iter` / `Iterator::next` calls and a `match` on the returned
`Option<&i32>`:

```
fn has_zero(_1: &[i32]) -> bool {
    debug xs => _1;
    let mut _0: bool;
    let mut _2: bool;
    ...
    bb0: {
        _2 = const false;
        _3 = <&[i32] as IntoIterator>::into_iter(copy _1) -> [return: bb1, unwind continue];
    }
    ...
    bb2: {
        _6 = &mut _4;
        _5 = <std::slice::Iter<'_, i32> as Iterator>::next(copy _6) -> [return: bb3, unwind continue];
    }

    bb3: {
        _7 = discriminant(_5);
        switchInt(move _7) -> [0: bb6, 1: bb5, otherwise: bb4];
    }
    ...
    bb5: {
        _10 = no_retag copy ((_5 as Some).0: &i32);
        _8 = copy (*_10);
        _9 = Eq(copy _8, const 0_i32);
        switchInt(move _9) -> [0: bb2, otherwise: bb7];
    }

    bb6: {
        _0 = copy _2;
        return;
    }

    bb7: {
        _2 = const true;
        goto -> bb2;
    }
}
```

- Calls end a block: `-> [return: bb1, unwind continue]`.
- `&mut _4` borrows the iterator for `next`.
- `discriminant(_5)` reads the `Option` tag: `0` = `None` -> `bb6` (return `found`),
  `1` = `Some` -> `bb5`.
- `(*_10)` copies the `i32` out (the `&x` pattern); `switchInt` on the `bool` `_9`
  treats `0` as `false`.

## In LLVM IR

At O0, the MIR local `found` is a one-byte stack slot; `_2 = const false` is `store i8 0`,
and reading it back is a load plus `trunc nuw` to `i1`:

```llvm
define dso_local zeroext i1 @has_zero(ptr align 4 %xs.0, i64 %xs.1) unnamed_addr #2 !guid !24 {
start:
  %_5 = alloca [8 x i8], align 8
  %iter = alloca [16 x i8], align 8
  %found = alloca [1 x i8], align 1
  store i8 0, ptr %found, align 1
  ...
bb6:                                              ; preds = %bb2
  %7 = load i8, ptr %found, align 1
  %_0 = trunc nuw i8 %7 to i1
  ret i1 %_0
  ...
bb7:                                              ; preds = %bb5
  store i8 1, ptr %found, align 1
  br label %bb2
```

The slice `&[i32]` is passed as two arguments (`%xs.0` pointer, `%xs.1` length). At O2
the slot is promoted to SSA and `false` appears directly as the `i1` constant `false` - as
the initial value of the loop `phi`s and as the result for an empty slice (the loop is
also vectorized; trimmed here):

```llvm
bb5.preheader6:                                   ; preds = %bb5.preheader, %middle.block
  %found.sroa.0.03.ph = phi i1 [ false, %bb5.preheader ], [ %13, %middle.block ]
  ...
bb5:                                              ; preds = %bb5.preheader6, %bb5
  ...
  %14 = icmp eq i32 %x, 0
  %spec.select = select i1 %14, i1 true, i1 %found.sroa.0.03
  ...
bb4:                                              ; preds = %bb5, %middle.block, %start
  %found.sroa.0.0.lcssa = phi i1 [ false, %start ], [ %13, %middle.block ], [ %spec.select, %bb5 ]
  ret i1 %found.sroa.0.0.lcssa
```

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
