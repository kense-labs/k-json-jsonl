import std;
import json_jsonl from "..";

fn main() {
    let text = "{}\r\nbad\n[null]";
    var c = json_jsonl::Cursor { .. };
    var out: u8[>..] = [];
    assert(json_jsonl::has_more(c, text));
    assert(json_jsonl::next_record(c, text, 10, out) && !json_jsonl::next_record(c, text, 10, out) && c.line == 2);
    assert(json_jsonl::skip_line(c, text) && json_jsonl::next_record(c, text, 10, out) && out[..] == "{}[null]");
    assert(!json_jsonl::next_record(c, text, 10, out) && c.line == 4);

    json_jsonl::reset(c);
    let lo, hi, ok = json_jsonl::next_record_span(c, text, 10);
    assert(ok && text[lo..hi] == "{}");

    var w: u8[>..] = [];
    assert(json_jsonl::write_record("{\"a\":1}", w));
    assert(json_jsonl::write_record("[2,3]", w));
    assert(!json_jsonl::write_record("{\"a\":1}\n", w));
    assert(!json_jsonl::write_record("[", w));
    assert(w[..] == "{\"a\":1}\n[2,3]\n");

    let n, all_ok = json_jsonl::count_records(w, 64);
    assert(all_ok && n == 2);

    print("E2E OK");
}
