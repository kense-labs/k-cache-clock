import std;
import cache_clock from "..";

fn main() {
    var clk = cache_clock::ClockRing { cap: 3, hand: 0, .. };
    clk.ref_bit[0] = true;
    clk.ref_bit[1] = true;
    clk.ref_bit[2] = false;

    let r = cache_clock::next_victim(clk);
    assert(r.ok && r.slot == 2 && r.cleared == 2 && r.next_hand == 0 && !clk.ref_bit[0] && !clk.ref_bit[1]);

    var bad_clk = cache_clock::ClockRing { cap: 0, hand: 0, .. };
    let bad = cache_clock::next_victim(bad_clk);
    assert(!bad.ok && bad.rc == 1);
    assert(cache_clock::clock_diagnostic(bad.rc) == "invalid clock ring capacity or hand position");
    // edge coverage
    var clk2 = cache_clock::ClockRing { cap: 2, hand: 0, .. };
    clk2.ref_bit[0] = true; clk2.ref_bit[1] = true;
    let r2 = cache_clock::next_victim(clk2);
    assert(r2.ok && r2.slot == 0 && r2.cleared == 2 && r2.next_hand == 1);
    print("E2E OK");
}
