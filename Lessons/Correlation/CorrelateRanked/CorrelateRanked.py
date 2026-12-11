# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CorrelateRanked.py
#
# Quorum's sequence for this design (a ranked input and a numerical output):
# the median and interquartile range of each variable (quartiles by linear
# interpolation, NumPy's default and R's type 7), then Spearman's rank
# correlation: Pearson's r of the two columns' ranks (ties get their average
# rank), with a t test on n - 2 degrees of freedom (as scipy.stats.spearmanr)
# and a 95% confidence interval by Fisher's z with Bonett and Wright's (2000)
# standard error, tanh(atanh(rs) +/- 1.96 sqrt((1 + rs^2 / 2) / (n - 3))),
# written here from that formula. No checks run before the test. Each number
# is printed rounded, as in Quorum's summary, and in full.
import csv
import numpy as np
from scipy import stats

with open("SatisfactionRatings.csv", newline="") as f:
    rows = list(csv.DictReader(f))
columns = {v: np.array([float(r[v]) for r in rows]) for v in ("rating", "returns")}
full = lambda x: repr(float(x))
n = len(rows)

print("Data: N =", n)
for v, x in columns.items():
    low, high = np.percentile(x, [25, 75])
    print(f"  {v}: Mdn = {np.median(x):.2f}, IQR = {high - low:.2f}, n = {len(x)}   (Mdn = {full(np.median(x))}, IQR = {full(high - low)})")

print("\nSpearman rank correlation, returns and rating")
result = stats.spearmanr(columns["rating"], columns["returns"])
rs = result.statistic
se = np.sqrt((1 + rs ** 2 / 2) / (n - 3))       # Bonett and Wright (2000)
z = stats.norm.ppf(0.975)
low, high = np.tanh(np.arctanh(rs) - z * se), np.tanh(np.arctanh(rs) + z * se)
t = rs * np.sqrt((n - 2) / (1 - rs ** 2))
print(f"  rs({n - 2}) = {rs:.2f}, p = {result.pvalue:.3g}, 95% CI [{low:.2f}, {high:.2f}]")
print("  rs =", full(rs))
print("  t =", full(t))
print("  p =", full(result.pvalue))
print("  95% CI =", full(low), "to", full(high))
