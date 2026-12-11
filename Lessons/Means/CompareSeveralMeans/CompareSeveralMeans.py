# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CompareSeveralMeans.py
#
# Quorum's sequence for this design: a Shapiro-Wilk test for each group, the
# Brown-Forsythe test of equal variances (Levene's test centered on the
# median), then the one-way ANOVA with eta squared and its 95% interval
# (Steiger, 2004: the noncentralities lambda at which the observed F sits at
# the 97.5% and 2.5% points of the noncentral F, each turned into
# lambda / (lambda + df1 + df2 + 1)), then Tukey's HSD for every pair. Quorum
# lists the pairs in the order the groups first appear in the data (Lecture,
# Discussion, Project, Online), each as the first minus the second.
# Each number is printed rounded, as in Quorum's summary, and in full.
#
# Known differences, none of them real disagreements:
# - Three differences are exactly halfway at two decimals (scores have one
#   decimal and n = 20, so the means are multiples of 0.005): 9.415, 1.965 and
#   11.185. Which way they round depends on the last bit of floating-point
#   summation: Quorum prints -9.41, -1.97 and 11.18; R prints -9.42, -1.97 and
#   11.19; Python -9.42, -1.96 and 11.19.
# - Tukey p-values: R's ptukey and SciPy's studentized_range agree to about
#   3e-9 relative for p near .03 but only about 3e-7 for p = .0003. A separate
#   numerical integration of the studentized range distribution (written for
#   this check, not part of the lesson) agreed with SciPy to about 1e-12 for
#   both, so the difference is R's ptukey approximation.
# - The eta squared interval: R's and SciPy's noncentral F distributions
#   agree to about 1e-8 relative in the bounds.
import csv
import numpy as np
from scipy import optimize, stats

with open("TeachingMethods.csv", newline="") as f:
    rows = list(csv.DictReader(f))
groups = sorted({r["method"] for r in rows})                     # alphabetical, for the descriptives
order = list(dict.fromkeys(r["method"] for r in rows))          # first appearance, for the pairs
scores = {g: np.array([float(r["score"]) for r in rows if r["method"] == g]) for g in groups}
full = lambda x: repr(float(x))

print("Data: N =", len(rows))
for g in groups:
    x = scores[g]
    print(f"  {g}: M = {x.mean():.2f}, SD = {x.std(ddof=1):.2f}, n = {len(x)}")

print("\nShapiro-Wilk test of normality, each group")
for g in groups:
    w, p = stats.shapiro(scores[g])
    print(f"  {g}: W = {w:.2f}, p = {p:.3f}   (W = {full(w)}, p = {full(p)})")

print("\nBrown-Forsythe test of equal variances (Levene's test, median center)")
f_value, p = stats.levene(*[scores[g] for g in groups], center="median")
k, n = len(groups), len(rows)
print(f"  F({k - 1}, {n - k}) = {f_value:.2f}, p = {p:.3f}   (F = {full(f_value)}, p = {full(p)})")


def eta_interval(f, df1, df2):
    """Steiger's (2004) interval on (partial) eta squared from F."""
    def bound(target):
        if stats.f.cdf(f, df1, df2) < target:
            return 0.0
        lam = optimize.brentq(lambda l: stats.ncf.cdf(f, df1, df2, l) - target, 1e-12, max(1, f * df1) * 64, xtol=1e-13)
        return lam / (lam + df1 + df2 + 1)
    return bound(0.975), bound(0.025)


print("\nOne-way ANOVA")
f_value, p = stats.f_oneway(*[scores[g] for g in groups])
everything = np.concatenate([scores[g] for g in groups])
total = ((everything - everything.mean()) ** 2).sum()
error = sum(((scores[g] - scores[g].mean()) ** 2).sum() for g in groups)
df1, df2 = k - 1, n - k
mse = error / df2
eta = (total - error) / total
low, high = eta_interval(f_value, df1, df2)
print(f"  F({df1}, {df2}) = {f_value:.2f}, MSE = {mse:.2f}, p = {p:.3g}, eta squared = {eta:.2f}, 95% CI [{low:.2f}, {high:.2f}]")
print("  F =", full(f_value))
print("  MSE =", full(mse))
print("  p =", full(p))
print("  eta squared =", full(eta))
print("  95% CI =", full(low), "to", full(high))

print("\nTukey's HSD (first minus second)")
for i in range(k - 1):
    for j in range(i + 1, k):
        first, second = order[i], order[j]
        difference = scores[first].mean() - scores[second].mean()
        t = difference / np.sqrt(mse * (1 / len(scores[first]) + 1 / len(scores[second])))
        p = stats.studentized_range.sf(np.sqrt(2) * abs(t), k, df2)
        print(f"  {first} and {second}: difference = {difference:.2f}, t({df2}) = {t:.2f}, p = {p:.3f}   "
              f"(difference = {full(difference)}, t = {full(t)}, p = {full(p)})")
