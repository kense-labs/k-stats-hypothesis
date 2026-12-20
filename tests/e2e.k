import std;
import math;
import stats_hypothesis from "..";

fn main() {
    let xs = [9.0, 10.0, 11.0, 10.0];
    let r0 = stats_hypothesis::test_statistic(xs[..], 10.0, 2.0);
    assert(r0.ok && r0.df == 3 && abs(r0.t_stat) < 1.0e-12 && !r0.reject_null);
    let r1 = stats_hypothesis::test_statistic(xs[..], 0.0, 2.0);
    assert(r1.ok && r1.reject_null && r1.t_stat > 20.0);

    let flat = [4.0, 4.0, 4.0];
    let bad = stats_hypothesis::test_statistic(flat[..], 4.0, 2.0);
    assert(!bad.ok && bad.rc == 2);
    assert(stats_hypothesis::hypothesis_diagnostic(bad.rc) == "zero sample variance");

    let s1 = [1.0];
    let b1 = stats_hypothesis::test_statistic(s1[..], 0.0, 2.0);
    assert(!b1.ok && b1.rc == 1);
    assert(stats_hypothesis::hypothesis_diagnostic(0) == "ok");
    assert(stats_hypothesis::hypothesis_diagnostic(1) == "need at least 2 observations and positive critical value");
    print("E2E OK");
}
