# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CompareRanksToValue.py
#
# Quorum's sequence for this design: the median and interquartile range of
# rating (quartiles by linear interpolation, R's type 7, NumPy's default), then
# a one-sample Wilcoxon signed-rank test against 3. Values equal to 3 are left
# out (Wilcoxon's method); z is the normal approximation with the tie
# correction and the continuity correction, and Rosenthal's r = |z| / sqrt(n
# used). No checks run before this test. Each number is printed rounded, as in
# Quorum's summary, and in full.
import csv
import numpy as np
from scipy import stats

with open("SatisfactionRatings.csv", newline="") as f:
    rows = list(csv.DictReader(f))
x = np.array([float(r["rating"]) for r in rows])
value = 3
full = lambda v: repr(float(v))

median = np.median(x)
iqr = np.percentile(x, 75) - np.percentile(x, 25)
print("Data: N =", len(x))
print(f"  rating: Mdn = {median:.2f}, IQR = {iqr:.2f}, n = {len(x)}   (Mdn = {full(median)}, IQR = {full(iqr)})")

print(f"\nOne-sample Wilcoxon signed-rank test against {value}")
d = x - value
d = d[d != 0]                                    # values equal to 3 are left out
n = len(d)
ranks = stats.rankdata(np.abs(d))                # tied values get the average rank
positive, negative = ranks[d > 0].sum(), ranks[d < 0].sum()
w = min(positive, negative)
_, ties = np.unique(ranks, return_counts=True)
variance = n * (n + 1) * (2 * n + 1) / 24 - np.sum(ties**3 - ties) / 48
z = (abs(w - n * (n + 1) / 4) - 0.5) / np.sqrt(variance)
p = 2 * stats.norm.sf(z)
r = abs(z) / np.sqrt(n)
check = stats.wilcoxon(x - value, zero_method="wilcox", correction=True, method="approx")
print(f"  z = {z:.2f}, p = {p:.3f}, r = {r:.2f}; {len(x) - n} values equal to {value} left out, n = {n}")
print("  positive rank sum =", full(positive), ", negative rank sum =", full(negative))
print("  z =", full(z))
print("  p =", full(p))
print("  r =", full(r))
print("  p from scipy.stats.wilcoxon(correction=True, method='approx'), for comparison =", full(check.pvalue))
