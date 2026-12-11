# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CompareSeveralRankedMeans.py
#
# Quorum's sequence for this design: each clinic's median and interquartile
# range (quartiles by linear interpolation, R's type 7, NumPy's default), then
# a Kruskal-Wallis test (with the tie correction) and epsilon squared
# = H (N + 1) / (N^2 - 1), then Nemenyi's pairwise test. SciPy has no Nemenyi
# test, so it is written here from the formula. With ties in the data, Quorum
# uses Nemenyi's chi-squared approximation with the tie correction (Sachs
# 1997): z = (difference of mean ranks) / sqrt(N (N + 1) / 12 (1/ni + 1/nj)),
# divided by sqrt(C), C = 1 - sum(t^3 - t) / (N^3 - N), and p from chi-squared
# with k - 1 degrees of freedom at z^2. Quorum lists the pairs in the order the
# clinics first appear in the file (North, East, West). Each number is printed
# rounded, as in Quorum's summary, and in full.
import csv
import numpy as np
from scipy import stats

with open("SatisfactionRatings.csv", newline="") as f:
    rows = list(csv.DictReader(f))
clinic = np.array([r["clinic"] for r in rows])
rating = np.array([float(r["rating"]) for r in rows])
full = lambda v: repr(float(v))
pvalue = lambda p: "p < .001" if p < 0.001 else f"p = {p:.3f}"   # as Quorum shows p

print("Data: N =", len(rows))
for g in sorted(set(clinic)):
    x = rating[clinic == g]
    median, iqr = np.median(x), np.percentile(x, 75) - np.percentile(x, 25)
    print(f"  {g}: Mdn = {median:.2f}, IQR = {iqr:.2f}, n = {len(x)}   (Mdn = {full(median)}, IQR = {full(iqr)})")

print("\nKruskal-Wallis test (with the tie correction)")
clinics = list(dict.fromkeys(clinic))                     # North, East, West: the order in the file
k = len(clinics)
h, p = stats.kruskal(*[rating[clinic == g] for g in clinics])
N = len(rating)
epsilon = h * (N + 1) / (N**2 - 1)
print(f"  H({k - 1}) = {h:.2f}, {pvalue(p)}, epsilon squared = {epsilon:.2f}")
print("  H =", full(h))
print("  p =", full(p))
print("  epsilon squared =", full(epsilon))

print("\nNemenyi's test, chi-squared approximation with the tie correction")
ranks = stats.rankdata(rating)
_, ties = np.unique(ranks, return_counts=True)
C = 1 - np.sum(ties**3 - ties) / (N**3 - N)
for i in range(k - 1):
    for j in range(i + 1, k):
        left, right = clinic == clinics[i], clinic == clinics[j]
        difference = ranks[left].mean() - ranks[right].mean()
        z = difference / np.sqrt(N * (N + 1) / 12 * (1 / left.sum() + 1 / right.sum())) / np.sqrt(C)
        p = stats.chi2.sf(z**2, k - 1)
        print(f"  {clinics[i]} and {clinics[j]}: difference = {difference:.2f}, {pvalue(p)}   (difference = {full(difference)}, p = {full(p)})")
