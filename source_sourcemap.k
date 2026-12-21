namespace source_sourcemap;

import std;
import .internal.source_sourcemap_core;

struct OrigPos {
    ok:        bool = false,
    rc:        i64  = 0,
    orig_line: i64  = 0,
    orig_col:  i64  = 0,
}

inline fn sourcemap_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_or_unsorted_segments"; }
    if rc == 2 { return "position_before_first_segment"; }
    return "unknown_error";
}

inline fn map_position(gen_cols: const i64[:], orig_lines: const i64[:], orig_cols: const i64[:], target_col: i64) -> OrigPos {
    if gen_cols.len == 0 || gen_cols.len != orig_lines.len || gen_cols.len != orig_cols.len || target_col < 0 || !source_sourcemap_core::is_sorted(gen_cols) {
        return OrigPos { ok: false, rc: 1, .. };
    }
    var best: i64 = -1;
    for i in 0..gen_cols.len {
        if gen_cols[i] <= target_col {
            best = i;
        }
    }
    if best < 0 {
        return OrigPos { ok: false, rc: 2, .. };
    }
    return OrigPos {
        ok:        true,
        rc:        0,
        orig_line: orig_lines[best],
        orig_col:  orig_cols[best] + (target_col - gen_cols[best]),
    };
}
