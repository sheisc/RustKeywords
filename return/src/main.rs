// `return expr` leaves the current function immediately with `expr`.
// The final expression of a function body (no semicolon) is an
// implicit return; `return` is mainly for early exits.
use std::hint::black_box;

#[unsafe(no_mangle)]
#[inline(never)]
pub fn safe_div(a: i32, b: i32) -> i32 {
    if b == 0 {
        return -1; // early exit: avoid the division by zero
    }
    a / b // implicit return of the tail expression
}

fn main() {
    let r = (safe_div(black_box(10), black_box(3)), safe_div(black_box(1), black_box(0)));
    println!("safe_div(10,3), safe_div(1,0) = {r:?}");
}
