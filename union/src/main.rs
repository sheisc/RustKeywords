// A `union` stores all its fields in the SAME memory; size = largest field.
// Writing a field is safe; reading one is `unsafe`, because the compiler
// does not track which field was last written (no tag, unlike an enum).
// `union` is a contextual keyword: it only means this before an item name.

#[repr(C)]
pub union FloatBits {
    f: f32,
    u: u32,
}

/// Reinterpret an f32's bytes as u32 (what f32::to_bits does).
#[unsafe(no_mangle)]
#[inline(never)]
pub fn float_bits(x: f32) -> u32 {
    let v = FloatBits { f: x }; // initialize one field
    // SAFETY: every bit pattern is a valid u32.
    unsafe { v.u }
}

fn main() {
    let b = float_bits(std::hint::black_box(1.0));
    println!("bits = {b:#010x}, size = {}", size_of::<FloatBits>());
}
