# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CompareRankedMeansPairwiseBuiltOnSignificantTest.py
#
# Quorum's sequence for this design (GetPairwiseTest, ranked output, with
# CorrectForChosenPairs(true) and BuildOnSignificantTest(true)): the
# Conover-Iman test for every pair of clinics, with a Bonferroni correction
# for the three pairs. No checks run first, and the Kruskal-Wallis test is
# not reported, but its H (with the tie correction, SciPy's kruskal) is part
# of the formula. All 90 ratings are ranked together (ties get the average
# rank). SciPy has no Conover-Iman test, so it is written here from the
# formula (Conover and Iman, 1979), with ties:
#     S^2 = (sum of squared ranks - N (N + 1)^2 / 4) / (N - 1)
#     t = (mean rank 1 - mean rank 2) /
#         sqrt(S^2 (N - 1 - H) / (N - k) (1/n1 + 1/n2)),  df = N - k
#     p = two-sided t probability, times 3 pairs (at most 1).
# Quorum takes the clinics in the order they first appear in the data
# (North, East, West) and reports each difference as the first clinic's mean
# rank minus the second's. Each number is printed rounded, as in Quorum's
# summary, and in full.
import csv
from itertools import combinations
import numpy as np
from scipy import stats

with open("SatisfactionRatings.csv", newline="") as f:
    rows = list(csv.DictReader(f))
groups = list(dict.fromkeys(r["clinic"] for r in rows))   # North, East, West
ratings = np.array([float(r["rating"]) for r in rows])
clinics = np.array([r["clinic"] for r in rows])
full = lambda x: repr(float(x))
p3 = lambda p: "< .001" if p < 0.001 else f"= {p:.3f}"

n, k = len(rows), len(groups)
ranks = stats.rankdata(ratings)
mean_ranks = {g: ranks[clinics == g].mean() for g in groups}
sizes = {g: int((clinics == g).sum()) for g in groups}
h = stats.kruskal(*(ratings[clinics == g] for g in groups)).statistic   # tie-corrected H
s2 = ((ranks ** 2).sum() - n * (n + 1) ** 2 / 4) / (n - 1)
df = n - k

print("Data: N =", n)
for g in groups:
    x = ratings[clinics == g]
    print(f"  {g}: Mdn = {np.median(x):.2f}, mean rank = {mean_ranks[g]:.2f}, n = {len(x)}   (mean rank {full(mean_ranks[g])})")
print(f"\nKruskal-Wallis H (tie correction) = {h:.2f}   ({full(h)})")
print(f"S^2 = {s2:.2f}   ({full(s2)})")

pairs = list(combinations(groups, 2))
print("\nConover-Iman test, Bonferroni correction")
for a, b in pairs:
    difference = mean_ranks[a] - mean_ranks[b]
    t = difference / np.sqrt(s2 * (n - 1 - h) / df * (1 / sizes[a] + 1 / sizes[b]))
    p = 2 * stats.t.sf(abs(t), df)
    adjusted = min(1.0, p * len(pairs))
    print(f"  {a} and {b}: difference = {difference:.2f}, t({df}) = {t:.2f}, p {p3(adjusted)}")
    print(f"      difference = {full(difference)}  t = {full(t)}  p = {full(adjusted)}  unadjusted p = {full(p)}")
