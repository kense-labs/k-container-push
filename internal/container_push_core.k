namespace container_push_core;

import std;

inline fn is_present(mask: i64, idx: i64) -> bool {
    return ((mask >> idx) & 1) != 0;
}

inline fn has_colon(s: const u8[:]) -> bool {
    for i in 0..s.len {
        if s[i] == 58 { return true; }
    }
    return false;
}
