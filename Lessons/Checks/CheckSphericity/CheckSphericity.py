# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CheckSphericity.py
#
# Quorum runs one step for this design: Mauchly's test of sphericity for the
# repeated input week (4 weeks, 25 people), with the Greenhouse-Geisser and
# Huynh-Feldt epsilons. NumPy and SciPy have no Mauchly's test, so it and the
# epsilons are written out from their formulas (Mauchly, 1940; Greenhouse &
# Geisser, 1959; Huynh & Feldt, 1976), on orthonormal contrasts of the weeks.
# Each number is printed rounded, as in Quorum's summary, and in full.
import csv
import numpy as np
from scipy import stats

with open("RecallOverWeeks.csv", newline="") as f:
    rows = list(csv.DictReader(f))
people = sorted({r["person"] for r in rows})
weeks = sorted({r["week"] for r in rows})               # Week1 .. Week4
value = {(r["person"], r["week"]): float(r["recall"]) for r in rows}
Y = np.array([[value[(person, week)] for week in weeks] for person in people])
full = lambda x: repr(float(x))

n, k = Y.shape
d = k - 1
print("Data:", n, "people,", k, "weeks")
for j, week in enumerate(weeks):
    print(f"  {week}: M = {Y[:, j].mean():.2f}, SD = {Y[:, j].std(ddof=1):.2f}")

print("\nMauchly's test of sphericity, week")
# Orthonormal contrasts: an orthonormal basis orthogonal to the constant vector.
q, _ = np.linalg.qr(np.column_stack([np.ones(k), np.arange(k) - (k - 1) / 2, np.eye(k)[:, :k - 2]]))
C = q[:, 1:k]
S = C.T @ np.cov(Y, rowvar=False, ddof=1) @ C
W = np.linalg.det(S) / (np.trace(S) / d) ** d
chi = -(n - 1 - (2 * d**2 + d + 2) / (6 * d)) * np.log(W)
df = d * (d + 1) // 2 - 1
# p with the second-order term of the chi-squared approximation (Anderson,
# 1958, section 10.7), as Quorum uses; the first-order p alone,
# stats.chi2.sf(chi, df), is 2.45e-18 here. R's mauchly.test gives 3.0189e-18,
# since it has 3p (p = 4 columns) where this has 3d in omega (see the R script).
nu = n - 1
rho = 1 - (2 * d**2 + d + 2) / (6 * d * nu)
omega = (d + 2) * (d - 1) * (d - 2) * (2 * d**3 + 6 * d**2 + 3 * d + 2) / (288 * d**2 * nu**2 * rho**2)
p = stats.chi2.sf(chi, df) + omega * (stats.chi2.sf(chi, df + 4) - stats.chi2.sf(chi, df))
gg = np.trace(S) ** 2 / (d * np.sum(S * S))
hf = (n * d * gg - 2) / (d * (n - 1 - d * gg))          # one group, so no Lecoutre term
print(f"  W = {W:.2f}, chi-squared({df}) = {chi:.2f}, p = {p:.3g}; "
      f"Greenhouse-Geisser epsilon = {gg:.2f}, Huynh-Feldt epsilon = {hf:.2f}")
print("  W =", full(W))
print("  chi-squared =", full(chi))
print("  p =", full(p))
print("  Greenhouse-Geisser epsilon =", full(gg))
print("  Huynh-Feldt epsilon =", full(hf))
