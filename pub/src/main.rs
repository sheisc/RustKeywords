// `pub` makes an item visible outside the module that defines it.
// Without `pub`, an item is private: usable only in its module (and its children).
mod bank {
    pub struct Account {
        pub owner: &'static str, // public field: readable/writable from outside
        cents: u64,              // private field: only code inside `bank` can touch it
    }

    impl Account {
        pub fn new(owner: &'static str) -> Self {
            Account { owner, cents: 0 }
        }
        pub fn balance(&self) -> u64 {
            self.cents
        }
    }

    // pub(crate): visible anywhere in this crate, but not to other crates.
    #[unsafe(no_mangle)]
    #[inline(never)]
    pub(crate) fn deposit(acc: &mut Account, cents: u64) {
        acc.cents += checked(cents);
    }

    // Private helper: `bank::checked` from main() would be a compile error (E0603).
    fn checked(c: u64) -> u64 {
        c.min(1_000_000)
    }
}

fn main() {
    let mut acc = bank::Account::new("ann");
    // acc.cents = 5;  // error[E0616]: field `cents` of struct `Account` is private
    bank::deposit(&mut acc, std::hint::black_box(250));
    println!("{} has {} cents", acc.owner, acc.balance());
}
