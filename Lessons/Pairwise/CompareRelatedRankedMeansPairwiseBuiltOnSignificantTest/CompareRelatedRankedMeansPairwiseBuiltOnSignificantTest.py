# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CompareRelatedRankedMeansPairwiseBuiltOnSignificantTest.py
#
# Quorum's sequence for this design (GetPairwiseTest with Nonparametric(true),
# CorrectForChosenPairs(true) and BuildOnSignificantTest(true)): the
# Conover-Iman test for related samples with Bonferroni's correction.
# Each person's four weeks are ranked 1 to 4 (ties get average ranks). With
# A the sum of all squared ranks and R_j each week's rank sum (Conover 1999),
#     standard error = sqrt(2 (n A - sum R_j^2) / ((n - 1)(k - 1)))
#     t = (R_i - R_j) / standard error, on (n - 1)(k - 1) degrees of freedom,
# two-sided, and each p is multiplied by the number of pairs, up to 1.
# These data have three people with tied weeks, so A (748.5) is less than its
# untied value nk(k + 1)(2k + 1)/6 (750). Quorum's printed t values (1.87,
# 5.00, 7.47, ...) match A from the actual ranks; the untied value would give
# 1.85, 4.95, 7.38. No checks or Friedman test run first.
# The Friedman statistic is printed only because the library's form of the
# standard error uses it; the two forms are algebraically the same.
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
rank_sums = dict(zip(weeks, ranks.sum(axis=0)))
pairs = list(combinations(weeks, 2))
full = lambda x: repr(float(x))
format_p = lambda p: "< .001" if p < 0.001 else "= " + f"{p:.3f}".lstrip("0")

print("Data: N =", len(rows), "rows,", n, "people")
for w in weeks:
    print(f"  {w}: rank sum = {rank_sums[w]:.2f}")

A = (ranks ** 2).sum()
C = n * k * (k + 1) ** 2 / 4
sum_squares = sum(r ** 2 for r in rank_sums.values())
friedman = (k - 1) * (sum_squares - n * C) / (A - C)
print("\n  A =", full(A))
print("  Friedman statistic (tie-corrected) =", full(friedman), "  scipy friedmanchisquare:",
      full(stats.friedmanchisquare(*table.T).statistic))
error = np.sqrt(2 * (n * A - sum_squares) / ((n - 1) * (k - 1)))
df = (n - 1) * (k - 1)

print("\nConover-Iman test for related samples, Bonferroni correction (standard error =", full(error), ")")
for first, second in pairs:
    difference = rank_sums[first] - rank_sums[second]
    t = difference / error
    p = 2 * stats.t.sf(abs(t), df)
    adjusted = min(1.0, p * len(pairs))
    print(f"  {first} and {second}: difference = {difference:.2f}, t({df}) = {t:.2f}, p {format_p(adjusted)}")
    print("    difference =", full(difference))
    print("    t =", full(t))
    print("    p (unadjusted) =", full(p))
    print("    p (Bonferroni) =", full(adjusted))
