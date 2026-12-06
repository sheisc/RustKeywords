// `a <= b` -> bool. Built in for primitives; for other types it is
// PartialOrd::le(&a, &b). Comparisons don't chain: `a <= b <= c` is an error.
use std::hint::black_box;

// derive compares field by field (PartialOrd/Ord: lexicographically, x then y).
// Operators only need the Partial* traits; Eq/Ord promise a total relation.
#[derive(PartialEq, Eq, PartialOrd, Ord)]
pub struct Point {
    x: i32,
    y: i32,
}

#[unsafe(no_mangle)]
#[inline(never)]
pub fn le_i32(a: i32, b: i32) -> bool {
    a <= b // built in: a single integer compare
}

#[unsafe(no_mangle)]
#[inline(never)]
pub fn le_f64(a: f64, b: f64) -> bool {
    a <= b // IEEE 754: every ordering comparison with NaN is false
}

#[unsafe(no_mangle)]
#[inline(never)]
pub fn le_point(a: &Point, b: &Point) -> bool {
    *a <= *b // trait call <Point as PartialOrd>::le(a, b); operands are not moved
}

fn main() {
    let (a, b) = (black_box(1), black_box(2));
    let nan = black_box(f64::NAN);
    let p = Point { x: black_box(1), y: 5 };
    let q = Point { x: 1, y: black_box(7) };
    println!("{a} <= {b}: {}", le_i32(a, b));
    println!("NaN <= NaN: {}, 1.0 <= NaN: {}", le_f64(nan, nan), le_f64(1.0, nan));
    println!("p <= q: {}", le_point(&p, &q));
    // `a <= b == true` would not compile; parenthesize:
    println!("(a <= b) == true: {}", (a <= b) == true);
}
