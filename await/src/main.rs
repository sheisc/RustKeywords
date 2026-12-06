// `.await` (only inside async code) polls a future; if it is Pending, the enclosing future
// saves its live locals into its state machine and returns Poll::Pending itself. When polled
// again it resumes right after that `.await`.
use std::future::Future;
use std::pin::{Pin, pin};
use std::task::{Context, Poll, Waker};

// A future that is Pending once, then Ready(v): forces a real suspension point.
struct YieldOnce(bool, u32);
impl Future for YieldOnce {
    type Output = u32;
    fn poll(mut self: Pin<&mut Self>, _: &mut Context) -> Poll<u32> {
        if self.0 { return Poll::Ready(self.1) }
        self.0 = true;
        Poll::Pending
    }
}

// no_mangle names the constructor `@add_two`; the state machine's poll function is the
// compiler-generated `main::add_two::{closure#0}` (mangled `_RNCNv..4main7add_two0..`).
#[unsafe(no_mangle)]
#[inline(never)]
async fn add_two(a: u32, b: u32) -> u32 {
    let x = YieldOnce(false, a).await; // suspension point 1
    let y = YieldOnce(false, b).await; // suspension point 2 (`x` is saved across it)
    x + y
}

fn main() {
    let mut fut = pin!(add_two(std::hint::black_box(2), std::hint::black_box(3)));
    let mut cx = Context::from_waker(Waker::noop());
    let mut polls = 1;
    let v = loop { // minimal block_on that counts polls
        if let Poll::Ready(v) = fut.as_mut().poll(&mut cx) { break v }
        polls += 1;
    };
    println!("{v} after {polls} polls");
}
