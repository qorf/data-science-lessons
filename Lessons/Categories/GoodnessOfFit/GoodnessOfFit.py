# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 GoodnessOfFit.py
#
# Quorum's sequence for this design: one categorical output and no inputs,
# so a chi-squared goodness-of-fit test against equal frequencies, with
# Cohen's w = sqrt(chi-squared / N) and its 95% confidence interval from the
# noncentral chi-squared distribution: the noncentralities lambda at which
# the observed chi-squared is the 97.5th and the 2.5th percentile (0 if even
# the central distribution can't reach it), then sqrt(lambda / N).
# Each number is printed rounded, as in Quorum's summary, and in full.
import csv
import numpy as np
from scipy import optimize, stats

with open("CourseChoices.csv", newline="") as f:
    rows = list(csv.DictReader(f))
majors = sorted({r["major"] for r in rows})
counts = np.array([sum(r["major"] == m for r in rows) for m in majors])
n = counts.sum()
full = lambda x: repr(float(x))

print("Data: N =", n)
for m, c in zip(majors, counts):
    print(f"  {m}: n = {c} ({100 * c / n:.1f}%)")


def lambda_for(x, df, target):
    """The noncentrality at which P(chi-squared' <= x) equals target."""
    if stats.chi2.cdf(x, df) < target:
        return 0.0
    high = max(1.0, x)
    while stats.ncx2.cdf(x, df, high) > target:
        high *= 2
    return optimize.brentq(lambda l: (stats.chi2.cdf(x, df) if l == 0 else stats.ncx2.cdf(x, df, l)) - target,
                           0, high, xtol=1e-14, rtol=1e-15)


print("\nChi-squared goodness-of-fit test (equal frequencies)")
chi, p = stats.chisquare(counts)
df = len(counts) - 1
w = np.sqrt(chi / n)
low = np.sqrt(lambda_for(chi, df, 0.975) / n)
high = np.sqrt(lambda_for(chi, df, 0.025) / n)
print(f"  chi-squared({df}, N = {n}) = {chi:.2f}, p = {p:.3f}, w = {w:.2f}, 95% CI [{low:.2f}, {high:.2f}]")
print("  chi-squared =", full(chi))
print("  p =", full(p))
print("  w =", full(w))
print("  95% CI =", full(low), "to", full(high))
