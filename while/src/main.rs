// `while cond { body }` checks `cond` before every iteration and stops
// when it is false. A `while` loop always has type `()`.
use std::hint::black_box;

#[unsafe(no_mangle)]
#[inline(never)]
pub fn gcd(mut a: u32, mut b: u32) -> u32 {
    // Euclid's algorithm: the body may run zero times (if b == 0).
    while b != 0 {
        let t = a % b;
        a = b;
        b = t;
    }
    a
}

fn main() {
    let r = gcd(black_box(48), black_box(18));
    println!("gcd(48, 18) = {r}");
}
