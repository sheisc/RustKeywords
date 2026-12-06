// `&mut expr` creates an exclusive borrow `&mut T`: while it is live, no other
// reference to that place may be used, so the target can be written through it.
use std::hint::black_box;

// `a` and `b` can never alias, so the compiler may keep `*a` in a register
// across the write to `*b` (LLVM `noalias`).
#[unsafe(no_mangle)]
#[inline(never)]
pub fn add_twice(a: &mut i32, b: &mut i32) -> i32 {
    *a += 1;
    *b = 10; // cannot change *a: the borrows are exclusive
    *a + *a
}

// Through a shared `&i32` we could not write at all; with raw pointers
// (`*mut i32`) we would lose the no-alias guarantee.
fn main() {
    let mut x = black_box(1);
    let mut y = black_box(2);
    let r = add_twice(&mut x, &mut y);
    // add_twice(&mut x, &mut x) would be rejected by the borrow checker (E0499).
    println!("r = {r}, x = {x}, y = {y}");
}
