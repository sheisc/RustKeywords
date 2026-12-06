# `()` (call)

`f(args)` evaluates the callee `f` and the arguments left to right and calls it. What
`f` may be decides how the call is compiled: a **fn item** (the name of a function, a
zero-sized value with a unique type) gives a direct, static call; a **fn pointer**
(`fn(i32) -> i32`, like a C function pointer) gives an indirect call; a **closure** or
any other value implementing the `Fn`, `FnMut` or `FnOnce` traits is called through
`Fn::call(&f, (args,))`, `FnMut::call_mut(&mut f, ..)` or `FnOnce::call_once(f, ..)`,
with the arguments packed into a tuple. Call expressions are postfix and bind as tightly
as indexing: only method calls and field access bind tighter, so `-f(x)` is `-(f(x))`,
`f(x)?` is `(f(x))?`, and calling a closure stored in a field needs parentheses:
`(s.f)(x)` (`s.f(x)` would be a method call). The `Fn*` traits cannot be implemented by
hand on stable Rust; closures implement them automatically.

## Syntax and semantics of the example

```rust
pub fn double(x: i32) -> i32 {
    x * 2
}

pub fn call_ptr(f: fn(i32) -> i32, x: i32) -> i32 {
    f(x)                                // indirect call through a fn pointer
}

pub fn call_closure(k: i32, x: i32) -> i32 {
    let add = |y: i32| y + k;           // closure capturing `k`
    add(x) + double(x)                  // closure call + direct call
}

fn main() {
    let f: fn(i32) -> i32 = black_box(double);  // fn item -> fn pointer coercion
    ...
}
```

| Syntax | Meaning |
|---|---|
| `fn(i32) -> i32` | fn pointer type (like C's `int (*)(int)`, but never null) |
| `f(x)` | call; arguments are passed by value (moved or copied) |
| `\|y: i32\| y + k` | closure (like a C++ lambda `[&k](int y) { return y + k; }`); captures are inferred |
| `add(x)` | `Fn::call(&add, (x,))`: the closure's anonymous struct is passed by reference |
| `double(x)` | direct call of a fn item |
| `let f: fn(i32) -> i32 = ..double..` | coerces the zero-sized fn item to a real pointer |
| `#[unsafe(no_mangle)]`, `#[inline(never)]`, `black_box`, `println!`, `fn main` | see [common boilerplate](../../README.md#common-boilerplate) |

## In HIR

HIR keeps all three forms as ordinary call expressions; the closure is still a closure
expression:

```
fn call_ptr(f: fn(i32) -> i32, x: i32) -> i32 { f(x) }
...
    let add = |y: i32| y + k; // captures `k` by reference
    add(x) + double(x) // closure call + direct call of a fn item
```

## In MIR

MIR makes the difference explicit. The fn pointer call is a `Call` terminator whose
callee is a local (`_1`):

```
    bb0: {
        _0 = copy _1(copy _2) -> [return: bb1, unwind continue];
    }
```

The closure is built as an aggregate of its captures (here a `&i32` to `k`), and calling it
is `Fn::call` with a reference to the closure and a 1-tuple of arguments; `double(x)` is a
direct call by name:

```
    bb0: {
        _4 = &_1;
        _3 = {closure@src/main.rs:22:15: 22:23} { k: move _4 };
        _6 = &_3;
        _7 = (copy _2,);
        _5 = <{closure@src/main.rs:22:15: 22:23} as Fn<(i32,)>>::call(move _6, move _7) -> [return: bb1, unwind continue];
    }

    bb1: {
        _8 = double(copy _2) -> [return: bb2, unwind continue];
    }
```

The closure body is its own function taking `&{closure}`; it reads `k` through the
captured reference:

```
fn call_closure::{closure#0}(_1: &{closure@src/main.rs:22:15: 22:23}, _2: i32) -> i32 {
...
        _5 = no_retag copy ((*_1).0: &i32);
        _3 = copy (*_5);
```

The fn pointer in `main` is created by a reify coercion:

```
        _2 = double as fn(i32) -> i32 (PointerCoercion(ReifyFnPointer(Safe), Implicit));
```

## In LLVM IR

The fn pointer call is an indirect `call` through the register `%f` (O2; at O2 it is even
a `tail call`):

```llvm
define dso_local noundef i32 @call_ptr(ptr nofree noundef nonnull readonly captures(none) %f, i32 noundef %x) unnamed_addr #1 !guid !19 {
start:
  %_0 = tail call noundef i32 %f(i32 noundef %x)
  ret i32 %_0
}
```

At O0 the `Fn::call` has already been resolved to a direct call of the closure body; the
closure value is a stack slot holding the pointer to `k` (the argument tuple was
flattened back into a normal `i32` argument):

```llvm
start:
  %add = alloca [8 x i8], align 8
  %k = alloca [4 x i8], align 4
  store i32 %0, ptr %k, align 4
  store ptr %k, ptr %add, align 8
; call main::call_closure::{closure#0}
  %_5 = call i32 @_RNCNvCshW6cwRvzf2C_4main12call_closure0B3_(ptr align 8 %add, i32 %x)
  %_8 = call i32 @double(i32 %x)
```

At O2 the closure is inlined completely (its capture struct and the stack slot for `k`
vanish), leaving one `add`; `double` remains a direct call only because of
`#[inline(never)]`:

```llvm
define dso_local noundef i32 @call_closure(i32 noundef %k, i32 noundef %x) unnamed_addr #3 !guid !18 {
start:
  %_4 = add i32 %x, %k
  %_5 = tail call noundef i32 @double(i32 noundef %x)
  %_0 = add i32 %_4, %_5
  ret i32 %_0
}
```

Because every closure and fn item has its own type, generic code taking `impl Fn` is
monomorphized and calls are static (inlinable); only fn pointers and `dyn Fn` are
indirect.

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
