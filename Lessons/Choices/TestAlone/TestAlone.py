# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 TestAlone.py
#
# Quorum's sequence for this design, with IncludeAssumptionChecks(false) and
# IncludePairwise(false): the mean and standard deviation of score in each
# method, then the one-way ANOVA alone (equal variances assumed) with its mean
# square error, eta squared and eta squared's 95% confidence interval. No
# checks run before the test and no pairwise comparisons after it. The
# interval inverts the noncentral F distribution (Steiger, 2004): the
# noncentralities lambda at which the observed F is the 97.5th and 2.5th
# percentile (0 if even the central F is below that), each turned into
# lambda / (lambda + df1 + df2 + 1); the search is written here with SciPy's
# root finder. Each number is printed rounded, as in Quorum's summary, and in
# full.
import csv
import numpy as np
from scipy import stats, optimize

with open("TeachingMethods.csv", newline="") as f:
    rows = list(csv.DictReader(f))
groups = sorted({r["method"] for r in rows})
scores = {g: np.array([float(r["score"]) for r in rows if r["method"] == g]) for g in groups}
full = lambda x: repr(float(x))

print("Data: N =", len(rows))
for g, x in scores.items():
    print(f"  {g}: M = {x.mean():.2f}, SD = {x.std(ddof=1):.2f}, n = {len(x)}   (M = {full(x.mean())}, SD = {full(x.std(ddof=1))})")

print("\nOne-way ANOVA, score by method")
f, p = stats.f_oneway(*scores.values())
everything = np.concatenate(list(scores.values()))
between = sum(len(x) * (x.mean() - everything.mean()) ** 2 for x in scores.values())
within = sum(((x - x.mean()) ** 2).sum() for x in scores.values())
df1, df2 = len(groups) - 1, len(everything) - len(groups)
mse = within / df2
eta = between / (between + within)

def noncentrality(f, df1, df2, target):
    if stats.f.cdf(f, df1, df2) < target:
        return 0.0
    high = max(1.0, f * df1)
    while stats.ncf.cdf(f, df1, df2, high) > target:
        high *= 2
    return optimize.brentq(lambda l: stats.ncf.cdf(f, df1, df2, l) - target, 0, high, xtol=1e-14, rtol=4 * np.finfo(float).eps)

# SciPy's noncentral F (Boost) and R's (pf with ncp, AS 226, which stops
# summing at an error of about 1e-9) differ slightly, so this interval's
# bounds agree with TestAlone.R to about 1e-8 relative, not to full precision.
low, high = [l / (l + df1 + df2 + 1) for l in (noncentrality(f, df1, df2, 0.975), noncentrality(f, df1, df2, 0.025))]
print(f"  F({df1}, {df2}) = {f:.2f}, MSE = {mse:.2f}, p = {p:.3g}, eta squared = {eta:.2f}, 95% CI [{low:.2f}, {high:.2f}]")
print("  F =", full(f))
print("  MSE =", full(mse))
print("  p =", full(p))
print("  eta squared =", full(eta))
print("  95% CI =", full(low), "to", full(high))
