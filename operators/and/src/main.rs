// `a && b` is logical AND on `bool`. It is lazy (short-circuit): `b` is only
// evaluated if `a` doesn't already decide the result. It cannot be overloaded.
use std::hint::black_box;

#[unsafe(no_mangle)]
#[inline(never)]
pub fn check(x: u32) -> bool {
    x % 2 == 0
}

// The right operand (a call) runs only when needed.
#[unsafe(no_mangle)]
#[inline(never)]
pub fn and_demo(a: bool, x: u32) -> bool {
    a && check(x)
}

// Classic guard: the right side would panic if evaluated (index out of bounds).
#[unsafe(no_mangle)]
#[inline(never)]
pub fn and_guard(v: &[u32], i: usize) -> bool {
    i < v.len() && v[i] == 0
}

fn main() {
    let a = and_demo(black_box(true), black_box(4));
    let b = and_demo(black_box(false), black_box(4));
    let g = and_guard(black_box(&[1, 0, 3]), black_box(7));
    println!("true && check(4) = {a}, false && check(4) = {b}, guard(i = 7) = {g}");
}
