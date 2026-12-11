# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CompareMixedMeans.py
#
# Quorum's sequence for this design: the mixed-design ANOVA, with group
# between people and session within them. Mauchly's test of sphericity (on
# the pooled within-group covariance of the session contrasts) decides
# whether session's degrees of freedom are corrected; here it is not
# significant, so Quorum's summary doesn't mention it and uses the
# uncorrected df. It is printed here as the step that made that choice.
# Session and group x session are tested against the session x person error,
# group against the people-within-groups error; MSE = error SS / error df;
# generalized eta squared (Olejnik and Algina, 2003) = SS(effect) /
# (SS(effect) + SS(people within groups) + SS(session x person error)). Then
# Tukey's HSD within each family: session's levels (session x person MSE,
# n = 30), group's levels (people-within-groups MSE, n = 45, df 28), and the
# six cells (session x person MSE and df for every pair, n = 15). Quorum lists
# levels in the order they first appear in the data, each pair as the first
# minus the second. It runs no normality or variance check for this design.
# SciPy has no mixed-design ANOVA or Mauchly's test, so both are written out
# below from their formulas (Mauchly's as in ../CompareSeveralRelatedMeans).
# Each number is printed rounded, as in Quorum's summary, and in full.
#
# Known difference: Tukey p-values below about 1e-6 are not reliable to many
# digits in R or SciPy, and Quorum prints them all as p < .001. Below about
# 1e-11 R's ptukey stops falling (about 7.3e-12 for several pairs whose t
# differs widely) and SciPy's studentized_range returns 0. For
# Coached.Session3 minus SelfTaught.Session3, Quorum gives
# 6.358136239725809e-12 (from the listener program in the lesson), SciPy
# 6.3427e-12 and R 1.3731e-11. Above .01, R and SciPy agree to about 1e-9;
# near 1e-4, to about 6e-8.
# See also ../CompareRelatedMeansAcrossFactors.
import csv
import numpy as np
from scipy import stats

with open("PracticeByGroup.csv", newline="") as f:
    rows = list(csv.DictReader(f))
sessions = sorted({r["session"] for r in rows})
groups = sorted({r["group"] for r in rows})
people = list(dict.fromkeys(r["person"] for r in rows))
value = {(r["person"], r["session"]): float(r["score"]) for r in rows}
group_of = {r["person"]: r["group"] for r in rows}
y = np.array([[value[(p, s)] for s in sessions] for p in people])
g = np.array([group_of[p] for p in people])
n, k = y.shape
a = len(groups)
full = lambda x: repr(float(x))
apa_p = lambda p: "p < .001" if p < 0.001 else f"p = {p:.3f}"

print("Data: N =", n, "subjects")
for h in groups:
    for j, s in enumerate(sessions):
        x = y[g == h, j]
        print(f"  {h}, {s}: M = {x.mean():.2f}, SD = {x.std(ddof=1):.2f}, n = {len(x)}")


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


print("\nMauchly's test of sphericity for session (pooled within groups)")
z = y @ orthonormal_contrasts(k)
for h in groups:
    z[g == h] -= z[g == h].mean(axis=0)
s = z.T @ z / (n - a)
w, p_mauchly = mauchly(s, n - a)
epsilon = np.trace(s) ** 2 / ((k - 1) * np.trace(s @ s))
print(f"  W = {w:.2f}, p = {p_mauchly:.3f}, Greenhouse-Geisser epsilon = {epsilon:.2f} (not significant: no correction)")
print("  W =", full(w), " p =", full(p_mauchly), " epsilon =", full(epsilon))

print("\nMixed-design ANOVA")
grand = y.mean()
size = np.array([(g == h).sum() for h in groups])
group_means = np.array([y[g == h].mean() for h in groups])
cell = np.array([y[g == h].mean(axis=0) for h in groups])
person_group_mean = np.array([group_means[groups.index(h)] for h in g])
ss_group = k * (size * (group_means - grand) ** 2).sum()
ss_between_error = k * ((y.mean(axis=1) - person_group_mean) ** 2).sum()
ss_session = n * ((y.mean(axis=0) - grand) ** 2).sum()
ss_cells = (size * ((cell - grand) ** 2).sum(axis=1)).sum()
ss_interaction = ss_cells - ss_group - ss_session
ss_within_error = ((y - grand) ** 2).sum() - ss_cells - ss_between_error
df_between, df_within = n - a, (n - a) * (k - 1)
mse_between = ss_between_error / df_between
mse_within = ss_within_error / df_within
effects = {"session": (ss_session, k - 1, mse_within, df_within),
           "group": (ss_group, a - 1, mse_between, df_between),
           "group x session": (ss_interaction, (a - 1) * (k - 1), mse_within, df_within)}
for name, (ss, df1, mse, df2) in effects.items():
    f_value = (ss / df1) / mse
    p = stats.f.sf(f_value, df1, df2)
    generalized = ss / (ss + ss_between_error + ss_within_error)
    print(f"  {name}: F({df1}, {df2}) = {f_value:.2f}, MSE = {mse:.2f}, {apa_p(p)}, generalized eta squared = {generalized:.2f}")
    print("    F =", full(f_value), " MSE =", full(mse), " p =", full(p), " generalized eta squared =", full(generalized))
    if name != "group":
        print("    Greenhouse-Geisser p (not used) =", full(stats.f.sf(f_value, df1 * epsilon, df2 * epsilon)))

print("\nTukey's HSD (first minus second)")


def tukey(means, order, size, mse, df):
    k = len(order)
    for i in range(k - 1):
        for j in range(i + 1, k):
            difference = means[order[i]] - means[order[j]]
            t = difference / np.sqrt(2 * mse / size)
            p = stats.studentized_range.sf(np.sqrt(2) * abs(t), k, df)
            print(f"  {order[i]} and {order[j]}: difference = {difference:.2f}, t({df}) = {t:.2f}, {apa_p(p)}   "
                  f"(difference = {full(difference)}, t = {full(t)}, p = {full(p)})")


tukey(dict(zip(sessions, y.mean(axis=0))), list(dict.fromkeys(r["session"] for r in rows)), n, mse_within, df_within)
tukey(dict(zip(groups, group_means)), list(dict.fromkeys(r["group"] for r in rows)), n // a * k, mse_between, df_between)
cells = {f"{h}.{s}": cell[i, j] for i, h in enumerate(groups) for j, s in enumerate(sessions)}
tukey(cells, list(dict.fromkeys(r["group"] + "." + r["session"] for r in rows)), n // a, mse_within, df_within)
