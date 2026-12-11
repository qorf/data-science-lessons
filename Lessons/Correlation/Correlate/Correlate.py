# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 Correlate.py
#
# Quorum's sequence for this design (one numerical input, one numerical
# output): the mean and standard deviation of each variable, then Pearson's
# correlation with a t test on n - 2 degrees of freedom and a 95% confidence
# interval by Fisher's z, tanh(atanh(r) +/- 1.96 / sqrt(n - 3)). No checks run
# before the test. Each number is printed rounded, as in Quorum's summary,
# and in full.
import csv
import numpy as np
from scipy import stats

with open("StudyHabits.csv", newline="") as f:
    rows = list(csv.DictReader(f))
columns = {v: np.array([float(r[v]) for r in rows]) for v in ("hours", "exam")}
full = lambda x: repr(float(x))

print("Data: N =", len(rows))
for v, x in columns.items():
    print(f"  {v}: M = {x.mean():.2f}, SD = {x.std(ddof=1):.2f}, n = {len(x)}   (M = {full(x.mean())}, SD = {full(x.std(ddof=1))})")

print("\nPearson correlation, exam and hours")
result = stats.pearsonr(columns["hours"], columns["exam"])
low, high = result.confidence_interval(0.95)      # Fisher's z
n = len(rows)
r = result.statistic
t = r * np.sqrt((n - 2) / (1 - r * r))
print(f"  r({n - 2}) = {r:.2f}, p = {result.pvalue:.3g}, 95% CI [{low:.2f}, {high:.2f}]")
print("  r =", full(r))
print("  t =", full(t))
print("  p =", full(result.pvalue))
print("  95% CI =", full(low), "to", full(high))
