// `a..=b` builds `RangeInclusive::new(a, b)` (b included). Unlike Range it has an extra
// `exhausted: bool` field, so `0..=u8::MAX` can yield 255 without overflowing.
use std::hint::black_box;
use std::ops::RangeInclusive;

// Builds the struct via a call to RangeInclusive::new (a lang item).
#[unsafe(no_mangle)]
#[inline(never)]
pub fn make_range(a: u8, b: u8) -> RangeInclusive<u8> {
    a..=b
}

// Count the items of `a..=b`; with b == 255 an `a..b+1` would overflow.
#[unsafe(no_mangle)]
#[inline(never)]
pub fn count_incl(a: u8, b: u8) -> u32 {
    let mut n = 0;
    for _ in a..=b {
        n += 1;
    }
    n
}

fn main() {
    let r = make_range(black_box(1), black_box(3));
    let c = count_incl(black_box(0), black_box(u8::MAX));
    let e = count_incl(black_box(5), black_box(4)); // empty: start > end
    println!("{r:?} count(0..=255)={c} count(5..=4)={e}");
}
