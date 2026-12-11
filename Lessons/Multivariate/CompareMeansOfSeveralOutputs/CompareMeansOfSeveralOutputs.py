# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CompareMeansOfSeveralOutputs.py
#
# Quorum's sequence for this design: Box's M test of equal covariance
# matrices across the groups of program, then a one-way MANOVA of reading,
# writing and speaking by program, reported by Pillai's trace (Quorum's default
# of the four multivariate statistics).
# SciPy has neither test, so both are written here from their formulas.
# Each number is printed rounded, as in Quorum's summary, and in full.
import csv
import numpy as np
from scipy import stats

with open("ThreeOutcomes.csv", newline="") as f:
    rows = list(csv.DictReader(f))
outputs = ["reading", "writing", "speaking"]
groups = sorted({r["program"] for r in rows})               # Classroom, Immersion, Online
Y = np.array([[float(r[o]) for o in outputs] for r in rows])
program = np.array([r["program"] for r in rows])
full = lambda x: repr(float(x))
apa_p = lambda p: "< .001" if p < 0.001 else f"= {p:.3f}"

print("Data: N =", len(rows))
for j, o in enumerate(outputs):
    for g in groups:
        x = Y[program == g, j]
        print(f"  {o} ({g}): M = {x.mean():.2f}, SD = {x.std(ddof=1):.2f}, n = {len(x)}")

# Box's M: M = (N - g) ln|S pooled| - sum (n_i - 1) ln|S_i|, with Box's
# chi-squared approximation M (1 - c).
print("\nBox's M test of equal covariance matrices across program")
N, p = Y.shape
k = len(groups)
sizes = np.array([np.sum(program == g) for g in groups])
covs = [np.cov(Y[program == g], rowvar=False) for g in groups]
pooled = sum((n - 1) * S for S, n in zip(covs, sizes)) / (N - k)
M = (N - k) * np.log(np.linalg.det(pooled)) - sum((n - 1) * np.log(np.linalg.det(S)) for S, n in zip(covs, sizes))
c1 = (np.sum(1 / (sizes - 1)) - 1 / (N - k)) * (2 * p**2 + 3 * p - 1) / (6 * (p + 1) * (k - 1))
chi = M * (1 - c1)
df = p * (p + 1) * (k - 1) // 2
pchi = stats.chi2.sf(chi, df)
print(f"  M = {M:.2f}, chi-squared({df}) = {chi:.2f}, p {apa_p(pchi)}")
print("  M =", full(M))
print("  chi-squared =", full(chi))
print("  p =", full(pchi))

# Pillai's trace V = trace(H (H + E)^-1), with the usual F approximation:
# s = min(p, q), m = (|p - q| - 1) / 2, n = (v - p - 1) / 2,
# F = (2n + s + 1) / (2m + s + 1) x V / (s - V) on s(2m + s + 1), s(2n + s + 1) df.
print("\nOne-way MANOVA by program, Pillai's trace")
grand = Y.mean(axis=0)
H = sum(np.sum(program == g) * np.outer(Y[program == g].mean(axis=0) - grand, Y[program == g].mean(axis=0) - grand) for g in groups)
E = sum((Y[program == g] - Y[program == g].mean(axis=0)).T @ (Y[program == g] - Y[program == g].mean(axis=0)) for g in groups)
q, v = k - 1, N - k
V = np.trace(H @ np.linalg.inv(H + E))
s, m, n = min(p, q), (abs(p - q) - 1) / 2, (v - p - 1) / 2
df1, df2 = s * (2 * m + s + 1), s * (2 * n + s + 1)
F = df2 / df1 * V / (s - V)
pf = stats.f.sf(F, df1, df2)
print(f"  V = {V:.2f}, F({df1:g}, {df2:g}) = {F:.2f}, p {apa_p(pf)}")
print("  V =", full(V))
print("  F =", full(F))
print("  p =", full(pf))
