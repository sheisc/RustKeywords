# `move`

`move` before a closure (`move |x| ...`) or async block (`async move { }`) makes it capture every
variable it uses **by value** instead of by reference. For non-`Copy` types this moves ownership
into the closure: the original binding is unusable afterwards (E0382), and the value is dropped
when the closure is dropped. For `Copy` types it copies. It is needed whenever the closure
outlives the current stack frame - returning it, boxing it as `'static`, or passing it to
`std::thread::spawn`. In C++ terms: `[=]` / `[x = std::move(x)]` vs `[&]`, but checked by the
compiler. `move` changes how data is captured, not which traits (`Fn`/`FnMut`/`FnOnce`) the
closure implements - this one is still `Fn` because it only reads `name`.

## Syntax and semantics of the example

```rust
#[unsafe(no_mangle)]
#[inline(never)]
pub fn make_counter(name: String) -> Box<dyn Fn(u32) -> usize> {
    Box::new(move |n| name.len() * n as usize)
}
fn main() {
    let name = std::hint::black_box(String::from("ferris"));
    let f = make_counter(name);
    println!("{}", f(std::hint::black_box(3)));
}
```

| Syntax | Meaning |
|---|---|
| `name: String` | Parameter taken **by value**: the caller's `String` (heap buffer owner, like `std::string`) is moved in. |
| `Box<dyn Fn(u32) -> usize>` | Owning heap pointer (`std::unique_ptr`) to *some* type implementing the trait `Fn(u32) -> usize`; `dyn` = dynamic dispatch through a vtable (a fat pointer: data + vtable), like `std::function`. |
| `Box::new(..)` | Heap-allocates the value; then coerced to `Box<dyn Fn..>` by the return type. |
| `move \|n\| expr` | Closure with parameter `n` (type `u32` inferred from the `Fn(u32)` bound); `move` stores `name` inside the closure object. |
| `name.len()` | Byte length of the string, `usize`. |
| `n as usize` | Numeric cast; `as` binds tighter than `*`. Overflow-checked `*` at O0. |
| `String::from("ferris")` | Builds an owned heap `String` from a `&'static str` literal. |
| `make_counter(name)` | Moves `name` into the call; using `name` afterwards is E0382 (no implicit copy of non-`Copy` types). |
| `f(..)` | Calls the boxed closure (via `Fn::call`); prints `18` (`6 * 3`). |
| end of `main` | `f` is dropped: the box is freed and, through the vtable's drop entry, the captured `String`. |

Shared boilerplate (see [../README.md#common-boilerplate](../README.md#common-boilerplate)):
`#[unsafe(no_mangle)]` keeps the symbol name `make_counter`; `#[inline(never)]` keeps it a separate
function; `std::hint::black_box` hides values from the optimizer; `println!` prints a formatted line.

## In HIR

HIR (High-level IR) is the crate after macro expansion, name resolution and desugaring; type
checking runs on it, but the inferred types live in side tables, so `main.hir` still looks like
untyped Rust source. The closure looks just as in the source, `move` included:

```hir
fn make_counter(name: String)
    ->
        Box<dyn Fn(u32) ->
        usize> {
    ...
    Box::new(move |n| name.len() * n as usize)
}
```

`move` is only a capture mode recorded on the closure; which variables are captured, and how, is
computed afterwards (closure capture analysis during type checking), so HIR shows no captured
fields yet. MIR, below, makes the result explicit: a closure aggregate `{ name: move _1 }`. Other
changes visible in HIR are the usual ones: `#[attr = ...]` attributes and `println!` expanded into
`format_arguments::new(...)`.

## In MIR

MIR (Mid-level IR) is rustc's control-flow graph of numbered locals and basic blocks. It is built
from THIR, and the borrow checker then runs on it; `main.mir` is the final MIR, printed after borrow
checking and the later MIR passes, i.e. the version rustc turns into LLVM IR. (The MIR the borrow
checker analyses is in `main.renumber.mir` and `main.nll.mir`.) E0373/E0382 are detected there. The
closure is an aggregate whose field is the captured `name`, built with `move _1` - the `String`
itself, not `&_1`:

```mir
fn make_counter(_1: String) -> Box<dyn Fn(u32) -> usize> {
    debug name => _1;
    let mut _0: std::boxed::Box<dyn std::ops::Fn(u32) -> usize>;
    let mut _2: std::boxed::Box<{closure@src/main.rs:10:14: 10:22}>;
    let mut _3: {closure@src/main.rs:10:14: 10:22};

    bb0: {
        _3 = {closure@src/main.rs:10:14: 10:22} { name: move _1 };
        _2 = Box::<{closure@src/main.rs:10:14: 10:22}>::new(move _3) -> [return: bb1, unwind continue];
    }

    bb1: {
        _0 = move _2 as std::boxed::Box<dyn std::ops::Fn(u32) -> usize> (PointerCoercion(Unsize, Implicit));
        return;
    }
}
```

Note there is no `drop(_1)`: after `move _1` the function no longer owns `name`. The closure body
is its own function; `_1` is `&self` of the closure (because it is `Fn`), and the capture is the
place `(*_1).0`:

```mir
fn make_counter::{closure#0}(_1: &{closure@src/main.rs:10:14: 10:22}, _2: u32) -> usize {
    debug n => _2;
    debug name => ((*_1).0: std::string::String);
...
        _4 = &((*_1).0: std::string::String);
        _3 = String::len(move _4) -> [return: bb1, unwind continue];
```

In `main`, `f` (`_3`) owns heap memory, so it gets explicit `drop`s on the normal and on the
`cleanup` (panic) path; `name` (`_1`) is never dropped in `main` because it was moved out:

```mir
        _3 = make_counter(copy _1) -> [return: bb3, unwind continue];
...
    bb8: {
        drop(_3) -> [return: bb9, unwind continue];
    }
...
    bb10 (cleanup): {
        drop(_3) -> [return: bb11, unwind terminate(cleanup)];
    }
```

(The argument prints as `copy _1` because this is the MIR handed to codegen, after MIR
optimizations: at the machine level a move and a copy are the same bitwise copy; the
"source is dead now" part was already enforced by borrowck.)

## In LLVM IR

The closure is a struct whose fields are the captures: it holds the `String` itself (24 bytes:
cap, ptr, len). `make_counter` memcpys the String's 24 bytes into the closure and then into the
new box (main.O0.ll); the MIR `PointerCoercion(Unsize)` becomes pairing the box pointer with a
vtable into a fat pointer `{ ptr, ptr }`:

```llvm
define dso_local { ptr, ptr } @make_counter(ptr align 8 %name) unnamed_addr #2 personality ptr @rust_eh_personality !guid !76 {
start:
  %0 = alloca [16 x i8], align 8
  %_3 = alloca [24 x i8], align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_3, ptr align 8 %name, i64 24, i1 false)
; invoke alloc::boxed::box_new_uninit
  %_3.i = invoke ptr @_RNvNtCs5SeityxpVkl_5alloc5boxed14box_new_uninitCsdu9wxj118Ya_4main(i64 8, i64 24)
...
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_3.i, ptr align 8 %_3, i64 24, i1 false)
  %11 = insertvalue { ptr, ptr } poison, ptr %_3.i, 0
  %12 = insertvalue { ptr, ptr } %11, ptr @vtable.1, 1
  ret { ptr, ptr } %12
```

A move is just a bitwise copy (no heap copy of the characters). `@vtable.1` starts with the
closure's drop glue, then size 24 / align 8 (`c"\18\00..\08\00.."`), then the call entries. That
drop glue drops the captured `String`:

```llvm
define internal void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNCNvCsdu9wxj118Ya_4main12make_counter0EBF_(ptr align 8 %_1) unnamed_addr #1 !guid !43 {
start:
; call core::ptr::drop_glue::<alloc::string::String>
  call void @_RINvNtCsiNekjdl96nZ_4core3ptr9drop_glueNtNtCs5SeityxpVkl_5alloc6string6StringECsdu9wxj118Ya_4main(ptr align 8 %_1)
```

At O2 the closure body reads `len` from offset 16 of its own environment (`%_1`, the MIR place
`(*_1).0` plus the `len` field), not via a pointer into `make_counter`'s dead stack frame:

```llvm
define internal noundef i64 @_RNCNvCsa2klKlXorhh_4main12make_counter0B3_(ptr noalias nofree noundef readonly align 8 captures(none) dereferenceable(24) %_1, i32 noundef %n) unnamed_addr #4 !guid !47 {
start:
  %0 = getelementptr inbounds nuw i8, ptr %_1, i64 16
  %_3 = load i64, ptr %0, align 8, !noundef !11
```

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
