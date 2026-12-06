# `&=` (bitwise AND assignment)

`a &= b` is the compound assignment form of `&`: it clears the bits of `a` that are 0 in `b` and stores the result back
into `a`, e.g. `0b1100 & 0b1010 = 0b1000`. Like `=` and the other compound assignments it has the lowest precedence of all operators
(below `..`/`..=`), is right-associative, and is an expression of type `()`,
so `a &= b &= c` doesn't type-check for integers and it can't be used as a value as in C.
The left-hand side must be a mutable place expression, which is evaluated only **once**.
It is overloadable through `std::ops::BitAndAssign` (`fn bitand_assign(&mut self, rhs: Rhs)`); for primitive
integers and `bool` it is built in.

## Syntax and semantics of the example

```rust
pub fn bitand_assign_u8(v: &mut [u8; 4], i: usize, n: u8) {
    v[i] &= n;
}

#[derive(Clone, Copy, Debug)]
pub struct Bits(pub u8);

impl BitAndAssign<u8> for Bits {
    fn bitand_assign(&mut self, rhs: u8) {
        self.0 &= rhs;
    }
}

pub fn bitand_assign_bits(b: &mut Bits, n: u8) {
    *b &= n;
}
```

| Syntax | Meaning |
|---|---|
| `v: &mut [u8; 4]` | exclusive reference to an array of 4 bytes (like `uint8_t (&v)[4]` in C++) |
| `v[i] &= n` | built-in compound assignment on the place `v[i]`; `v[i]` is evaluated (and bounds-checked) once, like C's `v[i] &= n` |
| `struct Bits(pub u8)` | tuple struct with one public field `.0` |
| `#[derive(Clone, Copy, Debug)]` | generate trait impls (incidental; not needed for the operator) |
| `impl BitAndAssign<..> for Bits` | overload `&=` for `Bits`; the generic parameter is the right-hand-side type |
| `&mut self` | the method takes the left operand by mutable reference - it modifies in place and returns `()` |
| `*b &= n` | `*b` is a `Bits` place; the compiler rewrites this to `BitAndAssign::bitand_assign(&mut *b, n)` |
| `#[unsafe(no_mangle)]`, `#[inline(never)]`, `black_box`, `println!` | see [common boilerplate](../../README.md#common-boilerplate) |

Bitwise operations can't overflow, so unlike `+=` there is no overflow check in either build.

Unlike C++, an overloaded `&=` is unrelated to `&`: implementing `BitAndAssign` doesn't give you
`BitAnd`, nor vice versa, and Rust never synthesizes `a = a & b` for you.

## In HIR

HIR keeps compound assignment as its own expression kind (`AssignOp`); it is **not**
desugared to `a = a & b`:

```
fn bitand_assign_u8(v: &'_ mut [u8; 4], i: usize, n: u8) { v[i] &= n; }

// A user type: `&=` on it is a call to `BitAndAssign::bitand_assign(&mut self, rhs)`.
struct Bits(u8);
#[attr = AutomaticallyDerived]
#[attr = Doc(DocAttribute {aliases: [], inline: [], cfg: [], auto_cfg: [],
auto_cfg_change: [], test_attrs: []})]
unsafe impl ::core::clone::TrivialClone for Bits { }
#[attr = AutomaticallyDerived]
impl ::core::clone::Clone for Bits {
    #[attr = Inline(Hint)]
    fn clone(&self)
        -> Self { let _: ::core::clone::AssertParamIsClone<u8>; *self }
}
...
fn bitand_assign_bits(b: &'_ mut Bits,
    n:
        u8) {
    *b &= n; // same as `Bits::bitand_assign(&mut *b, n)`
}
```

Both look identical here: whether `&=` is built in or a trait call is only decided by type
checking, whose results aren't printed in HIR.

## In MIR

For `u8`, `&=` is a primitive operation in MIR:

```
fn bitand_assign_u8(_1: &mut [u8; 4], _2: usize, _3: u8) -> () {
    ...

    bb0: {
        _4 = Lt(copy _2, const 4_usize);
        assert(move _4, "index out of bounds: the length is {} but the index is {}", const 4_usize, copy _2) -> [success: bb1, unwind continue];
    }

    bb1: {
        (*_1)[_2] = BitAnd(copy (*_1)[_2], copy _3);
        return;
    }
}
```

The `&=` became a plain `BitAnd` rvalue written back to the same place
`(*_1)[_2]`: the index is computed and bounds-checked **once** (`Lt` + `assert`), then that
place is both read and written. There is no overflow check: bitwise ops can't overflow.

For `Bits`, the same syntax becomes a call to the trait method (the `&mut *b`
reborrow is just `copy _1`):

```
fn bitand_assign_bits(_1: &mut Bits, _2: u8) -> () {
    ...
    bb0: {
        _3 = <Bits as BitAndAssign<u8>>::bitand_assign(copy _1, copy _2) -> [return: bb1, unwind continue];
    }
```

and the impl body (`fn <impl ..>::bitand_assign`) is again the built-in `BitAnd` on the field
`((*_1).0: u8)`.

## In LLVM IR

At O0 the built-in `&=` is load + `and` + store on the element pointer, after the bounds
check (`icmp ult` + `br` to `panic_bounds_check`). The place `v[i]` is evaluated once in MIR,
but at O0 rustc emits one `getelementptr` for the read and one for the write:

```llvm
define dso_local void @bitand_assign_u8(ptr %v, i64 %i, i8 %n) unnamed_addr #2 !guid !24 {
start:
  %_4 = icmp ult i64 %i, 4
  br i1 %_4, label %bb1, label %panic

bb1:                                              ; preds = %start
  %0 = getelementptr inbounds nuw i8, ptr %v, i64 %i
  %1 = getelementptr inbounds nuw i8, ptr %v, i64 %i
  %2 = load i8, ptr %1, align 1
  %3 = and i8 %2, %n
  store i8 %3, ptr %0, align 1
  ret void

panic:                                            ; preds = %start
; call core::panicking::panic_bounds_check
  call void @_RNvNtCsiNekjdl96nZ_4core9panicking18panic_bounds_check(i64 %i, i64 4, ptr align 8 @alloc_3271f16daf2955d43da3e532954ab5c6) #7
  unreachable
}
```

At O0 `@bitand_assign_bits` is nothing but a `call void @_RNvX...bitand_assign(ptr %b, ..)` to the mangled trait method.

At O2 the two `getelementptr`s are merged and the trait impl is inlined, so `&=` on `Bits`
costs exactly what it costs on a `u8`:

```llvm
define dso_local void @bitand_assign_bits(ptr noalias nofree noundef captures(none) dereferenceable(1) %b, i8 noundef %n) unnamed_addr #3 !guid !20 {
start:
  %0 = load i8, ptr %b, align 1, !noundef !14
  %1 = and i8 %0, %n
  store i8 %1, ptr %b, align 1
  ret void
}
```

(`@bitand_assign_u8` at O2 is the same plus the `icmp ult i64 %i, 4` bounds check.)

## Build

    make        # ./main, main.hir, main.renumber.mir, main.nll.mir, main.mir, main.O0.ll, main.O2.ll
    make run
