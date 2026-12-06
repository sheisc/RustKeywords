// `match` compares a value against patterns top to bottom and runs the
// arm of the first one that matches. It must be exhaustive: every
// possible value has to be covered (here `_` catches the rest).
use std::hint::black_box;

#[unsafe(no_mangle)]
#[inline(never)]
pub fn http_class(code: u16) -> u32 {
    match code {
        200 => 1,         // single value
        301 | 302 => 2,   // alternatives
        404 => 3,
        500..=599 => 4,   // inclusive range
        _ => 0,           // wildcard: everything else
    }
}

fn main() {
    let r = (http_class(black_box(302)), http_class(black_box(503)), http_class(black_box(7)));
    println!("http_class(302, 503, 7) = {r:?}");
}
