namespace font_kerning;

import std;
import .internal.font_kerning_core;

struct KernResult {
    ok:       bool = false,
    rc:       i64  = 0,
    em_delta: i64  = 0,
    px_delta: i64  = 0,
}

inline fn kerning_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_glyph_or_ppem"; }
    return "unknown_error";
}

inline fn lookup_em(left: i64, right: i64) -> i64 {
    if left == 65 && right == 86 { return -80; } // A-V
    if left == 84 && right == 111 { return -60; } // T-o
    if left == 87 && right == 97 { return -40; } // W-a
    return 0;
}

inline fn pair_offset(left: i64, right: i64, ppem: i64) -> KernResult {
    if left <= 0 || right <= 0 || ppem <= 0 {
        return KernResult { ok: false, rc: 1, .. };
    }
    let em = lookup_em(left, right);
    let px = font_kerning_core::scale_kern(em, ppem);
    return KernResult { ok: true, rc: 0, em_delta: em, px_delta: px };
}
