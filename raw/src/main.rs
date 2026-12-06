// `&raw const place` / `&raw mut place` create a raw pointer (*const T / *mut T)
// directly, WITHOUT first creating a reference. This matters for places where a
// reference would be UB, e.g. unaligned fields of a #[repr(packed)] struct.
// Creating the pointer is safe; only dereferencing it needs `unsafe`.

#[repr(C, packed)]
pub struct Packed {
    tag: u8,
    val: u32, // at offset 1: unaligned, so `&p.val` is a compile error
}

/// Bump the unaligned field through a raw pointer.
#[unsafe(no_mangle)]
#[inline(never)]
pub fn bump_packed(p: &mut Packed) {
    let ptr: *mut u32 = &raw mut p.val; // no intermediate &mut u32
    // SAFETY: ptr is valid; read/write_unaligned handle the misalignment.
    unsafe { ptr.write_unaligned(ptr.read_unaligned() + 1) };
}

fn main() {
    let mut p = Packed { tag: 7, val: std::hint::black_box(41) };
    bump_packed(&mut p);
    let c: *const u8 = &raw const p.tag; // raw const borrow
    let (tag, val) = (unsafe { *c }, p.val); // copy packed field out by value
    println!("tag = {tag}, val = {val}");
}
