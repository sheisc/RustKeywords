// `type` declares a type ALIAS: a new name for an existing type.
// It is NOT a new type: Meters and u32 are interchangeable.
use std::hint::black_box;

type Meters = u32;

#[unsafe(no_mangle)]
#[inline(never)]
fn double(m: Meters) -> Meters {
    m * 2
}

fn main() {
    let plain: u32 = black_box(21);
    let d = double(plain); // a plain u32 is accepted: same type
    println!("double(21) = {d}");
}
