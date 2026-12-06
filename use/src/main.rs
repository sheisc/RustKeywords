// `use` brings a path into scope under a short name. It creates an alias only:
// no code, no runtime import -- `max` below is exactly `std::cmp::max`.
use std::cmp::max;
use std::collections::HashMap as Map; // `as` renames the imported item

mod shapes {
    pub fn perimeter(w: u32, h: u32) -> u32 {
        2 * (w + h)
    }
}
use shapes::perimeter; // works for our own modules too

#[unsafe(no_mangle)]
#[inline(never)]
pub fn biggest(a: u32, b: u32) -> u32 {
    // Same as std::cmp::max(a, b) and shapes::perimeter(a, b).
    max(a, b) + perimeter(a, b)
}

fn main() {
    let a = std::hint::black_box(3);
    let b = std::hint::black_box(7);
    let mut m = Map::new();
    m.insert("result", biggest(a, b));
    println!("{:?}", m);
}
