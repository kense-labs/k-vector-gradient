namespace vector_gradient_core;

import std;

inline fn fold_t(t: i64, spread: i64) -> i64 {
    if spread == 0 {
        if t < 0 { return 0; }
        if t > 1000 { return 1000; }
        return t;
    }
    var m = t % 1000;
    if m < 0 { m += 1000; }
    if spread == 2 {
        return m;
    }
    var q = t / 1000;
    if t < 0 && (t % 1000) != 0 { q -= 1; }
    if (abs(q) % 2) == 1 {
        return 1000 - m;
    }
    return m;
}
