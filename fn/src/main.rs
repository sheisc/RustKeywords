// `fn` declares a function: a named block of code with typed parameters
// and a return type. The last expression (no `;`) is the return value.
use std::hint::black_box;

#[unsafe(no_mangle)]
#[inline(never)]
fn add(a: i32, b: i32) -> i32 {
    a + b // tail expression = return value (overflow-checked in debug builds)
}

fn main() {
    let r = add(black_box(40), black_box(2));
    println!("add(40, 2) = {r}");
}
