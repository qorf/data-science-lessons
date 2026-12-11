# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CorrelateCategories.py
#
# Quorum's sequence for this design (GetCorrelation with a categorical input
# and a categorical output): the counts of each major within each year, with
# each count's percentage of its year, then the chi-squared test of
# independence (no continuity correction) with Cramér's V,
# sqrt(chi-squared / (N (k - 1))) for the smaller number of levels k. V's 95%
# confidence interval inverts the noncentral chi-squared distribution: the
# noncentralities lambda at which the observed chi-squared is the 97.5th and
# 2.5th percentile (0 if even the central distribution is below that), each
# turned into sqrt(lambda / (N (k - 1))) (Smithson, 2003); the search is
# written here with SciPy's root finder. Last, whether every expected count
# was at least 5. Each number is printed rounded, as in Quorum's summary, and
# in full.
import csv
import numpy as np
from scipy import stats, optimize

with open("CourseChoices.csv", newline="") as f:
    rows = list(csv.DictReader(f))
years = sorted({r["year"] for r in rows})
majors = sorted({r["major"] for r in rows})
counts = np.array([[sum(1 for r in rows if r["year"] == y and r["major"] == m) for m in majors] for y in years])
N = counts.sum()
full = lambda x: repr(float(x))

print("Data: N =", N)
for i, y in enumerate(years):
    for j, m in enumerate(majors):
        print(f"  {m}, n = {counts[i, j]} ({100 * counts[i, j] / counts[i].sum():.1f}%) in {y}")

print("\nChi-squared test of independence, year and major")
x, p, df, expected = stats.chi2_contingency(counts, correction=False)
k = min(counts.shape)
v = np.sqrt(x / (N * (k - 1)))

def noncentrality(x, df, target):
    if stats.chi2.cdf(x, df) < target:
        return 0.0
    high = max(1.0, x)
    while stats.ncx2.cdf(x, df, high) > target:
        high *= 2
    return optimize.brentq(lambda l: stats.ncx2.cdf(x, df, l) - target, 0, high, xtol=1e-14, rtol=4 * np.finfo(float).eps)

low = np.sqrt(noncentrality(x, df, 0.975) / (N * (k - 1)))
high = np.sqrt(noncentrality(x, df, 0.025) / (N * (k - 1)))
print(f"  chi-squared({df}, N = {N}) = {x:.2f}, p = {p:.3f}, V = {v:.2f}, 95% CI [{low:.2f}, {high:.2f}]")
print("  chi-squared =", full(x))
print("  p =", full(p))
print("  V =", full(v))
print("  95% CI =", full(low), "to", full(high))
print(f"  smallest expected count = {full(expected.min())}; cells expecting fewer than 5: {(expected < 5).sum()} of {expected.size}")
