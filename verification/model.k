import std;
import math;
import stats_hypothesis from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for n in 1..4 {
        for spread in 0..2 {
            for mu_i in 0..2 {
                var xs: f64[>..] = [];
                for i in 0..n { xs.push(if spread == 0 { 5.0 } else { (i * 2) * 1.0 }); }
                let mu0 = if mu_i == 0 { (n - 1) * 1.0 } else { 100.0 };
                let res = stats_hypothesis::test_statistic(xs[..], mu0, 2.0);
                let exp = n >= 2 && spread == 1;
                let post = if exp {
                    res.rc == 0 && res.df == n - 1 && (mu_i == 0 && abs(res.t_stat) < 1.0e-12 && !res.reject_null || mu_i == 1 && res.reject_null)
                } else {
                    res.rc > 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
