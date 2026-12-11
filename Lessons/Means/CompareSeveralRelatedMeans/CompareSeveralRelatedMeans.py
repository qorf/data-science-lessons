# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CompareSeveralRelatedMeans.py
#
# Quorum's sequence for this design: a Shapiro-Wilk test for each week, then
# the one-way repeated measures ANOVA. Mauchly's test of sphericity decides
# whether the degrees of freedom and p are corrected with the
# Greenhouse-Geisser epsilon (here they are). The effect size is generalized
# eta squared (Olejnik and Algina, 2003): SS(week) / (SS(week) + SS(people) +
# SS(error)). MSE = SS(error) / the uncorrected error df. Then Tukey's HSD for
# every pair of weeks, with that MSE, t = difference / sqrt(2 MSE / n), and p
# from the studentized range with 4 means and the corrected df (error df x
# epsilon), as Quorum computes it (the lesson's review notes explain this
# choice). Each pair is the first week minus the second.
# Each number is printed rounded, as in Quorum's summary, and in full.
#
# SciPy has no repeated measures ANOVA or Mauchly's test, so both are written
# out below from their formulas: the sums of squares of the subjects x weeks
# table; Mauchly's (1940) W on the covariance S of p = k - 1 orthonormal
# contrasts, W = det(S) / (trace(S) / p)^p, with p from the chi-squared
# approximation with its second-order term (as in Anderson's An Introduction
# to Multivariate Statistical Analysis); epsilon = trace(S)^2 / (p trace(S^2))
# (Greenhouse and Geisser, 1959).
#
# Known differences:
# - Mauchly's p here, 3.0050e-18, is Quorum's too (the listener program in the
#   lesson prints 3.0050277356082825e-18); base R's mauchly.test gives
#   3.0189e-18 because its second-order term is 122/119 times this one (see
#   CompareSeveralRelatedMeans.R).
# - Tukey p-values: R's ptukey and SciPy's studentized_range differ by up to
#   about 3e-6 relative for the smallest p here (7.3e-08); Quorum's is within
#   1.5e-7 of SciPy's. See ../CompareSeveralMeans, where an independent
#   integration sided with SciPy.
import csv
import numpy as np
from scipy import stats

with open("RecallOverWeeks.csv", newline="") as f:
    rows = list(csv.DictReader(f))
weeks = sorted({r["week"] for r in rows})                        # Week1 ... Week4
people = list(dict.fromkeys(r["person"] for r in rows))
value = {(r["person"], r["week"]): float(r["recall"]) for r in rows}
y = np.array([[value[(p, w)] for w in weeks] for p in people])
n, k = y.shape
full = lambda x: repr(float(x))
apa_p = lambda p: "p < .001" if p < 0.001 else f"p = {p:.3f}"

print("Data: N =", n, "subjects")
for j, w in enumerate(weeks):
    print(f"  {w}: M = {y[:, j].mean():.2f}, SD = {y[:, j].std(ddof=1):.2f}, n = {n}")

print("\nShapiro-Wilk test of normality, each week")
for j, w in enumerate(weeks):
    sw, p = stats.shapiro(y[:, j])
    print(f"  {w}: W = {sw:.2f}, p = {p:.3f}   (W = {full(sw)}, p = {full(p)})")


def orthonormal_contrasts(k):
    """k - 1 orthonormal columns, each orthogonal to the column of ones."""
    q, _ = np.linalg.qr(np.column_stack([np.ones(k), np.eye(k)[:, :k - 1]]))
    return q[:, 1:]


def mauchly(s, df):
    """Mauchly's W for a p x p contrast covariance s with df degrees of freedom,
    and its p from the chi-squared approximation with the second-order term."""
    p = s.shape[0]
    w = np.linalg.det(s) / (np.trace(s) / p) ** p
    rho = 1 - (2 * p * p + p + 2) / (6 * p * df)
    z = -df * rho * np.log(w)
    f = p * (p + 1) / 2 - 1
    omega2 = (p + 2) * (p - 1) * (p - 2) * (2 * p ** 3 + 6 * p * p + 3 * p + 2) / (288 * (df * p * rho) ** 2)
    tail = stats.chi2.sf(z, f) + omega2 * (stats.chi2.sf(z, f + 4) - stats.chi2.sf(z, f))
    return w, tail


print("\nMauchly's test of sphericity")
s = np.cov(y @ orthonormal_contrasts(k), rowvar=False)
w, p_mauchly = mauchly(s, n - 1)
epsilon = np.trace(s) ** 2 / ((k - 1) * np.trace(s @ s))
print(f"  W = {w:.2f}, p = {p_mauchly:.3g}, Greenhouse-Geisser epsilon = {epsilon:.2f}")
print("  W =", full(w))
print("  p =", full(p_mauchly))
print("  epsilon =", full(epsilon))

print("\nRepeated measures ANOVA")
grand = y.mean()
ss_week = n * ((y.mean(axis=0) - grand) ** 2).sum()
ss_people = k * ((y.mean(axis=1) - grand) ** 2).sum()
ss_error = ((y - grand) ** 2).sum() - ss_week - ss_people
df1, df2 = k - 1, (n - 1) * (k - 1)
mse = ss_error / df2
f_value = (ss_week / df1) / mse
p = stats.f.sf(f_value, df1, df2)
p_gg = stats.f.sf(f_value, df1 * epsilon, df2 * epsilon)
generalized = ss_week / (ss_week + ss_people + ss_error)
print(f"  F({df1 * epsilon:.2f}, {df2 * epsilon:.2f}) = {f_value:.2f}, MSE = {mse:.2f}, {apa_p(p_gg)}, "
      f"generalized eta squared = {generalized:.2f}")
print("  F =", full(f_value))
print("  corrected df =", full(df1 * epsilon), "and", full(df2 * epsilon))
print("  MSE =", full(mse))
print("  p corrected =", full(p_gg), ", uncorrected =", full(p))
print("  generalized eta squared =", full(generalized))

print("\nTukey's HSD (first minus second), MSE as above, df = error df x epsilon")
df_tukey = df2 * epsilon
for i in range(k - 1):
    for j in range(i + 1, k):
        difference = y[:, i].mean() - y[:, j].mean()
        t = difference / np.sqrt(2 * mse / n)
        pt = stats.studentized_range.sf(np.sqrt(2) * abs(t), k, df_tukey)
        print(f"  {weeks[i]} and {weeks[j]}: difference = {difference:.2f}, t({df_tukey:.2f}) = {t:.2f}, {apa_p(pt)}   "
              f"(difference = {full(difference)}, t = {full(t)}, p = {full(pt)})")
