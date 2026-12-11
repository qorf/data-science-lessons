# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CompareMeansPairwise.py
#
# Quorum's sequence for this design (GetPairwiseTest, no options): Tukey's
# HSD for every pair of methods, on the one-way ANOVA's mean square error
# (df = N - k = 76). No checks run first. Quorum reports t = difference /
# sqrt(MSE (1/n1 + 1/n2)), not Tukey's q (q = |t| sqrt(2)); the p value is
# from the studentized range distribution of q (SciPy's tukey_hsd).
# Quorum takes the methods in the order they first appear in the data and
# reports each difference as the first method's mean minus the second's.
# Each number is printed rounded, as in Quorum's summary, and in full.
#
# Three differences are exactly halfway at two decimals: Lecture - Project
# is -9.415, Discussion - Project -1.965 and Project - Online 11.185. Which
# way each prints depends on the last bits of the floating-point result:
# Quorum prints -9.41, -1.97 and 11.18, and this script prints what the
# full-precision values (below) round to. The numbers are the same; only the
# last bits differ.
#
# R's ptukey and SciPy's studentized_range compute the studentized range
# distribution by numerical integration, with different algorithms. Their
# p values agree to about 3e-7 relative here (Project and Online: R
# 0.00033218532951, SciPy 0.00033218542414); the other numbers agree to
# about 1e-14.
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

df = len(rows) - len(groups)
mse = sum(((x - x.mean()) ** 2).sum() for x in scores.values()) / df
print(f"\nMean square error = {mse:.2f}, df = {df}   ({full(mse)})")

tukey = stats.tukey_hsd(*(scores[g] for g in groups))
print("\nTukey's HSD")
for i, j in combinations(range(len(groups)), 2):
    a, b = scores[groups[i]], scores[groups[j]]
    difference = a.mean() - b.mean()
    t = difference / np.sqrt(mse * (1 / len(a) + 1 / len(b)))
    p = tukey.pvalue[i, j]
    print(f"  {groups[i]} and {groups[j]}: difference = {difference:.2f}, t({df}) = {t:.2f}, p {p3(p)}")
    print(f"      difference = {full(difference)}  t = {full(t)}  q = {full(abs(t) * np.sqrt(2))}  p = {full(p)}")
