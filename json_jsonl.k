namespace json_jsonl;

import std;
import json;

struct Cursor { offset: i64 = 0, line: i64 = 1 }
inline fn jsonl_diagnostic(c: Cursor&) -> u8[>..] { return str("line ", c.line, " byte ", c.offset); }
inline fn skip_line(c: Cursor&, s: const u8[:]) -> bool {
    if c.offset < 0 || c.offset >= s.len { return false; }
    while c.offset < s.len { c.offset += 1; if s[c.offset - 1] == '\n' { break; } }
    c.line += 1; return true;
}
fn next_record(c: Cursor&, s: const u8[:], limit: i64, out: u8[>..]&) -> bool {
    if c.offset < 0 || c.offset >= s.len { return false; }
    let raw, tail, found = split_once(s[c.offset..], '\n');
    let line = if ends_with(raw, "\r") { raw[..raw.len - 1] } else { raw };
    if line.len > limit { return false; }
    var r = json::reader(line); json::skip(r); if !json::finish(r) { return false; }
    out.append(line); return skip_line(c, s);
}
