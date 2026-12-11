# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 ChoosingPairwiseComparisons.py
#
# Quorum's sequence for this design (GetPairwiseTest on a ranked output by a
# categorical input, with CorrectForChosenPairs and BuildOnSignificantTest):
# the pairwise comparisons alone, by the Conover-Iman test with Bonferroni's
# correction (Conover and Iman, 1979). The Kruskal-Wallis H (tie corrected)
# is computed only because the test's error uses it; Quorum doesn't report
# it, and it doesn't decide whether the pairs run. Written from the formulas,
# since SciPy has no Conover-Iman test:
#     ranks of all N ratings together, ties given their average rank
#     S^2 = (sum of squared ranks - N (N + 1)^2 / 4) / (N - 1)
#     error = sqrt(S^2 (N - 1 - H) / (N - k) (1 / n_i + 1 / n_j))
#     t = (mean rank i - mean rank j) / error, on N - k degrees of freedom
#     p = two-sided p times the number of pairs (3), at most 1
# Pairs in the order the clinics first appear in the data: North, East, West.
# Each number is printed rounded, as in Quorum's summary, and in full.
import csv
from itertools import combinations
import numpy as np
from scipy import stats

with open("SatisfactionRatings.csv", newline="") as f:
    rows = list(csv.DictReader(f))
clinics = list(dict.fromkeys(r["clinic"] for r in rows))        # North, East, West
ratings = np.array([float(r["rating"]) for r in rows])
labels = np.array([r["clinic"] for r in rows])
full = lambda x: repr(float(x))
N, k = len(rows), len(clinics)
ranks = stats.rankdata(ratings)
H = stats.kruskal(*[ratings[labels == c] for c in clinics]).statistic
S2 = ((ranks ** 2).sum() - N * (N + 1) ** 2 / 4) / (N - 1)
print("Data: N =", N)
print("  Kruskal-Wallis H =", full(H))
print("  S^2 =", full(S2))

print("\nConover-Iman test with a Bonferroni correction")
pairs = list(combinations(clinics, 2))
df = N - k
for i, j in pairs:
    ri, rj = ranks[labels == i], ranks[labels == j]
    difference = ri.mean() - rj.mean()
    error = np.sqrt(S2 * (N - 1 - H) / df * (1 / len(ri) + 1 / len(rj)))
    t = difference / error
    p = min(1.0, 2 * stats.t.cdf(-abs(t), df) * len(pairs))
    print(f"  {i} and {j}: difference = {difference:.2f}, t({df}) = {t:.2f}, p = {p:.3f}")
    print("    difference =", full(difference), " t =", full(t), " p =", full(p))
