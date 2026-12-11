# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CompareSeveralRelatedRankedMeans.py
#
# Quorum's sequence for this design (set to compare ranks, Nonparametric):
# each week's median and interquartile range (quartiles by linear
# interpolation, R's type 7, NumPy's default), then a Friedman test with
# Kendall's W = chi-squared / (n (k - 1)), then Nemenyi's pairwise test for
# related samples. SciPy has no Nemenyi test, so it is written here from the
# formula: each person's measurements are ranked, z = (difference of mean
# ranks) / sqrt(k (k + 1) / (6 n)), q = |z| sqrt(2), and p from the studentized
# range with k groups and infinite degrees of freedom. SciPy's studentized range
# and R's ptukey compute that integral differently; their p values agree to
# 1e-10 (relative) or better here, and to about 3e-8 for the smallest (Week1 and
# Week4, p near 2.6e-07). Each number is printed rounded, as in Quorum's summary,
# and in full.
import csv
import numpy as np
from scipy import stats

with open("RecallOverWeeks.csv", newline="") as f:
    rows = list(csv.DictReader(f))
weeks = sorted({r["week"] for r in rows})                # Week1 to Week4
people = sorted({r["person"] for r in rows})
value = {(r["person"], r["week"]): float(r["recall"]) for r in rows}
recall = np.array([[value[(p, w)] for w in weeks] for p in people])
n, k = recall.shape
full = lambda v: repr(float(v))
pvalue = lambda p: "p < .001" if p < 0.001 else f"p = {p:.3f}"   # as Quorum shows p

print("Data: N =", n, "subjects")
for i, w in enumerate(weeks):
    x = recall[:, i]
    median, iqr = np.median(x), np.percentile(x, 75) - np.percentile(x, 25)
    print(f"  {w}: Mdn = {median:.2f}, IQR = {iqr:.2f}, n = {len(x)}   (Mdn = {full(median)}, IQR = {full(iqr)})")

print("\nFriedman test")
chi2, p = stats.friedmanchisquare(*recall.T)
kendall = chi2 / (n * (k - 1))
print(f"  chi-squared({k - 1}) = {chi2:.2f}, {pvalue(p)}, W = {kendall:.2f}")
print("  chi-squared =", full(chi2))
print("  p =", full(p))
print("  Kendall's W =", full(kendall))

print("\nNemenyi's test for related samples")
ranks = np.apply_along_axis(stats.rankdata, 1, recall)  # each person's measurements ranked
for i in range(k - 1):
    for j in range(i + 1, k):
        difference = ranks[:, i].mean() - ranks[:, j].mean()
        q = abs(difference) / np.sqrt(k * (k + 1) / (6 * n)) * np.sqrt(2)
        p = stats.studentized_range.sf(q, k, np.inf)
        print(f"  {weeks[i]} and {weeks[j]}: difference = {difference:.2f}, {pvalue(p)}   (difference = {full(difference)}, p = {full(p)})")
