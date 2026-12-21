namespace stats_hypothesis_core;

import std;
import math;

inline fn sample_stats(xs: const f64[:], n: i64, out_mean: f64&, out_var: f64&) {
    var m = 0.0;
    for i in 0..n { m += xs[i]; }
    m /= (n * 1.0);
    var s2 = 0.0;
    for i in 0..n { let d = xs[i] - m; s2 += d * d; }
    out_mean = m;
    out_var = s2 / ((n - 1) * 1.0);
}
