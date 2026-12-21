namespace visual_treemap;

import std;
import .internal.visual_treemap_core;

struct SplitPair {
    ok:           bool = false,
    rc:           i64  = 0,
    vertical_cut: bool = false,
    a_w:          i64  = 0,
    a_h:          i64  = 0,
    b_w:          i64  = 0,
    b_h:          i64  = 0,
}

inline fn treemap_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_treemap_rect_or_weights"; }
    return "unknown_error";
}

inline fn split_rects(w: i64, h: i64, wa: i64, wb: i64) -> SplitPair {
    if w <= 0 || h <= 0 || wa <= 0 || wb <= 0 {
        return SplitPair { ok: false, rc: 1, .. };
    }
    let wsum = wa + wb;
    if w >= h {
        let aw = visual_treemap_core::split_len(w, wa, wsum);
        return SplitPair { ok: true, rc: 0, vertical_cut: true, a_w: aw, a_h: h, b_w: w - aw, b_h: h };
    }
    let ah = visual_treemap_core::split_len(h, wa, wsum);
    return SplitPair { ok: true, rc: 0, vertical_cut: false, a_w: w, a_h: ah, b_w: w, b_h: h - ah };
}
