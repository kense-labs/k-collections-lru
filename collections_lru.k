namespace collections_lru;
import std;
import .internal.collections_lru_core;

struct LruEntry {
    key: i64 = 0,
    val: i64 = 0,
}

struct LruCache {
    cap:    i64     = 8,
    count:  i64     = 0,
    clock:  i64     = 0,
    keys:   i64[16] = [0; 16],
    vals:   i64[16] = [0; 16],
    stamps: i64[16] = [0; 16],
}

inline fn lru_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid cache capacity or missing key"; }
    return "cache empty";
}

inline fn evict_oldest(c: LruCache&, evicted: LruEntry&) -> i64 {
    evicted = LruEntry { .. };
    if c.count == 0 { return 2; }
    let idx = collections_lru_core::find_oldest_idx(c.stamps, c.count) & 15;
    evicted = LruEntry { key: c.keys[idx], val: c.vals[idx] };
    let last = (c.count - 1) & 15;
    c.keys[idx] = c.keys[last];
    c.vals[idx] = c.vals[last];
    c.stamps[idx] = c.stamps[last];
    c.count -= 1;
    return 0;
}

inline fn put_item(c: LruCache&, key: i64, val: i64) -> i64 {
    if c.cap < 1 || c.cap > 16 { return 1; }
    c.clock += 1;
    let pos = collections_lru_core::find_key(c.keys, c.count, key);
    if pos >= 0 {
        let p = pos & 15;
        c.vals[p] = val;
        c.stamps[p] = c.clock;
        return 0;
    }
    if c.count >= c.cap {
        var dummy = LruEntry { .. };
        let _ = evict_oldest(c, dummy);
    }
    let dst = c.count & 15;
    c.keys[dst] = key;
    c.vals[dst] = val;
    c.stamps[dst] = c.clock;
    c.count += 1;
    return 0;
}

inline fn get_item(c: LruCache&, key: i64, out_val: i64&) -> i64 {
    out_val = 0;
    let pos = collections_lru_core::find_key(c.keys, c.count, key);
    if pos < 0 { return 1; }
    let p = pos & 15;
    c.clock += 1;
    c.stamps[p] = c.clock;
    out_val = c.vals[p];
    return 0;
}

inline fn peek_item(c: LruCache&, key: i64, out_val: i64&) -> i64 {
    out_val = 0;
    let pos = collections_lru_core::find_key(c.keys, c.count, key);
    if pos < 0 { return 1; }
    out_val = c.vals[pos & 15];
    return 0;
}

inline fn contains_key(c: LruCache&, key: i64) -> bool {
    return collections_lru_core::find_key(c.keys, c.count, key) >= 0;
}

inline fn remove_item(c: LruCache&, key: i64) -> i64 {
    let pos = collections_lru_core::find_key(c.keys, c.count, key);
    if pos < 0 { return 1; }
    let idx = pos & 15;
    let last = (c.count - 1) & 15;
    c.keys[idx] = c.keys[last];
    c.vals[idx] = c.vals[last];
    c.stamps[idx] = c.stamps[last];
    c.count -= 1;
    return 0;
}

inline fn clear(c: LruCache&) {
    c.count = 0;
    c.clock = 0;
}

inline fn len(c: LruCache&) -> i64 {
    return c.count;
}

inline fn is_empty(c: LruCache&) -> bool {
    return c.count == 0;
}
