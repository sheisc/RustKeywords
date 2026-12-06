// `macro_rules!` defines a declarative macro: pattern -> token substitution,
// expanded at compile time *before* type checking. `$x:expr` matches an
// expression; `$(...),*` repeats. Nothing of the macro survives to runtime.

macro_rules! sum {
    () => { 0 };                                   // base case
    ($head:expr $(, $tail:expr)*) => {             // recursive case
        $head + sum!($($tail),*)
    };
}

/// `sum!(a, b, c)` expands to `a + (b + (c + 0))`.
#[unsafe(no_mangle)]
#[inline(never)]
pub fn sum3(a: i32, b: i32, c: i32) -> i32 {
    sum!(a, b, c)
}

fn main() {
    let r = sum3(std::hint::black_box(1), std::hint::black_box(2), std::hint::black_box(3));
    println!("sum = {r}");
}
