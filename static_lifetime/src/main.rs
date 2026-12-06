// `'static` is the lifetime that lasts for the whole program run.
// String literals are `&'static str`: their bytes live in the binary's
// read-only data, so a reference to them can be returned from anywhere.
// `T: 'static` as a bound means "T contains no borrows shorter than 'static".

static GREETINGS: [&str; 2] = ["hello", "bye"]; // a `static` item: lives forever

/// Returns a reference that outlives any caller: no input lifetime needed.
#[unsafe(no_mangle)]
#[inline(never)]
pub fn pick_greeting(i: usize) -> &'static str {
    GREETINGS[i & 1]
}

fn main() {
    let s: &'static str = pick_greeting(std::hint::black_box(1));
    // Because it is 'static, it may be moved into a thread (spawn needs F: 'static).
    let h = std::thread::spawn(move || s.len());
    println!("{s} {}", h.join().unwrap());
}
