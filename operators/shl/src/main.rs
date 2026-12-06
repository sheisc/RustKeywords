// `a << n` shifts `a` left by `n` bits. A shift amount >= the bit width is an
// overflow: it panics in debug builds and is masked (`n & 31`) in release.
// For other types it calls std::ops::Shl::shl.
use std::hint::black_box;
use std::ops::Shl;

// Built-in on integers; the right operand may be any integer type.
#[unsafe(no_mangle)]
#[inline(never)]
pub fn shl_u32(a: u32, n: u32) -> u32 {
    a << n // bits shifted out are lost; zeros come in on the right
}

// A user type: `<<` becomes a call to `<Bits as Shl<u32>>::shl`.
#[derive(Clone, Copy, Debug)]
pub struct Bits(u8);

impl Shl<u32> for Bits {
    type Output = Bits;
    fn shl(self, n: u32) -> Bits {
        Bits(self.0.wrapping_shl(n)) // explicit: mask n to 0..8, never panic
    }
}

#[unsafe(no_mangle)]
#[inline(never)]
pub fn shl_bits(a: Bits, n: u32) -> Bits {
    a << n
}

fn main() {
    let r = shl_u32(black_box(1), black_box(4));
    let m = shl_u32(black_box(1), black_box(33)); // release: 1 << (33 & 31) = 2
    let b = shl_bits(black_box(Bits(0b0001)), black_box(3));
    println!("1 << 4 = {r}, 1 << 33 = {m} (release), {b:?}");
}
