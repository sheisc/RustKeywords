// `place /= value` is compound assignment: division in place. The place is
// evaluated once. For non-primitive types it calls `DivAssign::div_assign(&mut place, value)`.
use std::hint::black_box;
use std::ops::DivAssign;

// Primitive: panics if y == 0 or if x == i32::MIN && y == -1 (in every build).
#[unsafe(no_mangle)]
#[inline(never)]
pub fn div_assign_int(x: &mut i32, y: i32) {
    *x /= y;
}

#[derive(Debug, Clone, Copy)]
pub struct Meters(pub i32);

impl DivAssign for Meters {
    fn div_assign(&mut self, rhs: Meters) {
        self.0 /= rhs.0;
    }
}

// User type: `/=` is a call to `<Meters as DivAssign>::div_assign`.
#[unsafe(no_mangle)]
#[inline(never)]
pub fn div_assign_meters(a: &mut Meters, b: Meters) {
    *a /= b;
}

fn main() {
    let mut x = -17;
    div_assign_int(&mut x, black_box(5));
    let mut m = Meters(17);
    div_assign_meters(&mut m, black_box(Meters(5)));
    println!("x = {x}, m = {m:?}");
}
