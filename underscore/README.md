# `_`

`_` is the wildcard pattern: it matches any value and binds nothing - so the value is
not moved or borrowed by the pattern. It's used for ignored tuple fields `(0, _)`,
catch-all `match` arms, ignored parameters `|_| ..`, and `let _ = expr;` (which, unlike
`let _x = expr;`, does not keep the value alive: a temporary is dropped at the end of the
statement). In type position `_` asks the compiler to infer the type (`Vec<_>`), in
`use Trait as _` it imports a trait without a name, and in literals like `1_000` it's a
digit separator. All of these are compile-time only.

## Syntax and semantics of the example

```rust
pub fn classify(p: (i32, i32)) -> u32 {
    match p {                           // like `switch`, but on patterns; must be exhaustive
        (0, 0) => 0,                    // literal patterns in a tuple pattern
        (0, _) | (_, 0) => 1,           // `|` = alternatives; `_` = any value
        _ => 2,                         // catch-all arm
    }                                   // the `match` is the tail expression
}

fn main() {
    let _ = black_box(1_000);           // evaluate, bind nothing; `1_000` == 1000
    let v: Vec<_> = (0..3).map(|i| classify(black_box((i, 1 - i)))).collect();
    println!("{v:?}");                  // [1, 1, 2]
}
```

| Syntax | Meaning |
|---|---|
| `(i32, i32)` | tuple type, passed by value (like `std::pair<int32_t,int32_t>`) |
| `match p { PAT => EXPR, .. }` | arms are tried top to bottom; the compiler rejects non-exhaustive matches; `match` is an expression whose value is the chosen arm |
| `PAT \| PAT` | or-pattern |
| `let v: Vec<_>` | type annotation; `Vec<T>` is a growable heap array (`std::vector`), `_` = "infer T" (here `u32`) |
| `0..3` | half-open range `0, 1, 2` (an iterator) |
| `.map(\|i\| ..)` | method call taking a closure (lambda) `\|i\| expr`, like `[](auto i){ return ..; }` |
| `.collect()` | consume the iterator into a collection; the target type comes from `Vec<_>` |
| `{v:?}` | `Debug` formatting of the vector |
| `#[unsafe(no_mangle)]`, `#[inline(never)]`, `black_box`, `println!` | see [common boilerplate](../README.md#common-boilerplate) |

`v` owns heap memory and is freed automatically at the end of `main` (RAII).

## In HIR

HIR (High-level IR) is the source after name resolution and desugaring (macros expanded,
`for`/`while`/`if let` lowered); type checking runs on it, but the inferred types live in
side tables, so the HIR printout still looks untyped. `_` survives in patterns and types:

```
    match p {
        (0, 0) => 0,
        (0, _) | (_, 0) => 1,
         // `_`: "any value here, I don't care"
            _ => 2,
    } // catch-all arm
...
    let _ =
        black_box(1000); // `let _ =` does not bind: the value is dropped immediately
    let v: Vec<_> =
        Range { start: 0, end: 3
                    }.map(|i| classify(black_box((i, 1 - i)))).collect();
```

Wildcard patterns `_` and the inferred type `Vec<_>` are kept as written; the inferred
`u32` is stored in side tables, not printed. The digit separator is gone: `1_000` was
only lexical, so HIR prints the literal as `1000`. The range `0..3` is desugared into the
struct literal `Range { start: 0, end: 3 }`. In MIR below, a `_` arm produces no test at
all - it is just the `otherwise` edge of a `switchInt`.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) The `match` is compiled into a
decision tree of `switchInt`s on the tuple fields `_1.0` / `_1.1`. A `_` produces *no* test: it is
simply the `otherwise` edge:

```
fn classify(_1: (i32, i32)) -> u32 {
    debug p => _1;
    let mut _0: u32;

    bb0: {
        switchInt(copy (_1.0: i32)) -> [0: bb2, otherwise: bb1];
    }

    bb1: {
        switchInt(copy (_1.1: i32)) -> [0: bb4, otherwise: bb3];
    }

    bb2: {
        switchInt(copy (_1.1: i32)) -> [0: bb5, otherwise: bb4];
    }

    bb3: {
        _0 = const 2_u32;
        goto -> bb6;
    }
```

`bb3` (`_ => 2`) is reached only via `otherwise` edges, and the or-pattern `(0, _) | (_, 0)`
shares one block `bb4` (`_0 = const 1_u32`). In `main`, `let _ =` gets a nameless
temporary - there is no `debug` line for it, while `v` has one - and `1_000` is already
plain `1000`:

```
    bb0: {
        _1 = std::hint::black_box::<i32>(const 1000_i32) -> [return: bb1, unwind continue];
    }
```

`Vec<_>` is resolved to `Vec<u32>` (`let _2: std::vec::Vec<u32>;`), and the vector is
freed at the end with `drop(_2) -> [return: bb7, unwind continue];`.

## In LLVM IR

Each MIR `switchInt` on one value with one case becomes an `icmp` + `br`; still no compare
for any `_`. At O0 the return place `_0` is an `alloca` with one `store` per arm:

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

The tuple argument is split into two scalars `%p.0`, `%p.1`. At O2 the arms collapse
into a `phi`:

```llvm
bb6:                                              ; preds = %bb1, %bb2, %bb4
  %_0.sroa.0.0 = phi i32 [ 0, %bb2 ], [ 1, %bb4 ], [ 2, %bb1 ]
  ret i32 %_0.sroa.0.0
```

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
