// `ref` in a pattern binds by reference instead of moving/copying the matched value.
use std::hint::black_box;

#[unsafe(no_mangle)]
#[inline(never)]
pub fn name_len(pair: &(String, u32)) -> usize {
    // `ref name` makes `name: &String` (borrow), so nothing is moved out of `*pair`.
    // Equivalent to `let (name, _) = pair;` via default binding modes.
    let (ref name, _) = *pair;
    name.len()
}

#[unsafe(no_mangle)]
#[inline(never)]
pub fn add_one(opt: &mut Option<u32>) {
    // `ref mut v` makes `v: &mut u32` pointing into the Option.
    if let Some(ref mut v) = *opt {
        *v += 1;
    }
}

fn main() {
    let pair = (String::from(black_box("ferris")), 7);
    let n = name_len(&pair);
    let mut o = black_box(Some(41));
    add_one(&mut o);
    println!("{} has len {n}; o = {o:?}", pair.0); // pair still usable: not moved
}
