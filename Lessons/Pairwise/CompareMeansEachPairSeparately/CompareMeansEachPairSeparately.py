# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CompareMeansEachPairSeparately.py
#
# Quorum's sequence for this design (GetPairwiseTest with
# TestEachPairSeparately(true) and AssumeEqualVariances(true)): a Student's
# t-test for each pair of methods, using the pooled standard deviation of
# all four groups (error df = N - k = 76), with a Bonferroni correction for
# the six pairs; not a two-group t-test on each pair's rows alone (df = 38).
# No checks run first. Quorum takes the methods in the order they first
# appear in the data and reports each difference as the first method's mean
# minus the second's. SciPy has no pooled-SD pairwise t-test, so it is
# written here from the formula: t = difference / sqrt(MSE (1/n1 + 1/n2)).
# Each number is printed rounded, as in Quorum's summary, and in full.
#
# Three differences are exactly halfway at two decimals: Lecture - Project
# is -9.415, Discussion - Project -1.965 and Project - Online 11.185. Which
# way each prints depends on the last bits of the floating-point result:
# Quorum prints -9.41, -1.97 and 11.18; NumPy's means give -9.415000000000006,
# -1.9649999999999892 and 11.185000000000002, so this script prints -9.42,
# -1.96 and 11.19 (R prints -9.42, -1.97 and 11.19). The numbers are the
# same; only the last bits differ.
import csv
from itertools import combinations
import numpy as np
from scipy import stats

with open("TeachingMethods.csv", newline="") as f:
    rows = list(csv.DictReader(f))
groups = list(dict.fromkeys(r["method"] for r in rows))   # Lecture, Discussion, Project, Online
scores = {g: np.array([float(r["score"]) for r in rows if r["method"] == g]) for g in groups}
full = lambda x: repr(float(x))
p3 = lambda p: "< .001" if p < 0.001 else f"= {p:.3f}"

print("Data: N =", len(rows))
for g in groups:
    x = scores[g]
    print(f"  {g}: M = {x.mean():.2f}, SD = {x.std(ddof=1):.2f}, n = {len(x)}")

# The pooled variance: the within-group sum of squares over N - k
df = len(rows) - len(groups)
mse = sum(((x - x.mean()) ** 2).sum() for x in scores.values()) / df
print(f"\nPooled variance (mean square error) = {mse:.2f}, df = {df}   ({full(mse)})")

pairs = list(combinations(groups, 2))
print("\nPairwise Student's t-tests, pooled standard deviation, Bonferroni correction")
for a, b in pairs:
    difference = scores[a].mean() - scores[b].mean()
    t = difference / np.sqrt(mse * (1 / len(scores[a]) + 1 / len(scores[b])))
    p = 2 * stats.t.sf(abs(t), df)
    adjusted = min(1.0, p * len(pairs))
    print(f"  {a} and {b}: difference = {difference:.2f}, t({df}) = {t:.2f}, p {p3(adjusted)}")
    print(f"      difference = {full(difference)}  t = {full(t)}  p = {full(adjusted)}  unadjusted p = {full(p)}")
