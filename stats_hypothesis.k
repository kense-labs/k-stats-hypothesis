namespace stats_hypothesis;

import std;
import math;
import .internal.stats_hypothesis_core;

struct TTestResult {
    ok:          bool = false,
    rc:          i64  = 0,
    df:          i64  = 0,
    t_stat:      f64  = 0.0,
    reject_null: bool = false,
}

inline fn hypothesis_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "need at least 2 observations and positive critical value"; }
    return "zero sample variance";
}

inline fn test_statistic(xs: const f64[:], mu0: f64, crit: f64) -> TTestResult {
    let n = xs.len;
    if n < 2 || crit <= 0.0 {
        return TTestResult { ok: false, rc: 1, .. };
    }
    var mean = 0.0;
    var s2 = 0.0;
    stats_hypothesis_core::sample_stats(xs, n, mean, s2);
    if s2 <= 1.0e-14 {
        return TTestResult { ok: false, rc: 2, df: n - 1, .. };
    }
    let se = sqrt(s2 / (n * 1.0));
    let t = (mean - mu0) / se;
    return TTestResult { ok: true, rc: 0, df: n - 1, t_stat: t, reject_null: abs(t) > crit };
}
