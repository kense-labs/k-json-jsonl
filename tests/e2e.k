import std;
import json_jsonl from "..";

fn main() {
    let text = "{}\r\nbad\n[null]"; var c = json_jsonl::Cursor { .. }; var out: u8[>..] = [];
    assert(json_jsonl::next_record(c, text, 10, out) && !json_jsonl::next_record(c, text, 10, out) && c.line == 2);
    assert(json_jsonl::skip_line(c, text) && json_jsonl::next_record(c, text, 10, out) && out[..] == "{}[null]");
    assert(!json_jsonl::next_record(c, text, 10, out) && c.line == 4);
    print("E2E OK");
}
