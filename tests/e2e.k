import std;
import visual_treemap from "..";

fn main() {
    let r = visual_treemap::split_rects(100, 40, 1, 3);
    assert(r.ok && r.vertical_cut && r.a_w == 25 && r.b_w == 75 && r.a_h == 40);

    let bad = visual_treemap::split_rects(100, 40, 0, 3);
    assert(!bad.ok && bad.rc == 1);
    assert(visual_treemap::treemap_diagnostic(bad.rc) == "invalid_treemap_rect_or_weights");

    let tall = visual_treemap::split_rects(40, 100, 1, 1);
    assert(tall.ok && !tall.vertical_cut && tall.a_h == 50 && tall.b_h == 50);
    assert(visual_treemap::treemap_diagnostic(0) == "ok");
    assert(visual_treemap::treemap_diagnostic(1) == "invalid_treemap_rect_or_weights");
    assert(visual_treemap::treemap_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
