namespace json_jsonl;

import std;
import json;

struct Cursor { offset: i64 = 0, line: i64 = 1 }

inline fn jsonl_diagnostic(c: Cursor&) -> u8[>..] { return str("line ", c.line, " byte ", c.offset); }

inline fn reset(c: Cursor&) {
    c.offset = 0;
    c.line = 1;
}

inline fn has_more(c: Cursor&, s: const u8[:]) -> bool {
    return c.offset >= 0 && c.offset < s.len;
}

inline fn skip_line(c: Cursor&, s: const u8[:]) -> bool {
    if c.offset < 0 || c.offset >= s.len { return false; }
    var i = c.offset;
    while i < s.len {
        let b = s[i];
        i += 1;
        if b == '\n' { break; }
    }
    c.offset = i;
    c.line += 1;
    return true;
}

inline fn next_record_span(c: Cursor&, s: const u8[:], limit: i64) -> i64, i64, bool {
    if c.offset < 0 || c.offset >= s.len { return -1, -1, false; }
    let start = c.offset;
    var i = start;
    var end = s.len;
    var next_off = s.len;
    while i < s.len {
        if s[i] == '\n' {
            end = i;
            next_off = i + 1;
            break;
        }
        i += 1;
    }
    if end > start && s[end - 1] == '\r' { end -= 1; }
    if end - start > limit { return -1, -1, false; }
    var r = json::reader(s[start..end]);
    json::skip(r);
    if !json::finish(r) { return -1, -1, false; }
    c.offset = next_off;
    c.line += 1;
    return start, end, true;
}

fn next_record(c: Cursor&, s: const u8[:], limit: i64, out: u8[>..]&) -> bool {
    let start, end, ok = next_record_span(c, s, limit);
    if !ok { return false; }
    out.append(s[start..end]);
    return true;
}

inline fn write_record(value: const u8[:], out: u8[>..]&) -> bool {
    for b in value {
        if b == '\n' || b == '\r' { return false; }
    }
    var r = json::reader(value);
    json::skip(r);
    if !json::finish(r) { return false; }
    out.append(value);
    out.push('\n');
    return true;
}

inline fn count_records(s: const u8[:], limit: i64) -> i64, bool {
    var c = Cursor { .. };
    var n: i64 = 0;
    while has_more(c, s) {
        let _, _, ok = next_record_span(c, s, limit);
        if !ok { return n, false; }
        n += 1;
    }
    return n, true;
}
