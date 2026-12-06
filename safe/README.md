# `safe`

In edition 2024 every `extern` block must be written `unsafe extern "C" { ... }`: declaring foreign
items is an unchecked promise that the signatures match the real ABI. Inside such a block, each
item may be qualified `safe` or `unsafe` (default: `unsafe`). A `safe fn` can be called from safe
code with no `unsafe { }` block; a `safe static` can be read without one. `safe` is a contextual
keyword, only meaningful in this position (stable since Rust 1.82). The author of the block vouches
that the function is sound for *all* argument values.

## Syntax and semantics of the example

```rust
unsafe extern "C" {
    pub safe fn abs(x: i32) -> i32;      // declaration only (`;`, no body), callable safely
    pub unsafe fn labs(x: i64) -> i64;   // callers need `unsafe { }`
}
#[unsafe(no_mangle)] #[inline(never)]
pub fn distance(a: i32, b: i32) -> i32 {
    abs(a.wrapping_sub(b))               // tail expression = return value
}
fn main() {
    let d = distance(std::hint::black_box(3), std::hint::black_box(10));
    let l = unsafe { labs(std::hint::black_box(-5)) };
    println!("distance = {d}, labs = {l}");
}
```

| Syntax | Meaning |
|---|---|
| `unsafe extern "C" { ... }` | Block of foreign declarations using the C ABI, like `extern "C" { int abs(int); }` in C++. `unsafe` acknowledges the signatures are unchecked. |
| `pub safe fn abs(x: i32) -> i32;` | Prototype of libc `abs`; `safe` lets safe code call it. Resolved by the linker (libc is linked by std). |
| `pub unsafe fn labs(...)` | Same, but calling it requires an `unsafe` block. |
| `a.wrapping_sub(b)` | Method on `i32`: subtraction modulo 2^32 (never panics), unlike `-` which panics on overflow in debug builds. |
| `abs(...)` as last line, no `;` | Implicit return of the block's final expression. |
| `let l = unsafe { ... };` | `unsafe` block is an expression; its value is the value of `labs(...)`. |
| `"{d}"` | Format string referencing the variable `d` by name. |

Boilerplate (see [../README.md#common-boilerplate](../README.md#common-boilerplate)):
`#[unsafe(no_mangle)]` keeps the symbol name `distance`; `#[inline(never)]` keeps it a separate
function; `std::hint::black_box` hides constants from the optimizer; `println!` prints formatted text.

## In MIR

MIR (Mid-level IR) is rustc's control-flow-graph form of each function after type checking and
desugaring; the borrow checker runs on it. Safety checking happens before/alongside this, so
`safe` leaves no mark - the call to `abs` is an ordinary `Call` terminator:

```text
fn distance(_1: i32, _2: i32) -> i32 {
    debug a => _1;
    debug b => _2;
    let mut _0: i32;
    let mut _3: i32;

    bb0: {
        _3 = core::num::<impl i32>::wrapping_sub(copy _1, copy _2) -> [return: bb1, unwind continue];
    }

    bb1: {
        _0 = abs(move _3) -> [return: bb2, unwind unreachable];
    }

    bb2: {
        return;
    }
}
```

- `_0` is the return place, `_1`/`_2` the arguments, `_3` the temporary for `a.wrapping_sub(b)`.
- Each call ends a basic block: `-> [return: bbN, unwind ...]`. The method call is resolved to the
  path `core::num::<impl i32>::wrapping_sub` (no overflow `assert`, unlike `-`).
- `unwind unreachable` on `abs`: an `extern "C"` function may not unwind into Rust (it would abort),
  so MIR has no cleanup edge.

The `unsafe fn labs` call in `main` looks exactly the same: `unsafe` blocks also vanish in MIR.

```text
        _4 = labs(move _5) -> [return: bb5, unwind unreachable];
```

## In LLVM IR

`safe` does not change the ABI or the call. Both declarations look identical in main.O0.ll:

```llvm
declare i64 @labs(i64) unnamed_addr #4
declare i32 @abs(i32) unnamed_addr #4
```

The MIR calls become direct `call`s; `wrapping_sub` was inlined into a plain `sub`, and
`unwind unreachable` shows up as the `nounwind` attribute (`attributes #6 = { nounwind }`):

```llvm
define dso_local i32 @distance(i32 %a, i32 %b) unnamed_addr #2 !guid !21 {
start:
  %_0.i = sub i32 %a, %b
  %_0 = call i32 @abs(i32 %_0.i) #6
  ret i32 %_0
}
```

(`labs` is called the same way in `main`: `call i64 @labs(i64 %_5) #6`.)

At O2, LLVM recognizes the libc function `abs` by name and replaces it with its intrinsic - again
unrelated to `safe`; it would happen for an `unsafe fn abs` too:

```llvm
define dso_local noundef range(i32 0, -2147483648) i32 @distance(i32 noundef %a, i32 noundef %b) unnamed_addr #3 !guid !18 {
start:
  %_3 = sub i32 %a, %b
  %_0 = tail call i32 @llvm.abs.i32(i32 %_3, i1 true)
  ret i32 %_0
}
```

`labs` likewise disappears from main.O2.ll as a function (constant-folded; only the `"labs = "`
format text remains).

## Build

    make        # ./main, main.mir, main.O0.ll, main.O2.ll
    make run
