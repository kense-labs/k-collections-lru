namespace collections_lru_core;
import std;

fn find_key(keys: i64[16], n: i64, key: i64) -> i64 {
    for i in n {
        if keys[i] == key { return i; }
    }
    return -1;
}

fn find_oldest_idx(stamps: i64[16], n: i64) -> i64 {
    var best: i64 = 0;
    for i in 1..n {
        if stamps[i] < stamps[best] { best = i; }
    }
    return best;
}
