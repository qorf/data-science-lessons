# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CompareTwoRankedMeans.py
#
# Quorum's sequence for this design (set to compare ranks, Nonparametric):
# each group's median and interquartile range (quartiles by linear
# interpolation, R's type 7, NumPy's default), then a Mann-Whitney U test. U is
# the smaller of the two U values; z is the normal approximation with the tie
# correction and the continuity correction, and Rosenthal's r = |z| / sqrt(N).
# No checks run before this test. Each number is printed rounded, as in
# Quorum's summary, and in full.
import csv
import numpy as np
from scipy import stats

with open("TutoringScores.csv", newline="") as f:
    rows = list(csv.DictReader(f))
groups = sorted({r["tutoring"] for r in rows})           # Tutored, Untutored
scores = {g: np.array([float(r["score"]) for r in rows if r["tutoring"] == g]) for g in groups}
a, b = scores[groups[0]], scores[groups[1]]
full = lambda v: repr(float(v))
pvalue = lambda p: "p < .001" if p < 0.001 else f"p = {p:.3f}"   # as Quorum shows p

print("Data: N =", len(rows))
for g in groups:
    x = scores[g]
    median, iqr = np.median(x), np.percentile(x, 75) - np.percentile(x, 25)
    print(f"  {g}: Mdn = {median:.2f}, IQR = {iqr:.2f}, n = {len(x)}   (Mdn = {full(median)}, IQR = {full(iqr)})")

print(f"\nMann-Whitney U test ({groups[0]} and {groups[1]})")
n1, n2 = len(a), len(b)
N = n1 + n2
ranks = stats.rankdata(np.concatenate([a, b]))  # ranked together; ties get the average rank
u1 = n1 * n2 + n1 * (n1 + 1) / 2 - ranks[:n1].sum()
u2 = n1 * n2 + n2 * (n2 + 1) / 2 - ranks[n1:].sum()
u = min(u1, u2)
_, ties = np.unique(ranks, return_counts=True)
variance = n1 * n2 / 12 * ((N + 1) - np.sum(ties**3 - ties) / (N * (N - 1)))
z = (u - n1 * n2 / 2 + 0.5) / np.sqrt(variance)  # U is below its mean, so the correction adds a half
p = 2 * stats.norm.cdf(z)
r = abs(z) / np.sqrt(N)
check = stats.mannwhitneyu(a, b, use_continuity=True, method="asymptotic")
print(f"  U = {u:.2f}, {pvalue(p)}, r = {r:.2f}")
print("  U =", full(u))
print("  z =", full(z))
print("  p =", full(p))
print("  r =", full(r))
print("  p from scipy.stats.mannwhitneyu(use_continuity=True, method='asymptotic'), for comparison =", full(check.pvalue))
