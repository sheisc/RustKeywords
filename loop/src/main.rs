// `loop` repeats its body forever; the only ways out are `break`
// (optionally with a value, which becomes the value of the `loop`
// expression), `return`, or a panic.
use std::hint::black_box;

#[unsafe(no_mangle)]
#[inline(never)]
pub fn next_pow2(n: u32) -> u32 {
    let mut p = 1;
    // The type of this `loop` expression is u32 because of `break p`.
    loop {
        if p >= n {
            break p;
        }
        p *= 2;
    }
}

fn main() {
    let r = next_pow2(black_box(100));
    println!("next_pow2(100) = {r}");
}
