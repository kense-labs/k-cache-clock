namespace cache_clock;

import std;
import .internal.cache_clock_core;

struct ClockRing {
    cap:     i64      = 4,
    hand:    i64      = 0,
    keys:    i64[16]  = [0; 16],
    ref_bit: bool[16] = [false; 16],
}

struct VictimSlot {
    ok:        bool = false,
    rc:        i64  = 0,
    slot:      i64  = -1,
    next_hand: i64  = 0,
    cleared:   i64  = 0,
}

fn clock_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid clock ring capacity or hand position";
}

fn next_victim(clk: ClockRing&) -> VictimSlot {
    if clk.cap <= 0 || clk.cap > 16 || clk.hand < 0 || clk.hand >= clk.cap {
        return VictimSlot { ok: false, rc: 1, slot: -1, next_hand: clk.hand, cleared: 0 };
    }
    var pos = clk.hand;
    var cleared: i64 = 0;
    for step in 0..(clk.cap * 2) {
        if !clk.ref_bit[pos] {
            let nxt = cache_clock_core::wrap_hand(pos + 1, clk.cap);
            clk.hand = nxt;
            return VictimSlot { ok: true, rc: 0, slot: pos, next_hand: nxt, cleared: cleared };
        }
        clk.ref_bit[pos] = false;
        cleared += 1;
        pos = cache_clock_core::wrap_hand(pos + 1, clk.cap);
    }
    return VictimSlot { ok: false, rc: 1, slot: -1, next_hand: clk.hand, cleared: cleared };
}
