// `static` declares one global item with a fixed address living for the whole program.
// `static mut` is allowed but unsafe; prefer interior mutability such as atomics.
use std::hint::black_box;
use std::sync::atomic::{AtomicU32, Ordering};

static GREETING: &str = "hello"; // immutable global, placed in read-only data
static CALLS: AtomicU32 = AtomicU32::new(0); // mutable global via an atomic

#[unsafe(no_mangle)]
#[inline(never)]
pub fn count_call(n: u32) -> u32 {
    CALLS.fetch_add(n, Ordering::Relaxed) + n // every call touches the same memory
}

fn main() {
    count_call(black_box(1));
    let c = count_call(black_box(2));
    println!("{GREETING}: CALLS = {c}");
}
