namespace cache_clock_core;

import std;

fn wrap_hand(pos: i64, cap: i64) -> i64 {
    return pos % cap;
}
