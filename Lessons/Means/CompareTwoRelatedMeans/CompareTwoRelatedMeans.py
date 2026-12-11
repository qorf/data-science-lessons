# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CompareTwoRelatedMeans.py
#
# Quorum's sequence for this design: a Shapiro-Wilk test for each time
# (After, Before), then the paired t-test with the mean difference's 95%
# confidence interval and Cohen's d of the differences (mean difference / SD
# of the differences), with d's 95% interval from the noncentral t
# distribution (Cumming and Finch, 2001), scale 1 / sqrt(n). Quorum reports
# the higher mean minus the lower (Before minus After) as positive numbers.
# Quorum checks normality at each time, not of the differences (the lesson
# says so); the check of the differences is printed last, labeled, because
# the lesson quotes it.
# Each number is printed rounded, as in Quorum's summary, and in full.
import csv
import numpy as np
from scipy import optimize, stats

with open("PrePostStress.csv", newline="") as f:
    rows = list(csv.DictReader(f))
times = sorted({r["time"] for r in rows})                # After, Before
people = sorted({r["person"] for r in rows})
value = {(r["person"], r["time"]): float(r["stress"]) for r in rows}
before = np.array([value[(p, "Before")] for p in people])
after = np.array([value[(p, "After")] for p in people])
full = lambda x: repr(float(x))

print("Data: N =", len(people), "subjects")
for g in times:
    x = np.array([float(r["stress"]) for r in rows if r["time"] == g])
    print(f"  {g}: M = {x.mean():.2f}, SD = {x.std(ddof=1):.2f}, n = {len(x)}")

print("\nShapiro-Wilk test of normality, each time")
for g in times:
    w, p = stats.shapiro([float(r["stress"]) for r in rows if r["time"] == g])
    print(f"  {g}: W = {w:.2f}, p = {p:.3f}   (W = {full(w)}, p = {full(p)})")


def d_interval(t, df, scale):
    """The noncentralities at which the observed t sits at the 97.5% and
    2.5% points of the noncentral t, each times d / t."""
    at = lambda target: optimize.brentq(lambda delta: stats.nct.cdf(t, df, delta) - target, t - 10, t + 10, xtol=1e-14)
    return at(0.975) * scale, at(0.025) * scale


print("\nPaired t-test (Before minus After)")
t = stats.ttest_rel(before, after)
low, high = t.confidence_interval(0.95)
differences = before - after
d = differences.mean() / differences.std(ddof=1)
d_low, d_high = d_interval(t.statistic, t.df, 1 / np.sqrt(len(differences)))
print(f"  t({t.df:.0f}) = {t.statistic:.2f}, p = {t.pvalue:.3g}, mean difference = {differences.mean():.2f}, "
      f"95% CI [{low:.2f}, {high:.2f}], d = {d:.2f}, 95% CI [{d_low:.2f}, {d_high:.2f}]")
print("  t =", full(t.statistic))
print("  df =", full(t.df))
print("  p =", full(t.pvalue))
print("  mean difference =", full(differences.mean()))
print("  95% CI =", full(low), "to", full(high))
print("  d =", full(d))
print("  d 95% CI =", full(d_low), "to", full(d_high))

print("\nNot run by Quorum (quoted in the lesson): Shapiro-Wilk test of the differences")
w, p = stats.shapiro(differences)
print(f"  W = {w:.2f}, p = {p:.3f}   (W = {full(w)}, p = {full(p)})")
