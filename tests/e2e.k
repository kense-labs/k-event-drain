import std;
import event_drain from "..";

fn main() {
    var d = event_drain::DrainState { pending: 3, .. };
    let r = event_drain::drain_until(d, 3);
    assert(r.ok && r.drained == 3 && r.remaining == 0 && d.draining);

    var d2 = event_drain::DrainState { pending: 5, .. };
    let part = event_drain::drain_until(d2, 2);
    assert(!part.ok && part.rc == 2 && part.drained == 2 && part.remaining == 3);
    assert(event_drain::drain_diagnostic(part.rc) == "drain deadline reached with pending events remaining");
    let e1 = event_drain::drain_until(d, 0);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
