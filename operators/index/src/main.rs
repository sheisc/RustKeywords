// `a[i]` is built in for arrays and slices (with a bounds check that panics),
// and means `*Index::index(&a, i)` (or `*IndexMut::index_mut`) for other types.
use std::hint::black_box;
use std::ops::Index;

// Built-in slice indexing: compare `i` with the length, panic if out of bounds.
#[unsafe(no_mangle)]
#[inline(never)]
pub fn get(s: &[i32], i: usize) -> i32 {
    s[i]
}

// A user type: `g[(r, c)]` calls `<Grid as Index<(usize, usize)>>::index`.
pub struct Grid {
    cells: [i32; 4], // 2x2, row-major
}

impl Index<(usize, usize)> for Grid {
    type Output = i32;
    fn index(&self, (r, c): (usize, usize)) -> &i32 {
        &self.cells[r * 2 + c]
    }
}

#[unsafe(no_mangle)]
#[inline(never)]
pub fn grid_get(g: &Grid, r: usize, c: usize) -> i32 {
    g[(r, c)]
}

fn main() {
    let v = [10, 20, 30];
    let a = get(black_box(&v), black_box(2));
    let g = Grid { cells: [1, 2, 3, 4] };
    let b = grid_get(black_box(&g), black_box(1), black_box(0));
    println!("get = {a}, grid_get = {b}");
    // get(&v, 3) would panic: "index out of bounds: the len is 3 but the index is 3"
}
