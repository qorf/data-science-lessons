# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CompareRankedMeansPairwise.py
#
# Quorum's sequence for this design (GetPairwiseTest, ranked output, no
# options): Nemenyi's test for every pair of clinics. No checks run first.
# All 90 ratings are ranked together (ties get the average rank). Because
# the ratings have ties, Quorum uses the chi-squared form with a tie
# correction. SciPy has no Nemenyi test, so it is written here from the
# formula:
#     z = (mean rank 1 - mean rank 2) / sqrt(N (N + 1) / 12 (1/n1 + 1/n2))
#     C = 1 - sum(t^3 - t) / (N^3 - N), over the tied groups of ratings
#     chi-squared = z^2 / C, p = upper tail of chi-squared with k - 1 df.
# Quorum reports the difference in mean ranks and p. Quorum takes the
# clinics in the order they first appear in the data (North, East, West)
# and reports each difference as the first clinic's mean rank minus the
# second's. Each number is printed rounded, as in Quorum's summary, and in
# full.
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
correction = 1 - (ties ** 3 - ties).sum() / (n ** 3 - n)

print("Data: N =", n)
for g in groups:
    x = ratings[clinics == g]
    print(f"  {g}: Mdn = {np.median(x):.2f}, mean rank = {mean_ranks[g]:.2f}, n = {len(x)}   (mean rank {full(mean_ranks[g])})")
print(f"\nTie correction C = {correction:.4f}   ({full(correction)})")

print("\nNemenyi's test (chi-squared form, tie correction)")
for a, b in combinations(groups, 2):
    difference = mean_ranks[a] - mean_ranks[b]
    z = difference / np.sqrt(n * (n + 1) / 12 * (1 / sizes[a] + 1 / sizes[b]))
    chi = z ** 2 / correction
    p = stats.chi2.sf(chi, len(groups) - 1)
    print(f"  {a} and {b}: difference = {difference:.2f}, p {p3(p)}")
    print(f"      difference = {full(difference)}  chi-squared = {full(chi)}  p = {full(p)}")
