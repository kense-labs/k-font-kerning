import std;
import font_kerning from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for p_i in 0..4 {
        for pp_i in 0..3 {
            for r_i in 0..2 {
                let l = if p_i == 0 { 0 } else if p_i == 1 { 65 } else if p_i == 2 { 84 } else { 87 };
                let r_g = if r_i == 0 { 66 } else if p_i == 1 { 86 } else if p_i == 2 { 111 } else { 97 };
                let pp = if pp_i == 0 { 0 } else if pp_i == 1 { 25 } else { 50 };
                let exp = l > 0 && r_g > 0 && pp > 0;
                let res = font_kerning::pair_offset(l, r_g, pp);
                let eem = if l == 65 && r_g == 86 { -80 } else if l == 84 && r_g == 111 { -60 } else if l == 87 && r_g == 97 { -40 } else { 0 };
                let post = if exp {
                    res.rc == 0 && res.em_delta == eem && res.px_delta == (eem * pp) / 1000
                } else {
                    res.rc == 1 && res.em_delta == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
