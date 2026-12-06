// `place = value` stores `value` into `place`. The old value is dropped first
// (if its type has drop glue); the expression itself has type `()`.
use std::hint::black_box;

// Primitive: a plain store, nothing to drop.
#[unsafe(no_mangle)]
#[inline(never)]
pub fn set_int(x: &mut i32, v: i32) {
    *x = v;
}

// String owns heap memory: `=` drops the old String, then moves `v` in.
#[unsafe(no_mangle)]
#[inline(never)]
pub fn set_string(s: &mut String, v: String) {
    *s = v;
}

fn main() {
    let mut x = 1;
    set_int(&mut x, black_box(42));
    let mut s = String::from("old");
    set_string(&mut s, black_box(String::from("new")));
    println!("x = {x}, s = {s}");
}
