// `-x` negates. On signed integers `-i32::MIN` overflows: a panic in debug builds,
// wrapping (back to i32::MIN) in release. On floats it just flips the sign bit.
// On any other type it is sugar for `std::ops::Neg::neg(x)`.
use std::hint::black_box;
use std::ops::Neg;

#[derive(Clone, Copy)]
pub struct V(i32, i32); // a tiny 2D vector

impl Neg for V {
    type Output = V;
    fn neg(self) -> V {
        V(-self.0, -self.1) // built-in unary `-` on the i32 fields
    }
}

// Built-in unary `-` on primitives.
#[unsafe(no_mangle)]
#[inline(never)]
pub fn neg_i32(a: i32) -> i32 {
    -a
}

#[unsafe(no_mangle)]
#[inline(never)]
pub fn neg_f64(x: f64) -> f64 {
    -x
}

// Overloaded unary `-`: a call to `<V as Neg>::neg`.
#[unsafe(no_mangle)]
#[inline(never)]
pub fn neg_v(p: V) -> V {
    -p
}

fn main() {
    let r = neg_i32(black_box(5));
    // `make run` is a release build: wraps (a debug build would panic here).
    let w = neg_i32(black_box(i32::MIN));
    let f = neg_f64(black_box(0.0)); // -0.0: only the sign bit changes
    let v = neg_v(black_box(V(1, -2)));
    println!("r = {r}, -i32::MIN = {w}, -0.0 = {f}, v = ({}, {})", v.0, v.1);
}
