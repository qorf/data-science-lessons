# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CompareRelatedMeansEachPairSeparately.py
#
# Quorum's sequence for this design (GetPairwiseTest with
# TestEachPairSeparately(true)): a paired t-test for each pair of weeks, the
# difference being the first week's mean minus the second's, with
# Bonferroni's correction (each p multiplied by the number of pairs, up to 1).
# No checks or omnibus test run first.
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
recall = {w: np.array([value[(p, w)] for p in people]) for w in weeks}
pairs = list(combinations(weeks, 2))
full = lambda x: repr(float(x))
format_p = lambda p: "< .001" if p < 0.001 else "= " + f"{p:.3f}".lstrip("0")

print("Data: N =", len(rows), "rows,", len(people), "people")
for w in weeks:
    print(f"  {w}: M = {recall[w].mean():.2f}, SD = {recall[w].std(ddof=1):.2f}")

print("\nPairwise paired t-tests, Bonferroni correction")
for first, second in pairs:
    a, b = recall[first], recall[second]
    test = stats.ttest_rel(a, b)
    difference = (a - b).mean()
    adjusted = min(1.0, test.pvalue * len(pairs))
    print(f"  {first} and {second}: difference = {difference:.2f}, t({test.df:.0f}) = {test.statistic:.2f}, p {format_p(adjusted)}")
    print("    difference =", full(difference))
    print("    t =", full(test.statistic))
    print("    p (unadjusted) =", full(test.pvalue))
    print("    p (Bonferroni) =", full(adjusted))
