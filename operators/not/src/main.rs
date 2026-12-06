// `!x` is logical NOT on `bool` and bitwise NOT (one's complement, C's `~`) on integers.
// It never overflows or panics. On any other type it is sugar for `std::ops::Not::not(x)`.
use std::hint::black_box;
use std::ops::Not;

#[derive(Clone, Copy)]
pub struct Flags(u8); // a tiny bit set

impl Not for Flags {
    type Output = Flags;
    fn not(self) -> Flags {
        Flags(!self.0) // built-in bitwise `!` on the u8
    }
}

// Built-in `!` on primitives: the same operator, two meanings.
#[unsafe(no_mangle)]
#[inline(never)]
pub fn not_bool(b: bool) -> bool {
    !b
}

#[unsafe(no_mangle)]
#[inline(never)]
pub fn not_u8(x: u8) -> u8 {
    !x
}

// Overloaded `!`: a call to `<Flags as Not>::not`.
#[unsafe(no_mangle)]
#[inline(never)]
pub fn not_flags(f: Flags) -> Flags {
    !f
}

fn main() {
    let b = not_bool(black_box(true));
    let x = not_u8(black_box(0b1010_0000));
    let f = not_flags(black_box(Flags(0x0f)));
    println!("!true = {b}, !0b1010_0000 = {x:#010b}, !Flags(0x0f) = {:#04x}", f.0);
}
