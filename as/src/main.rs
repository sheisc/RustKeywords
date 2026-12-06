// `as` performs primitive casts: never panics, may truncate, extend, or saturate.
use std::hint::black_box;

#[unsafe(no_mangle)]
#[inline(never)]
pub fn narrow(x: i32) -> u8 {
    x as u8 // truncation: keep the low 8 bits
}

#[unsafe(no_mangle)]
#[inline(never)]
pub fn widen(x: i8) -> i64 {
    x as i64 // sign extension
}

#[unsafe(no_mangle)]
#[inline(never)]
pub fn to_int(f: f64) -> i32 {
    f as i32 // float->int: round toward zero, saturating; NaN -> 0
}

fn main() {
    let a = narrow(black_box(300));
    let b = widen(black_box(-5));
    let c = to_int(black_box(1e10));
    println!("300 as u8 = {a}, -5i8 as i64 = {b}, 1e10 as i32 = {c}");
}
