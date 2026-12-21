import std;
import collections_lru from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    for n in 0..5 {
        for touch_first in 0..2 {
            var c = collections_lru::LruCache { cap: 4, .. };
            for i in n {
                let _ = collections_lru::put_item(c, i + 10, (i + 10) * 10);
            }
            if touch_first == 1 && n >= 2 {
                var v: i64 = 0;
                let _ = collections_lru::get_item(c, 10, v);
            }
            let want = n > 0;
            let exp_key = if touch_first == 1 && n >= 2 { 11 } else { 10 };
            var ev = collections_lru::LruEntry { .. };
            let rc = collections_lru::evict_oldest(c, ev);
            var ok = true;
            if want {
                if rc != 0 || ev.key != exp_key || c.count != n - 1 { ok = false; }
            } else {
                if rc == 0 || c.count != 0 { ok = false; }
            }
            law(k, want, rc == 0, ok);
            k += 1;
        }
    }
    var c2 = collections_lru::LruCache { cap: 3, .. };
    let _ = collections_lru::put_item(c2, 1, 100);
    let _ = collections_lru::put_item(c2, 2, 200);
    var pv: i64 = 0;
    let prc = collections_lru::peek_item(c2, 1, pv);
    let rrc = collections_lru::remove_item(c2, 2);
    let ok2 = prc == 0 && pv == 100 && rrc == 0 && collections_lru::contains_key(c2, 1) && !collections_lru::contains_key(c2, 2) && collections_lru::len(c2) == 1;
    collections_lru::clear(c2);
    law(k, true, ok2, collections_lru::is_empty(c2));
}
