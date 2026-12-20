import std;
import source_sourcemap from "..";

fn main() {
    let gc: i64[3] = [2, 6, 12];
    let ol: i64[3] = [1, 2, 5];
    let oc: i64[3] = [0, 4, 0];
    let r = source_sourcemap::map_position(gc[..], ol[..], oc[..], 8);
    assert(r.ok && r.orig_line == 2 && r.orig_col == 6);

    let bef = source_sourcemap::map_position(gc[..], ol[..], oc[..], 1);
    assert(!bef.ok && bef.rc == 2);
    assert(source_sourcemap::sourcemap_diagnostic(bef.rc) == "position_before_first_segment");
    print("E2E OK");
}
