# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CompareSeveralRelatedMeansWithControl.py
#
# Quorum's sequence for this design: one step, a repeated measures ANCOVA of
# score with group between subjects, session within subjects and experience
# (measured once per person) as a control variable, with Type II sums of
# squares, each effect's MSE and generalized eta squared (Olejnik and Algina,
# 2003, every factor treated as manipulated: an effect's SS over itself plus
# both strata's error SS). No check is reported before it: Quorum computes
# Mauchly's test but its summary mentions sphericity only when it rejects.
# statsmodels' AnovaRM takes no between-subjects terms or covariates, so the
# test is written here from the multivariate form of the univariate repeated
# measures ANOVA: each person's scores are transformed by orthonormal session
# contrasts C (the within stratum) or by 1/sqrt(3) (the between stratum), the
# transformed scores are regressed on group and experience, and each Type II
# SS is the growth in the residual SS when the term is dropped from the model
# with every term that doesn't contain it; session's (the intercept's) base
# model is empty. F = (SS / (q p)) / (error SS / (v p)) for p contrasts.
# The rows are printed in Quorum's order.
# Each number is printed rounded, as in Quorum's summary, and in full.
import csv
import numpy as np
from scipy import stats

with open("PracticeByGroup.csv", newline="") as f:
    rows = list(csv.DictReader(f))
people = sorted({r["person"] for r in rows})
sessions = sorted({r["session"] for r in rows})           # Session1, Session2, Session3
groups = sorted({r["group"] for r in rows})               # Coached, SelfTaught
Y = np.zeros((len(people), len(sessions)))
group = np.empty(len(people), dtype=object)
experience = np.zeros(len(people))
for r in rows:
    i = people.index(r["person"])
    Y[i, sessions.index(r["session"])] = float(r["score"])
    group[i], experience[i] = r["group"], float(r["experience"])
full = lambda x: repr(float(x))
apa_p = lambda p: "< .001" if p < 0.001 else f"= {p:.3f}"

print("Data: N =", len(people), "subjects")
for g in groups:
    for t, s in enumerate(sessions):
        x = Y[group == g, t]
        print(f"  score ({g}, {s}): M = {x.mean():.2f}, SD = {x.std(ddof=1):.2f}, n = {len(x)}")

n, k = Y.shape
one = np.ones((n, 1))
G = (group == groups[0]).astype(float)[:, None]
x = experience[:, None]

def residual_ss(D, X):
    """The trace of the residual SSCP of D regressed on X (X None: the empty model)."""
    R = D if X is None else D - X @ np.linalg.lstsq(X, D, rcond=None)[0]
    return np.trace(R.T @ R)

# orthonormal contrasts for the within stratum (Helmert, normalized); 1/sqrt(k) for the between stratum
helmert = np.array([[1, -1, 0], [1, 1, -2]], dtype=float).T
within = Y @ (helmert / np.linalg.norm(helmert, axis=0))
between = Y @ np.full((k, 1), 1 / np.sqrt(k))

full_model = np.hstack([one, G, x])
v = n - full_model.shape[1]
results = {}            # label: (SS, df1, df2, error SS)
for D, stratum in [(between, "between"), (within, "within")]:
    p = D.shape[1]
    error = residual_ss(D, full_model)
    # Type II: each term against the model with every term that doesn't contain it
    hypotheses = {"experience": residual_ss(D, np.hstack([one, G])) - error,
                  "group": residual_ss(D, np.hstack([one, x])) - error}
    if stratum == "within":
        # session itself is the within stratum's intercept, tested against the empty model
        hypotheses = {"session": residual_ss(D, None) - residual_ss(D, one),
                      "experience:session": hypotheses["experience"], "group:session": hypotheses["group"]}
    for label, ss in hypotheses.items():
        results[label] = (ss, 1 * p, v * p, error)     # df q p, with q = 1 for every term here
total_error = results["group"][3] + results["session"][3]

print("\nRepeated measures ANCOVA, Type II")
for label in ["experience", "group", "session", "experience:session", "group:session"]:
    ss, df1, df2, error = results[label]
    mse = error / df2
    f = (ss / df1) / mse
    p = stats.f.sf(f, df1, df2)
    ges = ss / (ss + total_error)
    print(f"  {label}: F({df1}, {df2}) = {f:.2f}, MSE = {mse:.2f}, p {apa_p(p)}, generalized eta squared = {ges:.2f}")
    print("    F =", full(f))
    print("    MSE =", full(mse))
    print("    p =", full(p))
    print("    generalized eta squared =", full(ges))
