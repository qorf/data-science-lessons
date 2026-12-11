# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CompareMeansOfSeveralOutputsAcrossFactors.py
#
# Quorum's sequence for this design: Box's M test of equal covariance
# matrices across the six program:track cells, then a two-way MANOVA of
# reading, writing and speaking by program, track and their interaction,
# with Type II sums of squares and cross-products, reported by Pillai's trace.
# Each Type II hypothesis matrix is the growth in the residual SSCP when the
# term is dropped from the model with every term that doesn't contain it
# (the data are balanced, 10 per cell, so Types I, II and III agree here).
# SciPy has neither test, so both are written here from their formulas.
# Each number is printed rounded, as in Quorum's summary, and in full.
import csv
import numpy as np
from scipy import stats

with open("ThreeOutcomes.csv", newline="") as f:
    rows = list(csv.DictReader(f))
outputs = ["reading", "writing", "speaking"]
Y = np.array([[float(r[o]) for o in outputs] for r in rows])
program = np.array([r["program"] for r in rows])
track = np.array([r["track"] for r in rows])
programs, tracks = sorted(set(program)), sorted(set(track))
cells = [(a, b) for a in programs for b in tracks]
full = lambda x: repr(float(x))
apa_p = lambda p: "< .001" if p < 0.001 else f"= {p:.3f}"

print("Data: N =", len(rows))
for j, o in enumerate(outputs):
    for a, b in cells:
        x = Y[(program == a) & (track == b), j]
        print(f"  {o} ({a}, {b}): M = {x.mean():.2f}, SD = {x.std(ddof=1):.2f}, n = {len(x)}")

# Box's M: M = (N - g) ln|S pooled| - sum (n_i - 1) ln|S_i|, with Box's
# chi-squared approximation M (1 - c).
print("\nBox's M test of equal covariance matrices across program:track")
N, p = Y.shape
k = len(cells)
members = [(program == a) & (track == b) for a, b in cells]
sizes = np.array([np.sum(w) for w in members])
covs = [np.cov(Y[w], rowvar=False) for w in members]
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

# Design columns (treatment coding; the SSCP of the residuals doesn't depend on the coding).
one = np.ones((N, 1))
P = np.column_stack([(program == a).astype(float) for a in programs[1:]])
T = np.column_stack([(track == b).astype(float) for b in tracks[1:]])
PT = np.column_stack([P[:, i] * T[:, j] for i in range(P.shape[1]) for j in range(T.shape[1])])

def sscp(X):
    """Residual sums of squares and cross-products of Y regressed on X by least squares."""
    B = np.linalg.lstsq(X, Y, rcond=None)[0]
    R = Y - X @ B
    return R.T @ R

# Pillai's trace V = trace(H (H + E)^-1), with the usual F approximation:
# s = min(p, q), m = (|p - q| - 1) / 2, n = (v - p - 1) / 2,
# F = (2n + s + 1) / (2m + s + 1) x V / (s - V) on s(2m + s + 1), s(2n + s + 1) df.
def pillai(label, H, E, q, v):
    V = np.trace(H @ np.linalg.inv(H + E))
    s, m, n = min(p, q), (abs(p - q) - 1) / 2, (v - p - 1) / 2
    df1, df2 = s * (2 * m + s + 1), s * (2 * n + s + 1)
    F = df2 / df1 * V / (s - V)
    pv = stats.f.sf(F, df1, df2)
    print(f"  {label}: V = {V:.2f}, F({df1:g}, {df2:g}) = {F:.2f}, p {apa_p(pv)}")
    print("    V =", full(V))
    print("    F =", full(F))
    print("    p =", full(pv))

print("\nTwo-way MANOVA, Type II, Pillai's trace")
E = sscp(np.hstack([one, P, T, PT]))
v = N - k
additive = sscp(np.hstack([one, P, T]))
pillai("program", sscp(np.hstack([one, T])) - additive, E, len(programs) - 1, v)
pillai("track", sscp(np.hstack([one, P])) - additive, E, len(tracks) - 1, v)
pillai("program x track", additive - E, E, (len(programs) - 1) * (len(tracks) - 1), v)
