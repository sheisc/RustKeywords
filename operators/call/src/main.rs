// `f(args)` calls a function. Callee may be a fn item (static call), a fn pointer
// (indirect call), or a closure / any `impl Fn*` (calls Fn::call / FnMut::call_mut / FnOnce::call_once).
use std::hint::black_box;

#[unsafe(no_mangle)]
#[inline(never)]
pub fn double(x: i32) -> i32 {
    x * 2
}

// Fn pointer: the target is only known at run time -> indirect call.
#[unsafe(no_mangle)]
#[inline(never)]
pub fn call_ptr(f: fn(i32) -> i32, x: i32) -> i32 {
    f(x)
}

// Closure: a struct of its captures; `add(x)` is `Fn::call(&add, (x,))`.
#[unsafe(no_mangle)]
#[inline(never)]
pub fn call_closure(k: i32, x: i32) -> i32 {
    let add = |y: i32| y + k; // captures `k` by reference
    add(x) + double(x) // closure call + direct call of a fn item
}

fn main() {
    let f: fn(i32) -> i32 = black_box(double); // fn item coerced to a fn pointer
    let a = call_ptr(f, black_box(5));
    let b = call_closure(black_box(1), black_box(5));
    println!("call_ptr = {a}, call_closure = {b}");
}
