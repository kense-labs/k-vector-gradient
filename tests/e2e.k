import std;
import vector_gradient from "..";

fn main() {
    var g = vector_gradient::GradientSpec { c0: 0, c1: 200, t_milli: 1250, spread: 1 };
    let r = vector_gradient::sample_color(g);
    assert(r.ok && r.folded_t == 750 && r.color == 150);

    var bad = vector_gradient::GradientSpec { c0: 0, c1: 200, t_milli: 500, spread: 3 };
    let e = vector_gradient::sample_color(bad);
    assert(!e.ok && e.rc == 2);
    assert(vector_gradient::gradient_diagnostic(e.rc) == "invalid_spread_mode");

    var rep = vector_gradient::GradientSpec { c0: 0, c1: 200, t_milli: 1250, spread: 2 };
    let r2 = vector_gradient::sample_color(rep);
    assert(r2.ok && r2.folded_t == 250 && r2.color == 50);
    print("E2E OK");
}
