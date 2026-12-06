// `_` is the wildcard pattern: it matches anything and binds nothing.
// (Also used as an inferred type `Vec<_>` and in numeric literals 1_000.)
use std::hint::black_box;

#[unsafe(no_mangle)]
#[inline(never)]
pub fn classify(p: (i32, i32)) -> u32 {
    match p {
        (0, 0) => 0,
        (0, _) | (_, 0) => 1, // `_`: "any value here, I don't care"
        _ => 2,               // catch-all arm
    }
}

fn main() {
    let _ = black_box(1_000); // `let _ =` does not bind: the value is dropped immediately
    let v: Vec<_> = (0..3).map(|i| classify(black_box((i, 1 - i)))).collect();
    println!("{v:?}");
}
