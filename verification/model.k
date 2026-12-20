import std;
import vector_gradient from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ts: i64[3] = [-250, 500, 1250];
    for sp in 0..4 {
        for ti in 0..3 {
            for c_ok in 0..2 {
                let c1: i64 = if c_ok == 1 { 200 } else { 300 };
                var g = vector_gradient::GradientSpec { c0: 0, c1: c1, t_milli: ts[ti], spread: sp };
                let res = vector_gradient::sample_color(g);
                let exp = (c_ok == 1) && (sp <= 2);
                let post = if exp {
                    res.rc == 0 && res.folded_t >= 0 && res.folded_t <= 1000 && res.color >= 0 && res.color <= 200
                } else {
                    res.rc > 0 && res.color == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
