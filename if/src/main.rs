// `if` is an expression: it picks one of two blocks based on a `bool`
// condition, and the chosen block's value becomes the value of the `if`.
use std::hint::black_box;

#[unsafe(no_mangle)]
#[inline(never)]
pub fn max_of(a: i32, b: i32) -> i32 {
    // Both branches must have the same type (here i32).
    if a > b { a } else { b }
}

fn main() {
    let r = max_of(black_box(3), black_box(7));
    println!("max_of(3, 7) = {r}");
}
