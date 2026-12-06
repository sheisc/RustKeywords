// `dyn Trait` is a trait object: a value of unknown concrete type, used via
// a fat pointer (data ptr + vtable ptr). Method calls go through the vtable
// at run time (dynamic dispatch).
use std::hint::black_box;

trait Shape {
    fn area(&self) -> u32;
}
struct Square(u32);
struct Rect(u32, u32);
impl Shape for Square {
    fn area(&self) -> u32 { self.0 * self.0 }
}
impl Shape for Rect {
    fn area(&self) -> u32 { self.0 * self.1 }
}

// One compiled function for every Shape: it cannot know which `area` to call.
#[unsafe(no_mangle)]
#[inline(never)]
fn describe(s: &dyn Shape) -> u32 {
    s.area() + 1
}

fn main() {
    let shapes: [&dyn Shape; 2] = [&Square(black_box(3)), &Rect(black_box(4), 5)];
    for s in shapes {
        println!("describe = {}", describe(black_box(s)));
    }
}
