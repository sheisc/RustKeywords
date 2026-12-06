// `a | b` is bitwise OR. On integers it is a single machine instruction;
// on `bool` it is the non-short-circuiting logical version. For other types it
// calls std::ops::BitOr::bitor.
use std::hint::black_box;
use std::ops::BitOr;

// Built-in: integers and bool; both operands are always evaluated.
#[unsafe(no_mangle)]
#[inline(never)]
pub fn bitor_u32(a: u32, b: u32) -> u32 {
    a | b
}

#[unsafe(no_mangle)]
#[inline(never)]
pub fn bitor_bool(a: bool, b: bool) -> bool {
    a | b // no short-circuit (unlike && / ||)
}

// A user type: `|` becomes a call to `<Flags as BitOr>::bitor`.
#[derive(Clone, Copy, Debug)]
pub struct Flags(u8);

impl BitOr for Flags {
    type Output = Flags;
    fn bitor(self, rhs: Flags) -> Flags {
        Flags(self.0 | rhs.0)
    }
}

#[unsafe(no_mangle)]
#[inline(never)]
pub fn bitor_flags(a: Flags, b: Flags) -> Flags {
    a | b
}

fn main() {
    let r = bitor_u32(black_box(0b1100), black_box(0b1010));
    let t = bitor_bool(black_box(true), black_box(false));
    let f = bitor_flags(black_box(Flags(0b1100)), black_box(Flags(0b1010)));
    println!("0b1100 | 0b1010 = {r:#06b}, true | false = {t}, flags = {f:?}");
}
