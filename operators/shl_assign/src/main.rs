// `a <<= b` is left shift assignment: `a = a << b`, but the place `a` is evaluated only once.
use std::hint::black_box;
use std::ops::ShlAssign;

// Built-in `<<=` on a primitive: the indexed place `v[i]` is computed (and bounds-checked) once.
#[unsafe(no_mangle)]
#[inline(never)]
pub fn shl_assign_u8(v: &mut [u8; 4], i: usize, n: u32) {
    // debug: panics if n >= 8 ("attempt to shift ... with overflow"); release: n is masked (n & 7)
    v[i] <<= n;
}

// A user type: `<<=` on it is a call to `ShlAssign::shl_assign(&mut self, rhs)`.
#[derive(Clone, Copy, Debug)]
pub struct Bits(pub u8);

impl ShlAssign<u32> for Bits {
    fn shl_assign(&mut self, rhs: u32) {
        self.0 <<= rhs; // forwards to the built-in operator on u8
    }
}

#[unsafe(no_mangle)]
#[inline(never)]
pub fn shl_assign_bits(b: &mut Bits, n: u32) {
    *b <<= n; // same as `Bits::shl_assign(&mut *b, n)`
}

fn main() {
    let mut v = [0b1111_0000u8, 0b1100, 0, 0];
    shl_assign_u8(&mut v, black_box(1), black_box(3));
    let mut b = Bits(black_box(0b1100));
    shl_assign_bits(&mut b, black_box(3));
    println!("v[1] = {:#010b}, b = {:#010b}", v[1], b.0);
}
