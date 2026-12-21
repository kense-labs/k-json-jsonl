import std;
import json_jsonl from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 128 {
        let n = i % 8 + 1;
        let line = "12345678"[..n];
        let text = str(line, "\n{}");
        var c = json_jsonl::Cursor { .. };
        var out: u8[>..] = [];
        let ok = json_jsonl::next_record(c, text, i / 8, out);
        law(i, n <= i / 8, ok, if ok { out[..] == line && c.offset == n + 1 && c.line == 2 } else { c.offset == 0 && c.line == 1 && out.len == 0 });
    }
    var w: u8[>..] = [];
    let ok1 = json_jsonl::write_record("{\"k\":1}", w) && json_jsonl::write_record("[2]", w);
    let cnt, ok2 = json_jsonl::count_records(w, 32);
    law(128, true, ok1 && ok2, cnt == 2);
}
