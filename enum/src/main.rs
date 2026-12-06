// `enum` defines a sum type: a value is exactly ONE of several variants,
// each possibly carrying data. Stored as a discriminant tag + payload.
use std::hint::black_box;

enum Shape {
    Empty,
    Square(u32),
    Rect(u32, u32),
}

// `match` reads the tag and jumps to the matching arm.
#[unsafe(no_mangle)]
#[inline(never)]
fn area(s: &Shape) -> u32 {
    match s {
        Shape::Empty => 0,
        Shape::Square(a) => a * a,
        Shape::Rect(w, h) => w * h,
    }
}

fn main() {
    let shapes = [Shape::Empty, Shape::Square(black_box(3)), Shape::Rect(black_box(4), 5)];
    for s in &shapes {
        println!("area = {}", area(black_box(s)));
    }
}
