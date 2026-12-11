# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CheckEqualVariances.py
#
# Quorum runs one step for this design: the Brown-Forsythe test of equal variances (Levene's test centered on
# each group's median), of score across the three
# sections: a one-way ANOVA on each score's absolute distance from its
# group's center.
# Each number is printed rounded, as in Quorum's summary, and in full.
import csv
import numpy as np
from scipy import stats

with open("UnevenSpread.csv", newline="") as f:
    rows = list(csv.DictReader(f))
groups = sorted({r["section"] for r in rows})           # Large, Medium, Small
scores = {g: np.array([float(r["score"]) for r in rows if r["section"] == g]) for g in groups}
full = lambda x: repr(float(x))

print("Data: N =", len(rows))
for g in groups:
    x = scores[g]
    print(f"  {g}: M = {x.mean():.2f}, SD = {x.std(ddof=1):.2f}, n = {len(x)}")

print("\nBrown-Forsythe test of equal variances (center: median)")
f_value, p = stats.levene(*[scores[g] for g in groups], center="median")
df1, df2 = len(groups) - 1, len(rows) - len(groups)
print(f"  F({df1}, {df2}) = {f_value:.2f}, p = {p:.3g}   (F = {full(f_value)}, p = {full(p)})")
