// `const` declares a compile-time constant: the value is inlined at each use (no address of its own).
// `const fn` can be evaluated at compile time.
use std::hint::black_box;

const SECS_PER_MIN: u64 = 60;
const SECS_PER_HOUR: u64 = minutes(60); // evaluated by the compiler

const fn minutes(m: u64) -> u64 {
    m * SECS_PER_MIN
}

#[unsafe(no_mangle)]
#[inline(never)]
pub fn to_secs(h: u64, m: u64) -> u64 {
    h * SECS_PER_HOUR + minutes(m) // SECS_PER_HOUR becomes the literal 3600
}

fn main() {
    let s = to_secs(black_box(2), black_box(30));
    println!("2h30m = {s} s");
}
