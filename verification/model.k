import std;
import visual_treemap from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for w_i in 0..3 {
        for h_i in 0..3 {
            for wa_i in 0..2 {
                for wb_i in 0..2 {
                    let w = if w_i == 0 { 0 } else if w_i == 1 { 40 } else { 100 };
                    let h = if h_i == 0 { 0 } else if h_i == 1 { 40 } else { 100 };
                    let wa = wa_i * 2;
                    let wb = wb_i * 3;
                    let exp = w > 0 && h > 0 && wa > 0 && wb > 0;
                    let r = visual_treemap::split_rects(w, h, wa, wb);
                    let post = if exp {
                        r.rc == 0 && r.vertical_cut == (w >= h) && (r.a_w * r.a_h + r.b_w * r.b_h) == w * h
                    } else {
                        r.rc == 1 && r.a_w == 0
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
