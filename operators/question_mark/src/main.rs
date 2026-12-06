// `expr?` unwraps a success value or returns early with the failure:
// it desugars to `match Try::branch(expr) { Continue(v) => v, Break(r) => return FromResidual::from_residual(r) }`.
use std::hint::black_box;

// Option: `?` on None returns None from the whole function.
#[unsafe(no_mangle)]
#[inline(never)]
pub fn add_opt(a: Option<i32>, b: Option<i32>) -> Option<i32> {
    Some(a? + b?)
}

// Result: `?` on Err(e) returns Err(From::from(e)) - here u8 -> u32.
#[unsafe(no_mangle)]
#[inline(never)]
pub fn checked_half(x: i32) -> Result<i32, u32> {
    let even: Result<i32, u8> = if x % 2 == 0 { Ok(x) } else { Err(1) };
    Ok(even? / 2)
}

fn main() {
    let s = add_opt(black_box(Some(2)), black_box(Some(3)));
    let n = add_opt(black_box(Some(2)), black_box(None));
    let h = checked_half(black_box(10));
    let e = checked_half(black_box(7));
    println!("{s:?} {n:?} {h:?} {e:?}");
}
