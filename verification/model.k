import std;
import cache_clock from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for cap in 0..4 {
        for mask in 0..8 {
            if cap == 0 && mask > 1 { continue; }
            var clk = cache_clock::ClockRing { cap: cap, hand: 0, .. };
            for i in 0..cap { clk.ref_bit[i] = (mask & (1 << i)) != 0; }
            let exp = cap > 0;
            var wslot: i64 = -1;
            var wclr:  i64 = 0;
            if exp {
                for i in 0..cap {
                    if (mask & (1 << i)) == 0 { wslot = i; break; }
                    wclr += 1;
                }
                if wslot == -1 { wslot = 0; }
            }
            let r = cache_clock::next_victim(clk);
            let post = if exp {
                r.rc == 0 && r.slot == wslot && r.cleared == wclr && r.next_hand == ((wslot + 1) % cap)
            } else {
                r.rc > 0 && r.slot == -1
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
