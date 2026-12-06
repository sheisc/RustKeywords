// `mut` makes a binding reassignable (`let mut`) or a reference exclusive & writable (`&mut T`).
use std::hint::black_box;

// `&mut i32`: an exclusive, writable borrow. Exclusivity lets rustc tell LLVM `noalias`.
#[unsafe(no_mangle)]
#[inline(never)]
pub fn bump(counter: &mut i32, by: i32) {
    *counter += by; // write through the mutable reference
}

#[unsafe(no_mangle)]
#[inline(never)]
pub fn sum_to(n: u32) -> u32 {
    let mut total = 0; // `let mut`: this binding may be reassigned
    let mut i = 1;
    while i <= n {
        total += i;
        i += 1;
    }
    total
}

fn main() {
    let mut c = 10; // must be `mut` to hand out `&mut c`
    bump(&mut c, black_box(5));
    let s = sum_to(black_box(10));
    println!("c = {c}, sum_to(10) = {s}");
}
