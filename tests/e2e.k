import std;
import collections_lru from "..";

fn main() {
    var c = collections_lru::LruCache { cap: 2, .. };
    // 01: insert 1, 2; touch 1 so 2 becomes oldest; evict removes 2
    assert(collections_lru::put_item(c, 1, 10) == 0);
    assert(collections_lru::put_item(c, 2, 20) == 0);
    var v: i64 = 0;
    assert(collections_lru::get_item(c, 1, v) == 0 && v == 10);
    var ev = collections_lru::LruEntry { .. };
    assert(collections_lru::evict_oldest(c, ev) == 0 && ev.key == 2 && ev.val == 20 && c.count == 1);

    // 02: evict remaining then empty diagnostic
    assert(collections_lru::evict_oldest(c, ev) == 0 && ev.key == 1 && c.count == 0);
    let rc_empty = collections_lru::evict_oldest(c, ev);
    assert(rc_empty == 2 && collections_lru::lru_diagnostic(rc_empty) == "cache empty");

    // 03: auto-evict on capacity overflow
    assert(collections_lru::put_item(c, 5, 50) == 0 && collections_lru::put_item(c, 6, 60) == 0 && collections_lru::put_item(c, 7, 70) == 0);
    assert(collections_lru::get_item(c, 5, v) == 1 && collections_lru::get_item(c, 7, v) == 0 && v == 70);

    // 04: in-place update of existing key refreshes value & timestamp
    assert(collections_lru::put_item(c, 7, 77) == 0 && c.count == 2);
    assert(collections_lru::get_item(c, 7, v) == 0 && v == 77);
    assert(collections_lru::lru_diagnostic(0) == "ok");
    assert(collections_lru::lru_diagnostic(1) == "invalid cache capacity or missing key");
    // 05: peek_item, contains_key, remove_item, len, is_empty, clear
    assert(collections_lru::contains_key(c, 6) && !collections_lru::contains_key(c, 999));
    assert(collections_lru::peek_item(c, 6, v) == 0 && v == 60 && collections_lru::len(c) == 2 && !collections_lru::is_empty(c));
    assert(collections_lru::remove_item(c, 6) == 0 && !collections_lru::contains_key(c, 6) && collections_lru::remove_item(c, 6) == 1);
    collections_lru::clear(c);
    assert(collections_lru::is_empty(c) && collections_lru::len(c) == 0);
    print("E2E OK");
}
