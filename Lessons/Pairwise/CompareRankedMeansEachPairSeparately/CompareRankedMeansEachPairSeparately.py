# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CompareRankedMeansEachPairSeparately.py
#
# Quorum's sequence for this design (GetPairwiseTest, ranked output, with
# TestEachPairSeparately(true)): a Mann-Whitney U test for each pair of
# clinics, on that pair's rows alone (ranked within the pair), with the
# normal approximation, the tie correction and the continuity correction
# (SciPy's mannwhitneyu with method="asymptotic"), and a Bonferroni
# correction for the three pairs. No checks run first. Quorum reports the
# smaller of the two U values, and Rosenthal's r = |z| / sqrt(n1 + n2),
# written here from the formula, where
#     z = (U - n1 n2 / 2 + 0.5) / sqrt(n1 n2 / 12 ((N + 1) - sum(t^3 - t) / (N (N - 1))))
# over the pair's N = n1 + n2 ratings and their tied groups (U is the
# smaller U, so it is below n1 n2 / 2 and the continuity correction adds
# 0.5). Quorum takes the clinics in the order they first appear in the data
# (North, East, West). Each number is printed rounded, as in Quorum's
# summary, and in full.
import csv
from itertools import combinations
import numpy as np
from scipy import stats

with open("SatisfactionRatings.csv", newline="") as f:
    rows = list(csv.DictReader(f))
groups = list(dict.fromkeys(r["clinic"] for r in rows))   # North, East, West
ratings = {g: np.array([float(r["rating"]) for r in rows if r["clinic"] == g]) for g in groups}
full = lambda x: repr(float(x))
p3 = lambda p: "< .001" if p < 0.001 else f"= {p:.3f}"
p2 = lambda r: f"{r:.2f}".lstrip("0")

print("Data: N =", len(rows))
for g in groups:
    print(f"  {g}: Mdn = {np.median(ratings[g]):.2f}, n = {len(ratings[g])}")

pairs = list(combinations(groups, 2))
print("\nPairwise Mann-Whitney U tests, Bonferroni correction")
for first, second in pairs:
    a, b = ratings[first], ratings[second]
    test = stats.mannwhitneyu(a, b, use_continuity=True, alternative="two-sided", method="asymptotic")
    n1, n2 = len(a), len(b)
    N = n1 + n2
    u = min(test.statistic, n1 * n2 - test.statistic)
    _, ties = np.unique(np.concatenate([a, b]), return_counts=True)
    z = (u - n1 * n2 / 2 + 0.5) / np.sqrt(n1 * n2 / 12 * ((N + 1) - (ties ** 3 - ties).sum() / (N * (N - 1))))
    r = abs(z) / np.sqrt(N)
    adjusted = min(1.0, test.pvalue * len(pairs))
    print(f"  {first} and {second}: U = {u:.2f}, p {p3(adjusted)}, r = {p2(r)}")
    print(f"      U = {full(u)}  z = {full(z)}  p = {full(adjusted)}  unadjusted p = {full(test.pvalue)}  "
          f"p from z = {full(2 * stats.norm.sf(abs(z)))}  r = {full(r)}")
