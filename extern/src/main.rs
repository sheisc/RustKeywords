// `extern` deals with foreign (non-Rust) ABIs and linkage.
//  * `unsafe extern "C" { ... }` declares functions defined elsewhere (here: libc, which std
//    already links). Edition 2024 requires the block to be marked `unsafe`; items can then be
//    marked `safe` (callable without `unsafe`) or default to `unsafe`.
//  * `extern "C" fn` defines a Rust function using the C calling convention.

use std::ffi::c_char;

unsafe extern "C" {
    safe fn fabs(x: f64) -> f64; // declared safe: fabs is defined for every input
    // (C's `abs` would NOT qualify: abs(INT_MIN) is undefined behavior)
    fn strlen(s: *const c_char) -> usize; // unsafe: needs a valid NUL-terminated pointer
}

// Callable from C as `size_t c_magnitude(double, const char*)`.
#[unsafe(no_mangle)]
#[inline(never)]
pub extern "C" fn c_magnitude(x: f64, s: *const c_char) -> usize {
    let len = unsafe { strlen(s) }; // caller must uphold strlen's contract
    fabs(x) as usize + len
}

fn main() {
    let x = std::hint::black_box(-5.0);
    let s = std::hint::black_box(c"hello".as_ptr());
    println!("{}", c_magnitude(x, s));
}
