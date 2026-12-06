// `in` separates the pattern from the iterable in a `for` loop:
// `for PATTERN in EXPR`. EXPR goes through IntoIterator; for `&[i32]`
// that yields `&i32` items, which the pattern `&x` destructures.
use std::hint::black_box;

#[unsafe(no_mangle)]
#[inline(never)]
pub fn sum_slice(xs: &[i32]) -> i32 {
    let mut s = 0;
    for &x in xs {
        s += x;
    }
    s
}

fn main() {
    let data = [1, 2, 3, 4, 5];
    let r = sum_slice(black_box(&data));
    println!("sum_slice([1..=5]) = {r}");
}
