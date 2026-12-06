// `struct` defines a product type: named fields laid out together in memory.
use std::hint::black_box;

struct Rect {
    w: u32, // field 0
    h: u32, // field 1
}

// Takes a reference: the callee receives a pointer and reads fields at fixed offsets.
#[unsafe(no_mangle)]
#[inline(never)]
fn area(r: &Rect) -> u32 {
    r.w * r.h
}

fn main() {
    let r = Rect { w: black_box(6), h: black_box(7) };
    println!("area = {}", area(&r));
}
