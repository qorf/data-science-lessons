# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy, SciPy and statsmodels (pip install numpy scipy statsmodels). Run
# from this folder:
#     python3 PrincipalComponentAnalysis.py
#
# Quorum's sequence for this design: each item's mean and standard deviation,
# Bartlett's test of sphericity, the Kaiser-Meyer-Olkin measure of sampling
# adequacy, a principal component analysis of the correlation matrix, then an
# orthogonal varimax rotation of the loadings. Bartlett's test and the KMO
# measure are written from their formulas:
#   Bartlett: chi-squared = -(n - 1 - (2p + 5) / 6) ln |R|, df = p (p - 1) / 2
#   KMO: sum of squared correlations / (that sum + sum of squared partial
#        correlations), over every pair of different items; the partial
#        correlations come from the inverse of R.
# Quorum keeps every component (all eight), not only those with eigenvalues
# above 1, and rotates all eight. Its summary does not print the rotated
# loadings, so the rotation below (statsmodels' rotate_factors) has no Quorum
# numbers to compare with; it is here to follow the same steps. It matches the R
# script to about 1e-7 (relative), not further: near its best the varimax
# criterion is very flat, so each program's stopping rule decides the last
# digits. With all eight components each item's communality is 1, so
# Kaiser normalization would change nothing. The tolerance is set much smaller
# than the default so the criterion settles. The rotated components are put in
# order of their sums of squared loadings, with signs that make each column sum
# positive, since a rotation's columns have no set order or sign. Each number
# is printed rounded, as in Quorum's summary, and in full.
import csv
import numpy as np
from scipy import stats
from statsmodels.multivariate.factor_rotation import rotate_factors

with open("SurveyItems.csv", newline="") as f:
    rows = list(csv.DictReader(f))
names = [f"item{i}" for i in range(1, 9)]
items = np.array([[float(r[name]) for name in names] for r in rows])
n, p = items.shape
full = lambda v: repr(float(v))
pvalue = lambda p: "p < .001" if p < 0.001 else f"p = {p:.3f}"   # as Quorum shows p

print("Data: N =", n)
for i, name in enumerate(names):
    x = items[:, i]
    print(f"  {name}: M = {x.mean():.2f}, SD = {x.std(ddof=1):.2f}, n = {len(x)}   (M = {full(x.mean())}, SD = {full(x.std(ddof=1))})")

R = np.corrcoef(items, rowvar=False)

print("\nBartlett's test of sphericity")
chi = -(n - 1 - (2 * p + 5) / 6) * np.log(np.linalg.det(R))
df = p * (p - 1) // 2
pv = stats.chi2.sf(chi, df)
print(f"  chi-squared({df}) = {chi:.2f}, {pvalue(pv)}   (chi-squared = {full(chi)}, p = {full(pv)})")

print("\nKaiser-Meyer-Olkin measure of sampling adequacy")
inverse = np.linalg.inv(R)
partial = -inverse / np.sqrt(np.outer(np.diag(inverse), np.diag(inverse)))
off = ~np.eye(p, dtype=bool)
kmo = np.sum(R[off] ** 2) / (np.sum(R[off] ** 2) + np.sum(partial[off] ** 2))
print(f"  KMO = {kmo:.2f}   (KMO = {full(kmo)})")

print("\nPrincipal component analysis (correlation matrix)")
values, vectors = np.linalg.eigh(R)
order = np.argsort(values)[::-1]
values, vectors = values[order], vectors[:, order]
share = values / p
print("  components with eigenvalue above 1:", int(np.sum(values > 1)), "; Quorum keeps all", p)
for i in range(p):
    print(f"  component {i + 1}: eigenvalue = {values[i]:.2f} ({100 * share[i]:.1f}% of the variance)   "
          f"(eigenvalue = {full(values[i])}, share = {full(share[i])})")

print(f"\nOrthogonal varimax rotation of all {p} components (not printed by Quorum's summary)")
loadings = vectors * np.sqrt(values)
rotated, _ = rotate_factors(loadings, "varimax", tol=1e-14, max_tries=100000)
rotated = rotated[:, np.argsort(-(rotated**2).sum(axis=0))]
rotated = rotated * np.sign(rotated.sum(axis=0))
print("        " + " ".join(f"{'RC' + str(j + 1):>6}" for j in range(p)))
for i, name in enumerate(names):
    print(f"  {name:<6}" + " ".join(f"{v:6.2f}" for v in rotated[i]))
print("  sums of squared loadings:", " ".join(full(v) for v in (rotated**2).sum(axis=0)))
