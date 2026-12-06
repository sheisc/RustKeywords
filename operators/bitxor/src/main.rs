// `a ^ b` is bitwise exclusive OR. On integers it is a single machine instruction;
// on `bool` it is the non-short-circuiting logical version. For other types it
// calls std::ops::BitXor::bitxor.
use std::hint::black_box;
use std::ops::BitXor;

// Built-in: integers and bool; both operands are always evaluated.
#[unsafe(no_mangle)]
#[inline(never)]
pub fn bitxor_u32(a: u32, b: u32) -> u32 {
    a ^ b
}

#[unsafe(no_mangle)]
#[inline(never)]
pub fn bitxor_bool(a: bool, b: bool) -> bool {
    a ^ b // no short-circuit (unlike && / ||)
}

// A user type: `^` becomes a call to `<Flags as BitXor>::bitxor`.
#[derive(Clone, Copy, Debug)]
pub struct Flags(u8);

impl BitXor for Flags {
    type Output = Flags;
    fn bitxor(self, rhs: Flags) -> Flags {
        Flags(self.0 ^ rhs.0)
    }
}

#[unsafe(no_mangle)]
#[inline(never)]
pub fn bitxor_flags(a: Flags, b: Flags) -> Flags {
    a ^ b
}

fn main() {
    let r = bitxor_u32(black_box(0b1100), black_box(0b1010));
    let t = bitxor_bool(black_box(true), black_box(false));
    let f = bitxor_flags(black_box(Flags(0b1100)), black_box(Flags(0b1010)));
    println!("0b1100 ^ 0b1010 = {r:#06b}, true ^ false = {t}, flags = {f:?}");
}
