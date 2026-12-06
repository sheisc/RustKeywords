// Edition 2024 requires `unsafe extern "C" { ... }`: declaring foreign items is
// itself an unsafe promise that the signatures are right. Inside such a block,
// `safe fn` marks an item as callable WITHOUT an `unsafe` block (the default,
// or explicit `unsafe fn`, requires one). `safe` is only correct when the
// function is sound for EVERY input: `fabs` is defined for every double.
// (C's `abs` is NOT: abs(INT_MIN) is undefined behaviour.)

use core::ffi::c_char;

unsafe extern "C" {
    pub safe fn fabs(x: f64) -> f64; // safe to call
    pub unsafe fn strlen(s: *const c_char) -> usize; // needs unsafe { }
}

#[unsafe(no_mangle)]
#[inline(never)]
pub fn distance(a: f64, b: f64) -> f64 {
    fabs(a - b) // no `unsafe` block needed
}

fn main() {
    let d = distance(std::hint::black_box(3.0), std::hint::black_box(10.5));
    let s = std::hint::black_box(c"hello".as_ptr());
    // SAFETY: `s` points to a valid NUL-terminated C string literal ('static).
    let n = unsafe { strlen(s) };
    println!("distance = {d}, strlen = {n}");
}
