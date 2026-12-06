// `for pat in expr { body }` turns `expr` into an iterator with
// IntoIterator::into_iter and calls `next()` until it returns `None`,
// binding each item to `pat`.
use std::hint::black_box;

#[unsafe(no_mangle)]
#[inline(never)]
pub fn sum_to(n: u64) -> u64 {
    let mut total = 0;
    // `1..=n` is a RangeInclusive<u64>; no index variable to manage by hand.
    for i in 1..=n {
        total += i;
    }
    total
}

fn main() {
    let r = sum_to(black_box(100));
    println!("sum_to(100) = {r}");
}
