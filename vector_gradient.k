namespace vector_gradient;

import std;
import .internal.vector_gradient_core;

struct GradientSpec {
    c0:      i64 = 0,
    c1:      i64 = 200,
    t_milli: i64 = 500,
    spread:  i64 = 0,
}

struct GradientSample {
    ok:       bool = false,
    rc:       i64  = 0,
    folded_t: i64  = 0,
    color:    i64  = 0,
}

inline fn gradient_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_stop_color"; }
    if rc == 2 { return "invalid_spread_mode"; }
    return "unknown_error";
}

inline fn sample_color(req: GradientSpec&) -> GradientSample {
    if req.c0 < 0 || req.c0 > 255 || req.c1 < 0 || req.c1 > 255 {
        return GradientSample { ok: false, rc: 1, .. };
    }
    if req.spread < 0 || req.spread > 2 {
        return GradientSample { ok: false, rc: 2, .. };
    }
    let ft = vector_gradient_core::fold_t(req.t_milli, req.spread);
    let col = req.c0 + ((req.c1 - req.c0) * ft) / 1000;
    return GradientSample { ok: true, rc: 0, folded_t: ft, color: col };
}
