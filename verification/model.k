import std;
import source_sourcemap from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let gc: i64[3] = [2, 5, 9];
    let ol: i64[3] = [1, 2, 3];
    let oc: i64[3] = [0, 10, 20];
    var idx: i64 = 0;
    for col in -1..15 {
        let exp = col >= 2;
        let bi = if col >= 9 { 2 } else if col >= 5 { 1 } else if col >= 2 { 0 } else { -1 };
        let r = source_sourcemap::map_position(gc[..], ol[..], oc[..], col);
        let post = if exp {
            r.rc == 0 && r.orig_line == ol[bi] && r.orig_col == oc[bi] + (col - gc[bi])
        } else {
            r.rc > 0
        };
        law(idx, exp, r.ok, post);
        idx += 1;
    }
}
