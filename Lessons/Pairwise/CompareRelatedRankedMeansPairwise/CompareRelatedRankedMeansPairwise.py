# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CompareRelatedRankedMeansPairwise.py
#
# Quorum's sequence for this design (GetPairwiseTest with Nonparametric(true),
# default correction): Nemenyi's test for related samples. Each person's four
# weeks are ranked 1 to 4 (ties get average ranks), and each pair's difference
# in mean ranks is divided by sqrt(k(k + 1) / (6n)); sqrt(2) times that z is
# compared with the studentized range distribution for k groups and infinite
# degrees of freedom (scipy.stats.studentized_range), which already corrects
# for the number of pairs. No checks or Friedman test run first.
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
full = lambda x: repr(float(x))
format_p = lambda p: "< .001" if p < 0.001 else "= " + f"{p:.3f}".lstrip("0")

print("Data: N =", len(rows), "rows,", n, "people")
for w in weeks:
    print(f"  {w}: mean rank = {mean_ranks[w]:.2f}   ({full(mean_ranks[w])})")

error = np.sqrt(k * (k + 1) / (6 * n))
print("\nNemenyi's test for related samples (standard error =", full(error), ")")
for first, second in combinations(weeks, 2):
    difference = mean_ranks[first] - mean_ranks[second]
    z = difference / error
    p = stats.studentized_range.sf(np.sqrt(2) * abs(z), k, np.inf)
    print(f"  {first} and {second}: difference = {difference:.2f}, p {format_p(p)}")
    print("    difference =", full(difference))
    print("    z =", full(z))
    print("    p =", full(p))
