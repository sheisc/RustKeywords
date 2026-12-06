// Edition 2024 requires `unsafe extern "C" { ... }`: declaring foreign items is
// itself an unsafe promise that the signatures are right. Inside such a block,
// `safe fn` marks an item as callable WITHOUT an `unsafe` block (the default,
// or explicit `unsafe fn`, requires one). libc's `abs` has no preconditions.

unsafe extern "C" {
    pub safe fn abs(x: i32) -> i32; // safe to call
    pub unsafe fn labs(x: i64) -> i64; // still needs unsafe { }
}

#[unsafe(no_mangle)]
#[inline(never)]
pub fn distance(a: i32, b: i32) -> i32 {
    abs(a.wrapping_sub(b)) // no `unsafe` block needed
}

fn main() {
    let d = distance(std::hint::black_box(3), std::hint::black_box(10));
    let l = unsafe { labs(std::hint::black_box(-5)) };
    println!("distance = {d}, labs = {l}");
}
