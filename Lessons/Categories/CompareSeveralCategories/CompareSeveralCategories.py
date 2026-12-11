# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CompareSeveralCategories.py
#
# Quorum's sequence for this design: one categorical input and one
# categorical output, so a chi-squared test of independence (year by major)
# with Cramer's V = sqrt(chi-squared / (N (k - 1))), k the smaller of the
# table's rows and columns, and its 95% confidence interval from the
# noncentral chi-squared distribution (the noncentralities lambda at which
# the observed chi-squared is the 97.5th and the 2.5th percentile, 0 if even
# the central distribution can't reach it, then sqrt(lambda / (N (k - 1)))),
# and a check that every expected count is at least 5. After it, pairwise
# chi-squared tests of independence (no continuity correction) for each pair
# of years, with a Bonferroni correction (p times the 3 pairs, at most 1).
# Each number is printed rounded, as in Quorum's summary, and in full.
import csv
from itertools import combinations
import numpy as np
from scipy import optimize, stats

with open("CourseChoices.csv", newline="") as f:
    rows = list(csv.DictReader(f))
years = sorted({r["year"] for r in rows})                 # First, Second, Third
majors = sorted({r["major"] for r in rows})
tab = np.array([[sum(r["year"] == y and r["major"] == m for r in rows) for m in majors] for y in years])
n = tab.sum()
full = lambda x: repr(float(x))
apa_p = lambda p: "< 0.001" if p < 0.001 else f"= {p:.3f}"

print("Data: N =", n)
for i, y in enumerate(years):
    for j, m in enumerate(majors):
        print(f"  {y}, {m}: n = {tab[i, j]} ({100 * tab[i, j] / tab[i].sum():.1f}%)")


def lambda_for(x, df, target):
    """The noncentrality at which P(chi-squared' <= x) equals target."""
    if stats.chi2.cdf(x, df) < target:
        return 0.0
    high = max(1.0, x)
    while stats.ncx2.cdf(x, df, high) > target:
        high *= 2
    return optimize.brentq(lambda l: (stats.chi2.cdf(x, df) if l == 0 else stats.ncx2.cdf(x, df, l)) - target,
                           0, high, xtol=1e-14, rtol=1e-15)


print("\nChi-squared test of independence (year by major)")
chi, p, df, expected = stats.chi2_contingency(tab, correction=False)
k = min(tab.shape)
v = np.sqrt(chi / (n * (k - 1)))
low = np.sqrt(lambda_for(chi, df, 0.975) / (n * (k - 1)))
high = np.sqrt(lambda_for(chi, df, 0.025) / (n * (k - 1)))
print(f"  chi-squared({df}, N = {n}) = {chi:.2f}, p = {p:.3f}, V = {v:.2f}, 95% CI [{low:.2f}, {high:.2f}]")
print("  chi-squared =", full(chi))
print("  p =", full(p))
print("  V =", full(v))
print("  95% CI =", full(low), "to", full(high))
print(f"  smallest expected count = {full(expected.min())}; cells expecting fewer than 5: "
      f"{(expected < 5).sum()} of {expected.size}")

print("\nPairwise chi-squared tests of independence, Bonferroni correction")
pairs = list(combinations(range(len(years)), 2))
for a, b in pairs:
    pc, pp, pdf, _ = stats.chi2_contingency(tab[[a, b]], correction=False)
    adjusted = min(1.0, pp * len(pairs))
    print(f"  {years[a]} and {years[b]}: chi-squared({pdf}) = {pc:.2f}, adjusted p {apa_p(adjusted)}   "
          f"(chi-squared = {full(pc)}, p = {full(pp)}, adjusted p = {full(adjusted)})")
