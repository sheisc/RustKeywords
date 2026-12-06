// Body of `mod geometry;` -- this file *is* the module `crate::geometry`.

#[unsafe(no_mangle)]
#[inline(never)]
pub fn area(w: u32, h: u32) -> u32 {
    w * h
}
