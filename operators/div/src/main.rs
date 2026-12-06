// `a / b` divides, truncating toward zero on integers.
// Division by zero and i32::MIN / -1 always panic (debug and release).
// On any other type it is sugar for `std::ops::Div::div(a, b)`.
use std::hint::black_box;
use std::ops::Div;

#[derive(Clone, Copy)]
pub struct V(i32, i32); // a tiny 2D vector

impl Div for V {
    type Output = V;
    fn div(self, o: V) -> V {
        V(self.0 / o.0, self.1 / o.1) // built-in `/` on the i32 fields
    }
}

// Built-in `/` on a primitive: a single MIR/LLVM instruction (plus checks).
#[unsafe(no_mangle)]
#[inline(never)]
pub fn div_i32(a: i32, b: i32) -> i32 {
    a / b
}

// Overloaded `/`: a call to `<V as Div>::div`.
#[unsafe(no_mangle)]
#[inline(never)]
pub fn div_v(p: V, q: V) -> V {
    p / q
}

fn main() {
    let r = div_i32(black_box(-7), black_box(2));
    let v = div_v(black_box(V(10, 20)), black_box(V(3, -6)));
    println!("r = {r}, v = ({}, {})", v.0, v.1);
    // Division by zero panics even in release builds (no silent UB like in C).
    let z = std::panic::catch_unwind(|| div_i32(black_box(1), black_box(0)));
    println!("1 / 0 panicked: {}", z.is_err());
}
