// `false` is the boolean literal of type `bool` (1 byte in memory, value 0).
use std::hint::black_box;

#[unsafe(no_mangle)]
#[inline(never)]
pub fn has_zero(xs: &[i32]) -> bool {
    let mut found = false; // start with the literal `false`
    for &x in xs {
        if x == 0 {
            found = true;
        }
    }
    found
}

fn main() {
    let r = has_zero(black_box(&[3, 1, 4]));
    println!("has_zero([3,1,4]) = {r}, false as u8 = {}", false as u8);
}
