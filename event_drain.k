namespace event_drain;

import std;
import .internal.event_drain_core;

struct DrainState {
    draining:      bool = false,
    pending:       i64  = 0,
    drained_total: i64  = 0,
}

struct DrainReport {
    ok:        bool = false,
    rc:        i64  = 0,
    drained:   i64  = 0,
    remaining: i64  = 0,
}

inline fn drain_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid drain step budget"; }
    return "drain deadline reached with pending events remaining";
}

inline fn drain_until(d: DrainState&, max_steps: i64) -> DrainReport {
    if !event_drain_core::steps_ok(max_steps) || d.pending < 0 {
        return DrainReport { ok: false, rc: 1, drained: 0, remaining: d.pending };
    }
    d.draining = true;
    if d.pending <= max_steps {
        let done = d.pending;
        d.drained_total += done;
        d.pending = 0;
        return DrainReport { ok: true, rc: 0, drained: done, remaining: 0 };
    }
    d.drained_total += max_steps;
    d.pending -= max_steps;
    return DrainReport { ok: false, rc: 2, drained: max_steps, remaining: d.pending };
}
