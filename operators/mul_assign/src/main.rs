// `place *= value` is compound assignment: multiplication in place. The place is
// evaluated once. For non-primitive types it calls `MulAssign::mul_assign(&mut place, value)`.
use std::hint::black_box;
use std::ops::MulAssign;

// Primitive: overflow-checked in debug (panics), wrapping in release.
// `v[i]` is evaluated (and bounds-checked) only once.
#[unsafe(no_mangle)]
#[inline(never)]
pub fn bump_at(v: &mut [i32], i: usize, x: i32) {
    v[i] *= x;
}

#[derive(Debug, Clone, Copy)]
pub struct Meters(pub i32);

impl MulAssign for Meters {
    fn mul_assign(&mut self, rhs: Meters) {
        self.0 *= rhs.0;
    }
}

// User type: `*=` is a call to `<Meters as MulAssign>::mul_assign`.
#[unsafe(no_mangle)]
#[inline(never)]
pub fn bump_meters(a: &mut Meters, b: Meters) {
    *a *= b;
}

fn main() {
    let mut v = [10, 20, 30];
    bump_at(&mut v, black_box(1), black_box(3));
    let mut m = Meters(7);
    bump_meters(&mut m, black_box(Meters(2)));
    println!("v = {v:?}, m = {m:?}");
}
