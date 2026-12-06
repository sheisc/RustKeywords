// `a &= b` is bitwise AND assignment: `a = a & b`, but the place `a` is evaluated only once.
use std::hint::black_box;
use std::ops::BitAndAssign;

// Built-in `&=` on a primitive: the indexed place `v[i]` is computed (and bounds-checked) once.
#[unsafe(no_mangle)]
#[inline(never)]
pub fn bitand_assign_u8(v: &mut [u8; 4], i: usize, n: u8) {
    v[i] &= n;
}

// A user type: `&=` on it is a call to `BitAndAssign::bitand_assign(&mut self, rhs)`.
#[derive(Clone, Copy, Debug)]
pub struct Bits(pub u8);

impl BitAndAssign<u8> for Bits {
    fn bitand_assign(&mut self, rhs: u8) {
        self.0 &= rhs; // forwards to the built-in operator on u8
    }
}

#[unsafe(no_mangle)]
#[inline(never)]
pub fn bitand_assign_bits(b: &mut Bits, n: u8) {
    *b &= n; // same as `Bits::bitand_assign(&mut *b, n)`
}

fn main() {
    let mut v = [0b1111_0000u8, 0b1100, 0, 0];
    bitand_assign_u8(&mut v, black_box(1), black_box(0b1010));
    let mut b = Bits(black_box(0b1100));
    bitand_assign_bits(&mut b, black_box(0b1010));
    println!("v[1] = {:#010b}, b = {:#010b}", v[1], b.0);
}
