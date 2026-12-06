// `self` (lowercase) is the receiver of a method: `&self` borrows,
// `&mut self` borrows mutably, `self` takes ownership. (In paths, `self`
// also means the current module, e.g. `use std::io::{self}`.)
use std::hint::black_box;

struct Account {
    balance: u64,
}

impl Account {
    // `&mut self` == `self: &mut Account`: the method gets a pointer.
    #[unsafe(no_mangle)]
    #[inline(never)]
    fn deposit(&mut self, amount: u64) {
        self.balance += amount;
    }

    // `self` by value: the method consumes the Account.
    #[unsafe(no_mangle)]
    #[inline(never)]
    fn close(self) -> u64 {
        self.balance
    }
}

fn main() {
    let mut a = Account { balance: black_box(10) };
    a.deposit(black_box(5));
    println!("closed with {}", a.close()); // `a` is moved; unusable afterwards
}
