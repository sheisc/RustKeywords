// `a >> n` shifts `a` right by `n` bits: arithmetic (sign-filling) for signed
// integers, logical (zero-filling) for unsigned. A shift amount >= the bit width
// panics in debug builds and is masked in release. Overloadable via std::ops::Shr.
use std::hint::black_box;
use std::ops::Shr;

#[unsafe(no_mangle)]
#[inline(never)]
pub fn shr_i32(a: i32, n: u32) -> i32 {
    a >> n // signed: copies of the sign bit come in on the left (LLVM `ashr`)
}

#[unsafe(no_mangle)]
#[inline(never)]
pub fn shr_u32(a: u32, n: u32) -> u32 {
    a >> n // unsigned: zeros come in on the left (LLVM `lshr`)
}

// A user type: `>>` becomes a call to `<Bits as Shr<u32>>::shr`.
#[derive(Clone, Copy, Debug)]
pub struct Bits(u8);

impl Shr<u32> for Bits {
    type Output = Bits;
    fn shr(self, n: u32) -> Bits {
        Bits(self.0.wrapping_shr(n))
    }
}

#[unsafe(no_mangle)]
#[inline(never)]
pub fn shr_bits(a: Bits, n: u32) -> Bits {
    a >> n
}

fn main() {
    let s = shr_i32(black_box(-16), black_box(2));
    let u = shr_u32(black_box(0xFFFF_FFF0), black_box(2));
    let b = shr_bits(black_box(Bits(0b1000)), black_box(3));
    println!("-16 >> 2 = {s}, 0xFFFFFFF0 >> 2 = {u:#x}, {b:?}");
}
