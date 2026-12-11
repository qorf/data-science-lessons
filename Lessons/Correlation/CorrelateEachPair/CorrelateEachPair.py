# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CorrelateEachPair.py
#
# Quorum's sequence for this design (four numerical outputs and no input):
# the mean and standard deviation of each variable, then Pearson's
# correlation for each pair, in the order the outputs were added, each with a
# t test on n - 2 degrees of freedom and a 95% confidence interval by Fisher's
# z, tanh(atanh(r) +/- 1.96 / sqrt(n - 3)). No checks run before the test,
# and the p values are not corrected for the number of pairs. Each number is
# printed rounded, as in Quorum's summary, and in full.
import csv
import numpy as np
from scipy import stats

variables = ["hours", "sleep", "practiceTests", "exam"]
with open("StudyHabits.csv", newline="") as f:
    rows = list(csv.DictReader(f))
columns = {v: np.array([float(r[v]) for r in rows]) for v in variables}
full = lambda x: repr(float(x))
n = len(rows)

print("Data: N =", n)
for v, x in columns.items():
    print(f"  {v}: M = {x.mean():.2f}, SD = {x.std(ddof=1):.2f}, n = {len(x)}   (M = {full(x.mean())}, SD = {full(x.std(ddof=1))})")

print("\nPearson correlation, each pair")
for i in range(3):
    for j in range(i + 1, 4):
        result = stats.pearsonr(columns[variables[i]], columns[variables[j]])
        low, high = result.confidence_interval(0.95)      # Fisher's z
        r = result.statistic
        t = r * np.sqrt((n - 2) / (1 - r * r))
        print(f"  {variables[i]} and {variables[j]}: r({n - 2}) = {r:.2f}, p = {result.pvalue:.3f}, 95% CI [{low:.2f}, {high:.2f}]")
        print("    r =", full(r), " t =", full(t), " p =", full(result.pvalue))
        print("    95% CI =", full(low), "to", full(high))
