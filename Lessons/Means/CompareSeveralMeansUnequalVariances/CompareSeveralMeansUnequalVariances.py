# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CompareSeveralMeansUnequalVariances.py
#
# Quorum's sequence for this design (AssumeEqualVariances(false)): a
# Shapiro-Wilk test for each group, the Brown-Forsythe test of equal variances
# (Levene's test centered on the median), then Welch's ANOVA with omega
# squared, then the Games-Howell test for every pair. Quorum lists the pairs
# in the order the groups first appear in the data (Small, Medium, Large),
# each as the first minus the second; it prints t and the difference as
# absolute values.
# Welch's ANOVA (Welch, 1951) and Games-Howell are written out from their
# formulas below. Omega squared is the estimate Quorum computes from Welch's
# F: df1 (F - 1) / (df1 (F - 1) + N).
# Each number is printed rounded, as in Quorum's summary, and in full.
#
# Known difference: Games-Howell p-values from R's ptukey and SciPy's
# studentized_range agree here to about 1e-9 relative; at smaller p they can
# differ more (about 3e-7 at p = .0003); see
# CompareSeveralMeans.py, where an independent integration sided with SciPy.
import csv
import numpy as np
from scipy import stats

with open("UnevenSpread.csv", newline="") as f:
    rows = list(csv.DictReader(f))
groups = sorted({r["section"] for r in rows})                    # alphabetical, for the descriptives
order = list(dict.fromkeys(r["section"] for r in rows))         # first appearance, for the pairs
scores = {g: np.array([float(r["score"]) for r in rows if r["section"] == g]) for g in groups}
full = lambda x: repr(float(x))

print("Data: N =", len(rows))
for g in groups:
    x = scores[g]
    print(f"  {g}: M = {x.mean():.2f}, SD = {x.std(ddof=1):.2f}, n = {len(x)}")

print("\nShapiro-Wilk test of normality, each group")
for g in groups:
    w, p = stats.shapiro(scores[g])
    print(f"  {g}: W = {w:.2f}, p = {p:.3f}   (W = {full(w)}, p = {full(p)})")

print("\nBrown-Forsythe test of equal variances (Levene's test, median center)")
f_value, p = stats.levene(*[scores[g] for g in groups], center="median")
k, n = len(groups), len(rows)
print(f"  F({k - 1}, {n - k}) = {f_value:.2f}, p = {p:.3g}   (F = {full(f_value)}, p = {full(p)})")

print("\nWelch's ANOVA")
means = np.array([scores[g].mean() for g in groups])
sizes = np.array([len(scores[g]) for g in groups])
variances = np.array([scores[g].var(ddof=1) for g in groups])
weights = sizes / variances
weighted_mean = (weights * means).sum() / weights.sum()
spread = ((1 - weights / weights.sum()) ** 2 / (sizes - 1)).sum()
df1 = k - 1
df2 = (k * k - 1) / (3 * spread)
f_value = ((weights * (means - weighted_mean) ** 2).sum() / df1) / (1 + 2 * (k - 2) * spread / (k * k - 1))
p = stats.f.sf(f_value, df1, df2)
omega = df1 * (f_value - 1) / (df1 * (f_value - 1) + n)
print(f"  F({df1}, {df2:.2f}) = {f_value:.2f}, p = {p:.3f}, omega squared = {omega:.2f}")
print("  F =", full(f_value))
print("  df2 =", full(df2))
print("  p =", full(p))
print("  omega squared =", full(omega))

print("\nGames-Howell test (first minus second)")
for i in range(k - 1):
    for j in range(i + 1, k):
        a, b = scores[order[i]], scores[order[j]]
        difference = a.mean() - b.mean()
        va, vb = a.var(ddof=1) / len(a), b.var(ddof=1) / len(b)
        t = difference / np.sqrt(va + vb)
        df = (va + vb) ** 2 / (va ** 2 / (len(a) - 1) + vb ** 2 / (len(b) - 1))
        p = stats.studentized_range.sf(np.sqrt(2) * abs(t), k, df)
        print(f"  {order[i]} and {order[j]}: difference = {difference:.2f}, t({df:.2f}) = {t:.2f}, p = {p:.3f}   "
              f"(difference = {full(difference)}, t = {full(t)}, df = {full(df)}, p = {full(p)})")
