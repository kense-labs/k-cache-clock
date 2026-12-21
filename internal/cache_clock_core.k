namespace cache_clock_core;

import std;

inline fn wrap_hand(pos: i64, cap: i64) -> i64 {
    return pos % cap;
}
