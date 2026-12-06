// `unsafe` unlocks operations the compiler cannot prove sound, e.g. dereferencing a raw
// pointer or calling an `unsafe fn`. The programmer promises the invariants hold.
//  * `unsafe fn` : callers must uphold a documented contract.
//  * `unsafe { }`: "I checked the contract here". In edition 2024, unsafe ops inside an
//                  `unsafe fn` still need their own `unsafe {}` block (unsafe_op_in_unsafe_fn).

/// # Safety
/// `p` must be non-null, aligned, and point to `n` initialized u32s.
#[unsafe(no_mangle)]
#[inline(never)]
pub unsafe fn sum_raw(p: *const u32, n: usize) -> u32 {
    let mut total = 0;
    for i in 0..n {
        total += unsafe { *p.add(i) }; // raw pointer arithmetic + deref: no bounds check
    }
    total
}

fn main() {
    let v = std::hint::black_box([1u32, 2, 3, 4]);
    // SAFETY: the pointer and length come from a live array.
    let s = unsafe { sum_raw(v.as_ptr(), v.len()) };
    println!("{s}");
}
