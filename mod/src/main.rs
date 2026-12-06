// `mod` declares a module: a named namespace for items.
// `mod geometry;` (with a `;`) tells the compiler to load the module body from src/geometry.rs.
mod geometry;

// `mod name { ... }` defines a module inline, in this same file.
mod units {
    // Items are private to their module by default; `pub` exports them.
    pub fn cm_to_mm(cm: u32) -> u32 {
        cm * 10
    }
}

fn main() {
    let w = std::hint::black_box(3);
    let h = std::hint::black_box(4);
    // Items in a module are reached through its path: module::item.
    let a = geometry::area(w, h);
    println!("area = {a}, 3cm = {}mm", units::cm_to_mm(w));
}
