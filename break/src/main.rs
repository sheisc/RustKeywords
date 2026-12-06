// `break` immediately exits the innermost loop (or a labelled one).
// Inside `loop` it may carry a value; in `for`/`while` it may not.
use std::hint::black_box;

#[unsafe(no_mangle)]
#[inline(never)]
pub fn first_neg(xs: &[i32]) -> usize {
    let mut idx = xs.len(); // "not found"
    for (i, &x) in xs.iter().enumerate() {
        if x < 0 {
            idx = i;
            break; // stop scanning at the first match
        }
    }
    idx
}

fn main() {
    let data = [4, 8, -1, 7, -3];
    let r = first_neg(black_box(&data));
    println!("first_neg = {r}");
}
