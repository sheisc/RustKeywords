// `super` is a relative path root meaning "the parent module" of the current one.
// It can be chained: `super::super::x`.

fn base() -> u32 {
    40 // private to the crate root, yet visible to child modules
}

mod outer {
    pub fn bonus() -> u32 {
        2
    }

    pub mod inner {
        #[unsafe(no_mangle)]
        #[inline(never)]
        pub fn total(x: u32) -> u32 {
            // super        = crate::outer
            // super::super = crate (the root)
            x + super::bonus() + super::super::base()
        }
    }
}

fn main() {
    let x = std::hint::black_box(1);
    println!("{}", outer::inner::total(x));
}
