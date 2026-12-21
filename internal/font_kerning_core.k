namespace font_kerning_core;

inline fn scale_kern(em_units: i64, ppem: i64) -> i64 {
    return (em_units * ppem) / 1000;
}
