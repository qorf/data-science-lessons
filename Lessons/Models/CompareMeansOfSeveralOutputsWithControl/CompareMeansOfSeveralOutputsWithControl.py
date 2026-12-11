# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CompareMeansOfSeveralOutputsWithControl.py
#
# Quorum's sequence for this design: the multivariate homogeneity of
# regression slopes check (the program x pretest interaction in
# (posttest, confidence) ~ program * pretest), then the MANCOVA
# (posttest, confidence) ~ program + pretest with Type II sums of squares
# and cross-products, each reported by Pillai's trace. Each Type II hypothesis
# matrix is the growth in the residual SSCP when the term is dropped from the
# model with every term that doesn't contain it. SciPy has no MANCOVA, so the
# test is written here from its formulas.
# Each number is printed rounded, as in Quorum's summary, and in full.
# Standard's posttest mean (52.415) and Mentoring's and Standard's confidence
# means (50.735, 45.855) are exactly halfway between two-decimal values, so
# the last shown digit depends on the floating-point sum and the rounding
# rule (Quorum shows 52.42, 50.74 and 45.86).
import csv
import numpy as np
from scipy import stats

with open("PretestPosttest.csv", newline="") as f:
    rows = list(csv.DictReader(f))
outputs = ["posttest", "confidence"]
Y = np.array([[float(r[o]) for o in outputs] for r in rows])
program = np.array([r["program"] for r in rows])
pretest = np.array([float(r["pretest"]) for r in rows])
groups = sorted(set(program))                             # Mentoring, Standard, Workshop
N, p = Y.shape
k = len(groups)
full = lambda x: repr(float(x))
apa_p = lambda p: "< .001" if p < 0.001 else f"= {p:.3f}"

print("Data: N =", N)
for j, o in enumerate(outputs):
    for g in groups:
        x = Y[program == g, j]
        print(f"  {o} ({g}): M = {x.mean():.2f}, SD = {x.std(ddof=1):.2f}, n = {len(x)}")

def sscp(X):
    """Residual sums of squares and cross-products of Y regressed on X by least squares, and the residual df."""
    B = np.linalg.lstsq(X, Y, rcond=None)[0]
    R = Y - X @ B
    return R.T @ R, N - np.linalg.matrix_rank(X)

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

one = np.ones((N, 1))
G = np.column_stack([(program == g).astype(float) for g in groups[1:]])
x = pretest[:, None]
E_additive, v_additive = sscp(np.hstack([one, G, x]))

print("\nHomogeneity of regression slopes, Pillai's trace")
E_interaction, v_interaction = sscp(np.hstack([one, G, x, G * x]))
pillai("pretest x program", E_additive - E_interaction, E_interaction, k - 1, v_interaction)

print("\nMANCOVA, Type II, Pillai's trace")
pillai("pretest", sscp(np.hstack([one, G]))[0] - E_additive, E_additive, 1, v_additive)
pillai("program", sscp(np.hstack([one, x]))[0] - E_additive, E_additive, k - 1, v_additive)
