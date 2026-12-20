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
    assert(vector_gradient::gradient_diagnostic(0) == "ok");
    assert(vector_gradient::gradient_diagnostic(1) == "invalid_stop_color");
    assert(vector_gradient::gradient_diagnostic(2) == "invalid_spread_mode");
    assert(vector_gradient::gradient_diagnostic(99) == "unknown_error");
    var cov_s_1 = vector_gradient::GradientSpec { c0: -1, c1: 200, t_milli: 1250, spread: 1 };
    let cov_r_1 = vector_gradient::sample_color(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_p0 = vector_gradient::GradientSpec { c0: 0, c1: 200, t_milli: -100, spread: 0 };
    assert(vector_gradient::sample_color(cov_p0).folded_t == 0);
    var cov_p1 = vector_gradient::GradientSpec { c0: 0, c1: 200, t_milli: 1500, spread: 0 };
    assert(vector_gradient::sample_color(cov_p1).folded_t == 1000);
    var cov_pm = vector_gradient::GradientSpec { c0: 0, c1: 200, t_milli: 500, spread: 0 };
    assert(vector_gradient::sample_color(cov_pm).folded_t == 500);
    var cov_re = vector_gradient::GradientSpec { c0: 0, c1: 200, t_milli: 250, spread: 1 };
    assert(vector_gradient::sample_color(cov_re).folded_t == 250);
    print("E2E OK");
}
