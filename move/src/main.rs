// `move` before a closure makes it capture variables BY VALUE (ownership moves into the
// closure) instead of by reference. Needed when the closure outlives the current frame,
// e.g. returned from a function or sent to another thread.

#[unsafe(no_mangle)]
#[inline(never)]
pub fn make_counter(name: String) -> Box<dyn Fn(u32) -> usize> {
    // Without `move`, the closure would borrow `name`, which dies at the end of this
    // function -> error[E0373]. With `move`, the String is stored inside the closure.
    Box::new(move |n| name.len() * n as usize)
}

fn main() {
    let name = std::hint::black_box(String::from("ferris"));
    let f = make_counter(name);
    // println!("{name}"); // error[E0382]: borrow of moved value: `name`
    println!("{}", f(std::hint::black_box(3)));
}
