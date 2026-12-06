# RustKeywords: Rust keywords, down to HIR, MIR and LLVM IR

Each subdirectory is a small, self-contained Cargo project that demonstrates one Rust keyword with the
simplest possible example. Building it also generates the compiler's intermediate representations, so
you can see how the keyword's semantics are implemented:

| File | What it is |
| :--- | :--------- |
| `src/main.rs` | The example |
| `main.hir` | HIR (High-level IR): the program after name resolution and desugaring (`for`, `while let`, `?`, `async` rewritten into `loop`, `match` and calls) |
| `main.mir` | MIR (Mid-level IR) of the unoptimized build: the program after type checking and desugaring, the form the borrow checker works on, just before LLVM IR |
| `main.O0.ll` | Unoptimized LLVM IR (`-C opt-level=0`): a near-literal translation of the source |
| `main.O2.ll` | Optimized LLVM IR (`-C opt-level=2`): what a release build actually runs |
| `README.md` | The syntax and semantics of the example, with excerpts from the MIR and LLVM IR |

The `.hir`, `.mir` and `.ll` files are committed, so you can read them without building.

The compiler pipeline is: source → AST → **HIR** → **THIR** → **MIR** → **LLVM IR** → machine code.

## Build

Requires Rust >= 1.85 (edition 2024); the examples were generated with Rust 1.100.1. Each subproject's
`Makefile` includes [`Makefile.common`](Makefile.common), which uses the rustup toolchain in `~/.cargo/bin`.

```sh
cd mut
make        # builds ./main and generates main.hir, main.mir, main.O0.ll, main.O2.ll
make run    # runs the example
make clean  # removes build output (keeps the generated .hir, .mir and .ll files)
```

HIR can only be printed with the unstable `-Zunpretty` option, so `Makefile.common` sets
`RUSTC_BOOTSTRAP=1` for that command only. That unlocks unstable options on the stable compiler;
it is used just to print these files, never for the real build.

Note: the unoptimized build uses Cargo's dev profile, which has integer overflow checks enabled, so
`main.mir` and `main.O0.ll` contain overflow checks (`AddWithOverflow` + `assert` in MIR,
`@llvm.sadd.with.overflow` + a panic branch in IR). The release build used for `main.O2.ll` has them off.

## Common boilerplate

Every example uses the same few pieces of boilerplate so that the interesting code is easy to find in
the generated MIR and IR and isn't optimized away:

| Syntax | Meaning |
| :----- | :------ |
| `#[unsafe(no_mangle)]` | Export the function under its plain name (e.g. `@bump` in the IR) instead of a mangled one like `_ZN4main4bump17h…E`, like C's `extern "C"` naming. In edition 2024 it must be written `unsafe(...)`, because two functions with the same unmangled name would clash at link time. Not allowed on generic functions. |
| `#[inline(never)]` | Keep the function as a separate function in the IR, instead of letting the optimizer inline it into `main`. |
| `std::hint::black_box(x)` | Returns `x` unchanged, but the optimizer must assume it could be any value. Used on the inputs in `main()`, so `-O2` can't compute the result at compile time. |
| `println!("{}", x)` / `println!("{x}")` | A macro (the `!` marks a macro call) that formats and prints a line, like `printf`. `{}` takes the next argument; `{x}` prints the variable `x`. Its expansion is why `main` looks large in the MIR and IR; the demo functions don't print. |
| `fn main() { ... }` | The program's entry point. |

## Keywords

### Strict keywords

Strict keywords can only be used in their keyword role (not as names of variables, functions, etc.).

| Keyword | Directory | In short |
| :------ | :-------- | :------- |
| `_` | [underscore](underscore/README.md) | Wildcard: matches or ignores a value, or lets the compiler infer a type |
| `as` | [as](as/README.md) | Primitive casts (and renaming in `use`) |
| `async` | [async](async/README.md) | Turns a function or block into a future (a state machine) |
| `await` | [await](await/README.md) | Suspends until a future is ready |
| `break` | [break](break/README.md) | Leaves a loop, optionally with a value |
| `const` | [const](const/README.md) | Compile-time constants and `const fn` |
| `continue` | [continue](continue/README.md) | Skips to the next loop iteration |
| `crate` | [crate](crate/README.md) | The root of the current crate in paths |
| `dyn` | [dyn](dyn/README.md) | Trait objects: dynamic dispatch through a vtable |
| `else` | [else](else/README.md) | The alternative branch of `if` |
| `enum` | [enum](enum/README.md) | Tagged unions (sum types) |
| `extern` | [extern](extern/README.md) | Foreign (C) functions and ABIs |
| `false` | [false](false/README.md) | Boolean literal |
| `fn` | [fn](fn/README.md) | Functions |
| `for` | [for](for/README.md) | Loops over an iterator |
| `if` | [if](if/README.md) | Conditional expressions |
| `impl` | [impl](impl/README.md) | Methods and trait implementations |
| `in` | [in](in/README.md) | Separates the pattern from the iterator in `for` |
| `let` | [let](let/README.md) | Variable bindings |
| `loop` | [loop](loop/README.md) | Infinite loop |
| `match` | [match](match/README.md) | Pattern matching |
| `mod` | [mod](mod/README.md) | Modules |
| `move` | [move](move/README.md) | Closures that take ownership of what they capture |
| `mut` | [mut](mut/README.md) | Mutable bindings and mutable references |
| `pub` | [pub](pub/README.md) | Visibility |
| `ref` | [ref](ref/README.md) | Bind by reference in a pattern |
| `return` | [return](return/README.md) | Early return from a function |
| `self` | [self](self/README.md) | The method receiver, or the current module in paths |
| `Self` | [Self](Self/README.md) | The type being implemented or defined |
| `static` | [static](static/README.md) | Global variables with a fixed address |
| `struct` | [struct](struct/README.md) | Structures |
| `super` | [super](super/README.md) | The parent module in paths |
| `trait` | [trait](trait/README.md) | Interfaces shared by types |
| `true` | [true](true/README.md) | Boolean literal |
| `type` | [type](type/README.md) | Type aliases |
| `unsafe` | [unsafe](unsafe/README.md) | Operations the compiler can't check (raw pointers, ...) |
| `use` | [use](use/README.md) | Brings paths into scope |
| `where` | [where](where/README.md) | Trait bounds on generics |
| `while` | [while](while/README.md) | Loop while a condition holds |

### Weak keywords

Weak keywords are keywords only in specific contexts; elsewhere they can be used as names.

| Keyword | Directory | In short |
| :------ | :-------- | :------- |
| `'static` | [static_lifetime](static_lifetime/README.md) | The lifetime of data that lives for the whole program |
| `macro_rules` | [macro_rules](macro_rules/README.md) | Declarative macros |
| `raw` | [raw](raw/README.md) | Raw borrows: `&raw const x` / `&raw mut x` create raw pointers without a reference |
| `safe` | [safe](safe/README.md) | In an `unsafe extern` block: a foreign item that can be called without `unsafe` |
| `union` | [union](union/README.md) | Untagged unions, like C's `union` |

### Reserved keywords

These are reserved for possible future use. They have no meaning yet, and using them as names is an
error, so they have no example here:

`abstract`, `become`, `box`, `do`, `final`, `gen` (reserved since edition 2024), `macro`, `override`,
`priv`, `try` (reserved since edition 2018), `typeof`, `unsized`, `virtual`, `yield`.

The keyword list follows [The Rust Reference: Keywords](https://doc.rust-lang.org/reference/keywords.html).

## Reading HIR, THIR, MIR and LLVM IR

- **HIR** looks like Rust source, but desugared: e.g. a `for` loop appears as
  `match into_iter(v) { mut iter => loop { match next(&mut iter) { None {} => break, Some { 0: x } => ... } } }`,
  and attributes appear as `#[attr = ...]`. Type checking runs on HIR; its results are kept in side
  tables, so the HIR itself still looks untyped.
- **THIR** (Typed HIR) is the stage between HIR and MIR: a tree per function body in which every
  expression has its type, and method calls, overloaded operators (e.g. `AddAssign::add_assign` for
  `s += x` when `x` is a `&i32`) and automatic borrows are explicit. The exhaustiveness check for `match`
  and the `unsafe` check run on THIR. It is not generated here because its dump is very large; to see it,
  run `RUSTC_BOOTSTRAP=1 cargo rustc --bin main -- -Zunpretty=thir-tree` in a subproject.
- **MIR** is a control-flow graph per function. `_0` is the return value, `_1`, `_2`, … are the
  arguments and then the locals. Code is split into basic blocks `bb0`, `bb1`, …, each ending in a
  terminator such as `goto`, `switchInt`, `return`, a call `-> [return: bbN, unwind ...]`, or an
  `assert(...)` that panics if a runtime check fails. Operands are marked `copy` or `move`.
  `debug x => _1` maps a source variable to its local.
- **LLVM IR** is a typed, assembly-like language in SSA form (each `%value` is assigned once). At `-O0`,
  variables live in stack slots (`alloca` + `load`/`store`); at `-O2`, most of them become plain SSA
  values, and branches may turn into `select` or `phi`. Function attributes such as `noalias`,
  `noundef` and `dereferenceable(N)` carry Rust's guarantees (e.g. a `&mut` is never aliased) down to LLVM.
