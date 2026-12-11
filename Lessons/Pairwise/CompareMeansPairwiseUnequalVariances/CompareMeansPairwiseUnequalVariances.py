# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CompareMeansPairwiseUnequalVariances.py
#
# Quorum's sequence for this design (GetPairwiseTest with
# AssumeEqualVariances(false)): the Games-Howell test for every pair of
# sections. No checks run first. SciPy has no Games-Howell function, so it
# is written here from the formula (Games and Howell, 1976): for each pair,
# Welch's standard error sqrt(s1^2/n1 + s2^2/n2) and Welch-Satterthwaite df;
# t = difference / standard error; the p value is the studentized range
# distribution's upper tail at q = |t| sqrt(2), with k = 3 groups and the
# pair's Welch df (SciPy's studentized_range). Quorum reports t and the
# Welch df, not q. Quorum takes the sections in the order they first appear
# in the data (Small, Medium, Large) and reports each difference as the
# first section's mean minus the second's. Each number is printed rounded,
# as in Quorum's summary, and in full.
#
# R's ptukey and SciPy's studentized_range compute the distribution by
# numerical integration with different algorithms. Their p values agree to
# about 1e-9 relative here (Small and Large: R 0.0085403380787, SciPy
# 0.0085403380847); the other numbers agree to about 1e-14.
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

print("\nGames-Howell test")
for first, second in combinations(groups, 2):
    a, b = scores[first], scores[second]
    va, vb = a.var(ddof=1) / len(a), b.var(ddof=1) / len(b)
    df = (va + vb) ** 2 / (va ** 2 / (len(a) - 1) + vb ** 2 / (len(b) - 1))
    difference = a.mean() - b.mean()
    t = difference / np.sqrt(va + vb)
    p = stats.studentized_range.sf(abs(t) * np.sqrt(2), len(groups), df)
    print(f"  {first} and {second}: difference = {difference:.2f}, t({df:.2f}) = {t:.2f}, p {p3(p)}")
    print(f"      difference = {full(difference)}  t = {full(t)}  df = {full(df)}  q = {full(abs(t) * np.sqrt(2))}  p = {full(p)}")
