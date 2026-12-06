// `Self` (capital S) is an alias for the implementing type inside an
// `impl` or `trait` block. Here `Self` == `Point`.
use std::hint::black_box;

struct Point {
    x: i32,
    y: i32,
}

impl Point {
    // `-> Self` and `Self { .. }` are just `-> Point` and `Point { .. }`.
    #[unsafe(no_mangle)]
    #[inline(never)]
    fn swapped(x: i32, y: i32) -> Self {
        Self { x: y, y: x }
    }
}

fn main() {
    let p = Point::swapped(black_box(1), black_box(2));
    println!("({}, {})", p.x, p.y);
}
