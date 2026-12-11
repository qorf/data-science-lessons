# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CheckEqualCovariances.py
#
# Quorum runs one step for this design: Box's M test that the covariance
# matrices of reading, writing and speaking are equal across the three
# programs. NumPy and SciPy have no Box's M, so M and its chi-squared
# approximation (Box, 1949) are written out from the formula.
# Each number is printed rounded, as in Quorum's summary, and in full.
import csv
import numpy as np
from scipy import stats

with open("ThreeOutcomes.csv", newline="") as f:
    rows = list(csv.DictReader(f))
outputs = ["reading", "writing", "speaking"]
groups = sorted({r["program"] for r in rows})           # Classroom, Immersion, Online
data = {g: np.array([[float(r[o]) for o in outputs] for r in rows if r["program"] == g]) for g in groups}
full = lambda x: repr(float(x))

k, p, N = len(groups), len(outputs), len(rows)
print("Data: N =", N)
for g in groups:
    print(f"  {g}: n = {len(data[g])}")
sizes = np.array([len(data[g]) for g in groups])
covariances = [np.cov(data[g], rowvar=False, ddof=1) for g in groups]
pooled = sum((n - 1) * s for n, s in zip(sizes, covariances)) / (N - k)

# M = (N - k) ln|S pooled| - sum over groups of (n_i - 1) ln|S_i|
M = (N - k) * np.linalg.slogdet(pooled)[1] - sum((n - 1) * np.linalg.slogdet(s)[1] for n, s in zip(sizes, covariances))
# Box's correction: chi-squared = M (1 - c), df = p (p + 1) (k - 1) / 2
c1 = (2 * p**2 + 3 * p - 1) / (6 * (p + 1) * (k - 1)) * (np.sum(1 / (sizes - 1)) - 1 / (N - k))
chi = M * (1 - c1)
df = p * (p + 1) * (k - 1) // 2
pv = stats.chi2.sf(chi, df)

print("\nBox's M test of equal covariance matrices across program")
print(f"  M = {M:.2f}, chi-squared({df}) = {chi:.2f}, p = {pv:.3f}")
print("  M =", full(M))
print("  chi-squared =", full(chi))
print("  p =", full(pv))
