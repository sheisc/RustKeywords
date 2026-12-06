// `async fn` / `async {}` do NOT run code when called: they return an anonymous type that
// implements Future. The compiler turns the body into a state machine (an enum holding the
// arguments + locals live across .await); it only runs when someone polls it.
use std::future::Future;
use std::pin::pin;
use std::task::{Context, Poll, Waker};

// Calling this just packs `x` into the future's initial state. Returns `impl Future<Output=u64>`.
#[unsafe(no_mangle)]
#[inline(never)]
pub async fn double(x: u64) -> u64 {
    x * 2
}

// Minimal executor: poll until Ready (fine for futures that never truly wait).
fn block_on<F: Future>(fut: F) -> F::Output {
    let mut fut = pin!(fut);
    let mut cx = Context::from_waker(Waker::noop());
    loop {
        if let Poll::Ready(v) = fut.as_mut().poll(&mut cx) {
            return v;
        }
    }
}

fn main() {
    let fut = double(std::hint::black_box(21)); // nothing computed yet
    println!("future is {} bytes", size_of_val(&fut));
    println!("{}", block_on(fut)); // polling runs the body
}
