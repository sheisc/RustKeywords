// Unary `*` dereferences: built-in for references/raw pointers/Box,
// and `*x` on any other type means `*Deref::deref(&x)`.
use std::hint::black_box;
use std::ops::Deref;

// Built-in deref of a reference: just a load from the pointer.
#[unsafe(no_mangle)]
#[inline(never)]
pub fn load(r: &i32) -> i32 {
    *r
}

// A user smart pointer: `*w` calls `<Wrapper as Deref>::deref(&w)` and then derefs the result.
pub struct Wrapper(i32);

impl Deref for Wrapper {
    type Target = i32;
    fn deref(&self) -> &i32 {
        &self.0
    }
}

#[unsafe(no_mangle)]
#[inline(never)]
pub fn load_wrapper(w: &Wrapper, b: Box<i32>) -> i32 {
    **w + *b // `**w`: built-in `*` on &Wrapper, then `*` via Deref; `*b`: Box deref is built in
}

fn main() {
    let x = black_box(7);
    let a = load(&x);
    let w = Wrapper(black_box(30));
    let b = load_wrapper(&w, Box::new(black_box(5)));
    println!("load(&7) = {a}, load_wrapper = {b}");
}
