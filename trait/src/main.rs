// `trait` declares a set of methods that types can implement (an interface).
// Used as a generic bound, calls are resolved at compile time (static dispatch).
use std::hint::black_box;

trait Area {
    fn area(&self) -> u32;
}

struct Square(u32);

impl Area for Square {
    fn area(&self) -> u32 {
        self.0 * self.0
    }
}

// Generic over any `T: Area`; monomorphized per T, so `x.area()` is a direct call.
fn twice<T: Area>(x: &T) -> u32 {
    x.area() * 2
}

#[unsafe(no_mangle)]
#[inline(never)]
fn square_twice(s: &Square) -> u32 {
    twice(s) // instantiates twice::<Square>
}

fn main() {
    let s = Square(black_box(3));
    println!("twice area = {}", square_twice(&s));
}
