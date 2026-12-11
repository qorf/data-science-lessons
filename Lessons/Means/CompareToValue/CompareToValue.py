# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CompareToValue.py
#
# Quorum's sequence for this design: a Shapiro-Wilk test of the output, then
# a one-sample t-test against the comparison value 8, with the mean
# difference's 95% confidence interval and Cohen's d (difference / SD) with
# its 95% interval from the noncentral t distribution (Cumming and Finch,
# 2001). Quorum reports t, the difference and d as absolute values and gives
# the direction in words ("lower than 8.00").
# Each number is printed rounded, as in Quorum's summary, and in full.
import csv
import numpy as np
from scipy import optimize, stats

with open("SleepHours.csv", newline="") as f:
    rows = list(csv.DictReader(f))
x = np.array([float(r["hours"]) for r in rows])
value = 8
full = lambda v: repr(float(v))

print("Data: N =", len(rows))
print(f"  hours: M = {x.mean():.2f}, SD = {x.std(ddof=1):.2f}, n = {len(x)}")

print("\nShapiro-Wilk test of normality")
w, p = stats.shapiro(x)
print(f"  W = {w:.2f}, p = {p:.3f}   (W = {full(w)}, p = {full(p)})")


def d_interval(t, df, scale):
    """The noncentralities at which the observed |t| sits at the 97.5% and
    2.5% points of the noncentral t, each times d / t."""
    at = lambda target: optimize.brentq(lambda delta: stats.nct.cdf(t, df, delta) - target, t - 10, t + 10, xtol=1e-14)
    return at(0.975) * scale, at(0.025) * scale


print(f"\nOne-sample t-test against {value}")
result = stats.ttest_1samp(x, value)
df = len(x) - 1
t = abs(result.statistic)
difference = abs(x.mean() - value)
margin = stats.t.ppf(0.975, df) * difference / t
d = difference / x.std(ddof=1)
low, high = d_interval(t, df, 1 / np.sqrt(len(x)))
print(f"  M = {x.mean():.2f}, {'lower' if x.mean() < value else 'higher'} than {value:.2f}")
print(f"  t({df}) = {t:.2f}, p = {result.pvalue:.3g}, mean difference = {difference:.2f}, "
      f"95% CI [{difference - margin:.2f}, {difference + margin:.2f}], d = {d:.2f}, 95% CI [{low:.2f}, {high:.2f}]")
print("  t =", full(t))
print("  df =", full(df))
print("  p =", full(result.pvalue))
print("  mean difference =", full(difference))
print("  95% CI =", full(difference - margin), "to", full(difference + margin))
print("  d =", full(d))
print("  d 95% CI =", full(low), "to", full(high))
