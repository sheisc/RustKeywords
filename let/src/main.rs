// `let` introduces a new binding (immutable by default) from a pattern.
use std::hint::black_box;

#[unsafe(no_mangle)]
#[inline(never)]
pub fn hypot_sq(a: i32, b: i32) -> i32 {
    let aa = a * a; // binding: names a value; cannot be reassigned
    let bb = b * b;
    let (x, y) = (aa, bb); // `let` takes a pattern: destructure a tuple
    let aa = x + y; // shadowing: a *new* binding that hides the old `aa`
    aa
}

fn main() {
    let r = hypot_sq(black_box(3), black_box(4));
    println!("3^2 + 4^2 = {r}");
}
