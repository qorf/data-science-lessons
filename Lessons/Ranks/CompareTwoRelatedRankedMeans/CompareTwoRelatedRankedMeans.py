# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CompareTwoRelatedRankedMeans.py
#
# Quorum's sequence for this design (set to compare ranks, Nonparametric):
# each time's median and interquartile range (quartiles by linear
# interpolation, R's type 7, NumPy's default), then a paired Wilcoxon
# signed-rank test on each person's difference. Zero differences are left out
# (Wilcoxon's method; here there are none); z is the normal approximation with
# the tie correction and the continuity correction, and Rosenthal's
# r = |z| / sqrt(n used). No checks run before this test. Each number is
# printed rounded, as in Quorum's summary, and in full.
import csv
import numpy as np
from scipy import stats

with open("PrePostStress.csv", newline="") as f:
    rows = list(csv.DictReader(f))
times = sorted({r["time"] for r in rows})                # After, Before
stress = {(r["person"], r["time"]): float(r["stress"]) for r in rows}
people = sorted({r["person"] for r in rows})
after = np.array([stress[(p, "After")] for p in people])
before = np.array([stress[(p, "Before")] for p in people])
full = lambda v: repr(float(v))
pvalue = lambda p: "p < .001" if p < 0.001 else f"p = {p:.3f}"   # as Quorum shows p

print("Data: N =", len(people), "subjects")
for t in times:
    x = np.array([float(r["stress"]) for r in rows if r["time"] == t])
    median, iqr = np.median(x), np.percentile(x, 75) - np.percentile(x, 25)
    print(f"  {t}: Mdn = {median:.2f}, IQR = {iqr:.2f}, n = {len(x)}   (Mdn = {full(median)}, IQR = {full(iqr)})")

print("\nPaired Wilcoxon signed-rank test (After minus Before)")
d = after - before
d = d[d != 0]                                    # zero differences are left out
n = len(d)
ranks = stats.rankdata(np.abs(d))                # tied values get the average rank
positive, negative = ranks[d > 0].sum(), ranks[d < 0].sum()
w = min(positive, negative)
_, ties = np.unique(ranks, return_counts=True)
variance = n * (n + 1) * (2 * n + 1) / 24 - np.sum(ties**3 - ties) / 48
z = (abs(w - n * (n + 1) / 4) - 0.5) / np.sqrt(variance)
p = 2 * stats.norm.sf(z)
r = abs(z) / np.sqrt(n)
check = stats.wilcoxon(after, before, zero_method="wilcox", correction=True, method="approx")
print(f"  z = {z:.2f}, {pvalue(p)}, r = {r:.2f}; {len(people) - n} zero differences left out, n = {n}")
print("  positive rank sum =", full(positive), ", negative rank sum =", full(negative))
print("  z =", full(z))
print("  p =", full(p))
print("  r =", full(r))
print("  p from scipy.stats.wilcoxon(correction=True, method='approx'), for comparison =", full(check.pvalue))
