namespace collections_lru_core;
import std;

inline fn find_key(keys: const i64[16]&, n: i64, key: i64) -> i64 {
    let lim = if n < 0 { 0 } else if n > 16 { 16 } else { n };
    for i in 0..lim {
        if keys[i] == key { return i; }
    }
    return -1;
}

inline fn find_oldest_idx(stamps: const i64[16]&, n: i64) -> i64 {
    let lim = if n < 1 { 1 } else if n > 16 { 16 } else { n };
    var best: i64 = 0;
    var best_st = stamps[0];
    for i in 1..lim {
        let s = stamps[i];
        if s < best_st { best_st = s; best = i; }
    }
    return best;
}
