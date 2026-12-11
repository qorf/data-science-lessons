# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CompareRankedMeansForChosenPairs.py
#
# Quorum's sequence for this design (GetPairwiseTest, ranked output, with
# CorrectForChosenPairs(true)): Dunn's test for every pair of clinics, with
# a Bonferroni correction for the three pairs. No checks run first. All 90
# ratings are ranked together (ties get the average rank). SciPy has no
# Dunn's test, so it is written here from the formula (Dunn, 1964), with the
# tie correction:
#     z = (mean rank 1 - mean rank 2) /
#         sqrt((N (N + 1) / 12 - sum(t^3 - t) / (12 (N - 1))) (1/n1 + 1/n2))
#     p = 2 (1 - Phi(|z|)), times 3 pairs (at most 1).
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

n = len(rows)
ranks = stats.rankdata(ratings)
mean_ranks = {g: ranks[clinics == g].mean() for g in groups}
sizes = {g: int((clinics == g).sum()) for g in groups}
_, ties = np.unique(ratings, return_counts=True)
tie_term = (ties ** 3 - ties).sum() / (12 * (n - 1))

print("Data: N =", n)
for g in groups:
    x = ratings[clinics == g]
    print(f"  {g}: Mdn = {np.median(x):.2f}, mean rank = {mean_ranks[g]:.2f}, n = {len(x)}   (mean rank {full(mean_ranks[g])})")

pairs = list(combinations(groups, 2))
print("\nDunn's test (tie correction), Bonferroni correction")
for a, b in pairs:
    difference = mean_ranks[a] - mean_ranks[b]
    z = difference / np.sqrt((n * (n + 1) / 12 - tie_term) * (1 / sizes[a] + 1 / sizes[b]))
    p = 2 * stats.norm.sf(abs(z))
    adjusted = min(1.0, p * len(pairs))
    print(f"  {a} and {b}: difference = {difference:.2f}, z = {z:.2f}, p {p3(adjusted)}")
    print(f"      difference = {full(difference)}  z = {full(z)}  p = {full(adjusted)}  unadjusted p = {full(p)}")
