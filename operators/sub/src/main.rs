// `a - b` subtracts; on integers it panics on overflow in debug builds and wraps in release.
// On any other type it is sugar for `std::ops::Sub::sub(a, b)`.
use std::hint::black_box;
use std::ops::Sub;

#[derive(Clone, Copy)]
pub struct V(i32, i32); // a tiny 2D vector

impl Sub for V {
    type Output = V;
    fn sub(self, o: V) -> V {
        V(self.0 - o.0, self.1 - o.1) // built-in `-` on the i32 fields
    }
}

// Built-in `-` on a primitive: a single MIR/LLVM instruction (plus checks).
#[unsafe(no_mangle)]
#[inline(never)]
pub fn sub_i32(a: i32, b: i32) -> i32 {
    a - b
}

// Overloaded `-`: a call to `<V as Sub>::sub`.
#[unsafe(no_mangle)]
#[inline(never)]
pub fn sub_v(p: V, q: V) -> V {
    p - q
}

fn main() {
    let r = sub_i32(black_box(2), black_box(3));
    // `make run` is a release build: overflow wraps (a debug build would panic here).
    let w = sub_i32(black_box(i32::MIN), black_box(1));
    let v = sub_v(black_box(V(1, 2)), black_box(V(10, 20)));
    println!("r = {r}, wrapped = {w}, v = ({}, {})", v.0, v.1);
}
