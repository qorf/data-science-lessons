# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CompareMeansEachPairSeparatelyUnequalVariances.py
#
# Quorum's sequence for this design (GetPairwiseTest with
# TestEachPairSeparately(true) and AssumeEqualVariances(false)): Welch's
# t-test for each pair of sections, on that pair's rows alone, with a
# Bonferroni correction for the three pairs. No checks run first.
# Quorum takes the sections in the order they first appear in the data
# (Small, Medium, Large) and reports each difference as the first section's
# mean minus the second's. Each number is printed rounded, as in Quorum's
# summary, and in full.
import csv
from itertools import combinations
import numpy as np
from scipy import stats

with open("UnevenSpread.csv", newline="") as f:
    rows = list(csv.DictReader(f))
groups = list(dict.fromkeys(r["section"] for r in rows))  # Small, Medium, Large
scores = {g: np.array([float(r["score"]) for r in rows if r["section"] == g]) for g in groups}
full = lambda x: repr(float(x))
p3 = lambda p: "< .001" if p < 0.001 else f"= {p:.3f}"

print("Data: N =", len(rows))
for g in groups:
    x = scores[g]
    print(f"  {g}: M = {x.mean():.2f}, SD = {x.std(ddof=1):.2f}, n = {len(x)}")

pairs = list(combinations(groups, 2))
print("\nPairwise Welch's t-tests, Bonferroni correction")
for first, second in pairs:
    a, b = scores[first], scores[second]
    test = stats.ttest_ind(a, b, equal_var=False)
    difference = a.mean() - b.mean()
    adjusted = min(1.0, test.pvalue * len(pairs))
    print(f"  {first} and {second}: difference = {difference:.2f}, t({test.df:.2f}) = {test.statistic:.2f}, p {p3(adjusted)}")
    print(f"      difference = {full(difference)}  t = {full(test.statistic)}  df = {full(test.df)}  "
          f"p = {full(adjusted)}  unadjusted p = {full(test.pvalue)}")
