// `&expr` creates a shared borrow `&T`: a non-null, aligned pointer through which
// the target can be read (but not written) while any number of other `&T` coexist.
use std::hint::black_box;

// Both references may point to the same i32: shared borrows may alias.
#[unsafe(no_mangle)]
#[inline(never)]
pub fn sum_refs(a: &i32, b: &i32) -> i32 {
    *a + *b
}

#[unsafe(no_mangle)]
#[inline(never)]
pub fn twice(x: i32) -> i32 {
    let r = &x; // borrowing a local forces it into memory (a stack slot) at O0
    sum_refs(r, r) // two live shared borrows of the same place: fine
}

fn main() {
    let x = black_box(21);
    let y = black_box(1);
    let s = sum_refs(&x, &y);
    let t = twice(black_box(4));
    println!("sum_refs = {s}, twice(4) = {t}");
}
