# `json_jsonl` API

Namespace: `json_jsonl`

## Types

- `struct Cursor { offset: i64 = 0, line: i64 = 1 }`

## Public Functions

- `jsonl_diagnostic(c: Cursor&) -> u8[>..]` — Formats `"line <line> byte <offset>"` for error reporting.
- `reset(c: Cursor&)` — Resets cursor `offset = 0`, `line = 1`.
- `has_more(c: Cursor&, s: const u8[:]) -> bool` — Returns `true` if `c.offset` is within `s`.
- `skip_line(c: Cursor&, s: const u8[:]) -> bool` — Advances `c` past the next newline (or to end of input).
- `next_record_span(c: Cursor&, s: const u8[:], limit: i64) -> i64, i64, bool` — Validates the next line (up to `limit` bytes, stripping trailing `\r`) as JSON and returns its `(start, end, ok)` span without copying.
- `next_record(c: Cursor&, s: const u8[:], limit: i64, out: u8[>..]&) -> bool` — Reads and validates the next JSONL record and appends it to `out`.
- `write_record(value: const u8[:], out: u8[>..]&) -> bool` — Validates `value` as single-line JSON and appends `value` followed by `'\n'` to `out`.
- `count_records(s: const u8[:], limit: i64) -> i64, bool` — Counts valid JSONL records in `s`, returning `(count, all_valid)`.
