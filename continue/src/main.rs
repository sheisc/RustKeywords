// `continue` skips the rest of the current iteration and jumps to the
// next one (re-checking the `while` condition / calling `next()` again).
use std::hint::black_box;

#[unsafe(no_mangle)]
#[inline(never)]
pub fn sum_odds(xs: &[u32]) -> u32 {
    let mut s = 0;
    for &x in xs {
        if x % 2 == 0 {
            continue; // even: skip the addition below
        }
        s += x;
    }
    s
}

fn main() {
    let data = [1, 2, 3, 4, 5, 6, 7];
    let r = sum_odds(black_box(&data));
    println!("sum_odds = {r}");
}
