// `a..b` is sugar for the struct literal `Range { start: a, end: b }` (half-open: b excluded).
// `a..`, `..b`, `..` build RangeFrom, RangeTo and RangeFull.
use std::hint::black_box;
use std::ops::Range;

// Just builds the struct: two integers, no computation.
#[unsafe(no_mangle)]
#[inline(never)]
pub fn make_range(a: u32, b: u32) -> Range<u32> {
    a..b
}

// Iterating a Range calls Iterator::next, which checks `start < end`.
#[unsafe(no_mangle)]
#[inline(never)]
pub fn sum_range(a: u32, b: u32) -> u32 {
    let mut total = 0;
    for i in a..b {
        total += i;
    }
    total
}

// Ranges also slice: `&s[1..3]` calls Index<Range<usize>> (with bounds checks).
#[unsafe(no_mangle)]
#[inline(never)]
pub fn mid(s: &[u8]) -> &[u8] {
    &s[1..3]
}

fn main() {
    let r = make_range(black_box(2), black_box(5));
    let s = sum_range(black_box(1), black_box(5));
    let m = mid(black_box(&[10, 20, 30, 40]));
    println!("{r:?} len={} sum={s} mid={m:?}", r.len());
}
