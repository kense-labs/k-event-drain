import std;
import event_drain from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for pend in 0..5 {
        for ms in 0..5 {
            var d = event_drain::DrainState { pending: pend, .. };
            let exp = ms > 0 && pend <= ms;
            let r = event_drain::drain_until(d, ms);
            let post = if exp {
                r.rc == 0 && r.drained == pend && r.remaining == 0 && d.pending == 0 && d.draining
            } else {
                r.rc > 0 && d.pending == (if ms > 0 { pend - ms } else { pend })
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
