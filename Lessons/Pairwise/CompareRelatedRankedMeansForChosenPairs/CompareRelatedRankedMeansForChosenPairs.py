# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CompareRelatedRankedMeansForChosenPairs.py
#
# Quorum's sequence for this design (GetPairwiseTest with Nonparametric(true)
# and CorrectForChosenPairs(true)): Dunn's test for related samples with
# Bonferroni's correction. Each person's four weeks are ranked 1 to 4 (ties
# get average ranks); each pair's difference in mean ranks is divided by
# sqrt(k(k + 1) / (6n)) to give z, compared with the normal distribution
# (two-sided), and each p is multiplied by the number of pairs, up to 1.
# No checks or Friedman test run first.
# Each number is printed rounded, as in Quorum's summary, and in full.
import csv
from itertools import combinations
import numpy as np
from scipy import stats

with open("RecallOverWeeks.csv", newline="") as f:
    rows = list(csv.DictReader(f))
weeks = sorted({r["week"] for r in rows})                # Week1 to Week4
people = sorted({r["person"] for r in rows})
value = {(r["person"], r["week"]): float(r["recall"]) for r in rows}
table = np.array([[value[(p, w)] for w in weeks] for p in people])
ranks = np.apply_along_axis(stats.rankdata, 1, table)
n, k = ranks.shape
mean_ranks = dict(zip(weeks, ranks.mean(axis=0)))
pairs = list(combinations(weeks, 2))
full = lambda x: repr(float(x))
format_p = lambda p: "< .001" if p < 0.001 else "= " + f"{p:.3f}".lstrip("0")

print("Data: N =", len(rows), "rows,", n, "people")
for w in weeks:
    print(f"  {w}: mean rank = {mean_ranks[w]:.2f}   ({full(mean_ranks[w])})")

error = np.sqrt(k * (k + 1) / (6 * n))
print("\nDunn's test for related samples, Bonferroni correction (standard error =", full(error), ")")
for first, second in pairs:
    difference = mean_ranks[first] - mean_ranks[second]
    z = difference / error
    p = 2 * stats.norm.sf(abs(z))
    adjusted = min(1.0, p * len(pairs))
    print(f"  {first} and {second}: difference = {difference:.2f}, z = {z:.2f}, p {format_p(adjusted)}")
    print("    difference =", full(difference))
    print("    z =", full(z))
    print("    p (unadjusted) =", full(p))
    print("    p (Bonferroni) =", full(adjusted))
