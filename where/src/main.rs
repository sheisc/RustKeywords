// `where` states trait bounds on generic parameters in a separate clause.
// `fn f<T>(..) where T: Bound` means exactly the same as `fn f<T: Bound>(..)`.
use std::hint::black_box;
use std::ops::Add;

// Generic => cannot be #[no_mangle]; each instantiation gets a mangled name
// containing "sum3" (grep for it in the .ll files).
#[inline(never)]
fn sum3<T>(a: T, b: T, c: T) -> T
where
    T: Add<Output = T> + Copy,
{
    a + b + c
}

fn main() {
    let x = sum3(black_box(1u32), 2, 3); // sum3::<u32>
    let y = sum3(black_box(1.5f64), 2.0, 3.0); // sum3::<f64>
    println!("{x} {y}");
}
