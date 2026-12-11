# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CompareTwoMeans.py
#
# Quorum's sequence for this design: a Shapiro-Wilk test for each group, the
# Brown-Forsythe test of equal variances (Levene's test centered on the
# median), then Welch's t-test with Cohen's d (pooled standard deviation).
# Each number is printed rounded, as in Quorum's summary, and in full.
import csv
import numpy as np
from scipy import stats

with open("TutoringScores.csv", newline="") as f:
    rows = list(csv.DictReader(f))
groups = sorted({r["tutoring"] for r in rows})           # Tutored, Untutored
scores = {g: np.array([float(r["score"]) for r in rows if r["tutoring"] == g]) for g in groups}
a, b = scores[groups[0]], scores[groups[1]]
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
f_value, p = stats.levene(a, b, center="median")
df1, df2 = len(groups) - 1, len(a) + len(b) - len(groups)
print(f"  F({df1}, {df2}) = {f_value:.2f}, p = {p:.3f}   (F = {full(f_value)}, p = {full(p)})")

print(f"\nWelch's t-test ({groups[0]} minus {groups[1]})")
t = stats.ttest_ind(a, b, equal_var=False)
low, high = t.confidence_interval(0.95)
difference = a.mean() - b.mean()
pooled = np.sqrt(((len(a) - 1) * a.var(ddof=1) + (len(b) - 1) * b.var(ddof=1)) / (len(a) + len(b) - 2))
d = difference / pooled
print(f"  t({t.df:.2f}) = {t.statistic:.2f}, p = {t.pvalue:.3g}, mean difference = {difference:.2f}, "
      f"95% CI [{low:.2f}, {high:.2f}], d = {d:.2f}")
print("  t =", full(t.statistic))
print("  df =", full(t.df))
print("  p =", full(t.pvalue))
print("  mean difference =", full(difference))
print("  95% CI =", full(low), "to", full(high))
print("  d =", full(d))
