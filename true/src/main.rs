// `true` is the boolean literal of type `bool` (1 byte in memory, value 1).
use std::hint::black_box;

#[unsafe(no_mangle)]
#[inline(never)]
pub fn is_adult(age: u32) -> bool {
    if age >= 18 {
        return true; // the literal `true`
    }
    false
}

fn main() {
    let a = is_adult(black_box(20));
    println!("is_adult(20) = {a}, true as u8 = {}", true as u8);
}
