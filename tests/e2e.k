import std;
import font_kerning from "..";

fn main() {
    let r = font_kerning::pair_offset(65, 86, 50);
    assert(r.ok && r.em_delta == -80 && r.px_delta == -4);

    let bad = font_kerning::pair_offset(65, 86, 0);
    assert(!bad.ok && bad.rc == 1);
    assert(font_kerning::kerning_diagnostic(bad.rc) == "invalid_glyph_or_ppem");

    let none = font_kerning::pair_offset(65, 66, 50);
    assert(none.ok && none.em_delta == 0 && none.px_delta == 0);
    assert(font_kerning::kerning_diagnostic(0) == "ok");
    assert(font_kerning::kerning_diagnostic(1) == "invalid_glyph_or_ppem");
    assert(font_kerning::kerning_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
