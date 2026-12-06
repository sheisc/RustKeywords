# `*` (dereference)

Unary `*expr` names the place a pointer points to: `*r` reads (or, through `&mut`, writes)
the value behind a reference, raw pointer or `Box`. Those three are built into the
compiler; for any other type `*x` means `*Deref::deref(&x)` (or `*DerefMut::deref_mut(&mut x)`
in a mutable context), which is how smart pointers like `Rc`, `String` and `Vec` behave like
pointers. Unary operators (`-`, `!`, `*`, `&`, `&mut`) bind tighter than every binary operator
and `as`, but looser than method calls, field access, indexing, `?` and function calls,
so `*a.b` is `*(a.b)` and `**w + *b` is `(**w) + (*b)`. Overloading traits:
`std::ops::Deref` / `DerefMut`. Raw-pointer deref requires `unsafe`.

## Syntax and semantics of the example

```rust
pub fn load(r: &i32) -> i32 {
    *r                                  // built-in deref of a reference: a load
}

pub struct Wrapper(i32);                // tuple struct with one i32 field

impl Deref for Wrapper {
    type Target = i32;                  // what `*wrapper` produces
    fn deref(&self) -> &i32 {
        &self.0                         // borrow the field
    }
}

pub fn load_wrapper(w: &Wrapper, b: Box<i32>) -> i32 {
    **w + *b
}
```

| Syntax | Meaning |
|---|---|
| `*r` | the `i32` behind `r`; reading it copies the value (like `*p` in C, but `r` is never null or dangling) |
| `struct Wrapper(i32)` | tuple struct; its field is `.0` |
| `impl Deref for Wrapper` | overload `*`; like C++ `operator*`, but it returns a *reference* and the compiler adds the final built-in `*` |
| `type Target = i32;` | associated type: the pointee type |
| `**w` | `w: &Wrapper`; the first `*` is built in (`&Wrapper` -> `Wrapper`), the second is `*<Wrapper as Deref>::deref(&*w)` |
| `Box<i32>` / `*b` | owning heap pointer (like `std::unique_ptr<int>`); its deref is built in, not a `Deref` call |
| `#[unsafe(no_mangle)]`, `#[inline(never)]`, `black_box`, `println!`, `fn main` | see [common boilerplate](../../README.md#common-boilerplate) |

`b` is moved into `load_wrapper`, so the `Box` is freed when the function returns.

## In HIR

HIR keeps `*` exactly as written; the decision between built-in deref and `Deref::deref`
is made by type checking and only becomes visible in MIR:

```
fn load(r: &'_ i32) -> i32 { *r }
...
    fn deref(&self) -> &'_ i32 { &self.0 }
...
    **w +
        *b // `**w`: built-in `*` on &Wrapper, then `*` via Deref; `*b`: Box deref is built in
```

## In MIR

A built-in deref is not an operation at all in MIR: it is part of a *place*, `(*_1)`,
which is then copied:

```
fn load(_1: &i32) -> i32 {
    debug r => _1;
    let mut _0: i32;

    bb0: {
        _0 = copy (*_1);
        return;
    }
}
```

In `load_wrapper` the overloaded `*` became a real trait-method call, followed by a
built-in deref of the returned `&i32`. `*b` on a `Box` is lowered to a raw pointer (the
`Unique<i32>` inside the box) that is checked for alignment and null in this debug build
before it is read:

```
    bb0: {
        _4 = <Wrapper as Deref>::deref(copy _1) -> [return: bb1, unwind: bb4];
    }

    bb1: {
        _3 = copy (*_4);
        _7 = copy (_2.0: std::ptr::Unique<i32>) as *const i32 (BoxDerefTransmute);
...
        assert(copy _12, "misaligned pointer dereference: address must be a multiple of {} but is {}", const <i32 as std::mem::SizedTypeProperties>::ALIGN, copy _9) -> [success: bb6, unwind unreachable];
...
    bb7: {
        _5 = copy (*_7);
        _6 = AddWithOverflow(copy _3, copy _5);
```

The `deref` impl itself is just a borrow of field `.0`:

```
        _0 = &((*_1).0: i32);
```

## In LLVM IR

`*r` is a plain `load`. At O2 rustc annotates the reference parameter with what `&i32`
guarantees: `noundef`, `align 4`, `dereferenceable(4)`, `readonly` and `noalias`:

```llvm
define dso_local noundef i32 @load(ptr noalias nofree noundef readonly align 4 captures(none) dereferenceable(4) %r) unnamed_addr #3 !guid !19 {
start:
  %_0 = load i32, ptr %r, align 4, !noundef !12
  ret i32 %_0
}
```

At O0 `load_wrapper` calls the `Deref` impl (with `invoke`, because the `Box` must be
dropped if it unwinds) and checks the box pointer before loading from it:

```llvm
; invoke <main::Wrapper as core::ops::deref::Deref>::deref
  %_4 = invoke align 4 ptr @_RNvXCs3YfyhffYcs9_4mainNtB2_7WrapperNtNtNtCsiNekjdl96nZ_4core3ops5deref5Deref5deref(ptr align 4 %w)
          to label %bb1 unwind label %cleanup
...
bb1:                                              ; preds = %start
  %_3 = load i32, ptr %_4, align 4
  %_7 = load ptr, ptr %b, align 8
  %_9 = ptrtoint ptr %_7 to i64
  %_11 = and i64 %_9, 3
  %_12 = icmp eq i64 %_11, 0
  br i1 %_12, label %bb6, label %panic
```

At O2 the `deref` call is inlined away and both derefs are just loads; what remains is
the `Box`'s drop (`__rust_dealloc`):

```llvm
start:
  %_3 = load i32, ptr %w, align 4, !noundef !12
  %_4 = load i32, ptr %0, align 4, !noundef !12
  %_0 = add i32 %_4, %_3
; call __rustc::__rust_dealloc
  tail call void @_RNvCs6dWlJzLIJ2Z_7___rustc14___rust_dealloc(ptr noundef nonnull %0, i64 noundef 4, i64 noundef 4) #11, !noalias !21
  ret i32 %_0
}
```

So a user `Deref` costs nothing once optimized: `**w` loads `Wrapper.0` at offset 0.

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
