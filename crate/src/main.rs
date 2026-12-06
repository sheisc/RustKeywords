// `crate` is a path root meaning "the root module of the current crate".
// `crate::x::y` is an absolute path, valid from any module depth.
// (`pub(crate)` uses the same keyword: visible anywhere in this crate only.)

pub(crate) const SCALE: u32 = 100;

mod deep {
    pub mod deeper {
        #[unsafe(no_mangle)]
        #[inline(never)]
        pub fn scaled(x: u32) -> u32 {
            // Absolute paths from the crate root, regardless of where we are:
            x * crate::SCALE + crate::helpers::offset()
        }
    }
}

mod helpers {
    pub fn offset() -> u32 {
        7
    }
}

fn main() {
    let x = std::hint::black_box(3);
    println!("{}", crate::deep::deeper::scaled(x)); // `crate::` works in main too
}
