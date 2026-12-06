// `else` gives the alternative branch of an `if`. `else if` chains tests:
// the first true condition wins, the final `else` catches everything else.
use std::hint::black_box;

#[unsafe(no_mangle)]
#[inline(never)]
pub fn classify(n: i32) -> u32 {
    if n < 0 {
        0 // negative
    } else if n == 0 {
        1 // zero
    } else {
        2 // positive
    }
}

fn main() {
    let r = (classify(black_box(-5)), classify(black_box(0)), classify(black_box(9)));
    println!("classify(-5, 0, 9) = {r:?}");
}
