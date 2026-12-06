// `expr.name` reads a struct field at a fixed offset; `expr.0` does the same for
// tuples and tuple structs. If `expr` is a reference (or Box, ...), `.` auto-derefs it.
use std::hint::black_box;

pub struct Point {
    pub x: i32,
    pub y: i32,
}

// `p.y` on a `&Point`: auto-deref, i.e. `(*p).y` -> load at offset 4.
#[unsafe(no_mangle)]
#[inline(never)]
pub fn get_y(p: &Point) -> i32 {
    p.y
}

// Tuple index `.1`, and auto-deref through two references `&&(i64, i64)`.
#[unsafe(no_mangle)]
#[inline(never)]
pub fn second(t: &&(i64, i64)) -> i64 {
    t.1
}

fn main() {
    let p = Point { x: black_box(1), y: black_box(2) };
    let t = (black_box(3_i64), black_box(4_i64));
    let y = get_y(&p);
    let s = second(&&t);
    println!("p.x = {}, get_y = {y}, second = {s}", p.x);
}
