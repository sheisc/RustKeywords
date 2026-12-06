// `impl` attaches functions (methods / associated functions) to a type,
// or implements a trait for a type. Methods are ordinary functions whose
// first parameter is the receiver (`self`).
use std::hint::black_box;

struct Counter {
    n: u32,
}

impl Counter {
    // A method: `c.bump(k)` is sugar for `Counter::bump(&mut c, k)`.
    #[unsafe(no_mangle)]
    #[inline(never)]
    fn bump(&mut self, k: u32) {
        self.n += k;
    }
}

fn main() {
    let mut c = Counter { n: black_box(1) };
    c.bump(black_box(41));
    println!("n = {}", c.n);
}
