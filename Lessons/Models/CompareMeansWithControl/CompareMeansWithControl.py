# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy, SciPy and statsmodels (pip install numpy scipy statsmodels).
# Run from this folder:
#     python3 CompareMeansWithControl.py
#
# Quorum's sequence for this design: the homogeneity of regression slopes
# check (the program x pretest interaction in posttest ~ program * pretest,
# Type II), then the ANCOVA posttest ~ program + pretest with Type II sums of
# squares, partial eta squared and its 95% confidence interval (Steiger,
# 2004: invert the noncentral F for the noncentrality lambda at each bound,
# then eta squared = lambda / (lambda + df1 + df2 + 1); written here with
# SciPy's noncentral F), the adjusted means with pretest held at its mean,
# and the pairwise differences of the adjusted means with a Bonferroni
# correction (from the fitted coefficients and their covariance matrix).
# SciPy's noncentral F agrees with R's pf to about 1e-9 at the interval's
# bounds, so the full-precision eta squared bounds differ there.
# Each number is printed rounded, as in Quorum's summary, and in full.
# Standard's and Workshop's posttest means are exactly 52.415 and 60.525,
# halfway between two-decimal values, so the last shown digit depends on the
# floating-point sum and the rounding rule (Quorum shows 52.42 and 60.52).
from itertools import combinations
import numpy as np
import pandas as pd
from scipy import stats, optimize
import statsmodels.formula.api as smf
from statsmodels.stats.anova import anova_lm

frame = pd.read_csv("PretestPosttest.csv")
groups = sorted(frame["program"].unique())               # Mentoring, Standard, Workshop
full = lambda x: repr(float(x))
apa_p = lambda p: "< .001" if p < 0.001 else f"= {p:.3f}"

print("Data: N =", len(frame))
for g in groups:
    x = frame.loc[frame["program"] == g, "posttest"]
    print(f"  posttest ({g}): M = {x.mean():.2f}, SD = {x.std(ddof=1):.2f}, n = {len(x)}")
print(f"  pretest: M = {frame['pretest'].mean():.2f}, SD = {frame['pretest'].std(ddof=1):.2f}")

print("\nHomogeneity of regression slopes (program x pretest)")
interaction = smf.ols("posttest ~ C(program) * pretest", frame).fit()
row = anova_lm(interaction, typ=2).loc["C(program):pretest"]
print(f"  F({row['df']:g}, {interaction.df_resid:g}) = {row['F']:.2f}, p {apa_p(row['PR(>F)'])}")
print("  F =", full(row["F"]))
print("  p =", full(row["PR(>F)"]))

# 95% interval on partial eta squared from F (Steiger, 2004).
def noncentrality(f, df1, df2, target):
    if stats.f.cdf(f, df1, df2) < target:
        return 0.0
    upper = 1.0
    while stats.ncf.cdf(f, df1, df2, upper) > target:
        upper *= 2
    return optimize.brentq(lambda lam: stats.ncf.cdf(f, df1, df2, lam) - target, 0, upper, xtol=1e-12)

def eta_interval(f, df1, df2):
    lam = np.array([noncentrality(f, df1, df2, 0.975), noncentrality(f, df1, df2, 0.025)])
    return lam / (lam + df1 + df2 + 1)

print("\nANCOVA, Type II")
model = smf.ols("posttest ~ C(program) + pretest", frame).fit()
table = anova_lm(model, typ=2)
dfe = model.df_resid
sse = table.loc["Residual", "sum_sq"]
mse = sse / dfe
for term, label in [("pretest", "pretest"), ("C(program)", "program")]:
    ss, df1, f, p = table.loc[term, ["sum_sq", "df", "F", "PR(>F)"]]
    pes = ss / (ss + sse)
    low, high = eta_interval(f, df1, dfe)
    print(f"  {label}: F({df1:g}, {dfe:g}) = {f:.2f}, MSE = {mse:.2f}, p {apa_p(p)}, "
          f"partial eta squared = {pes:.2f}, 95% CI [{low:.2f}, {high:.2f}]")
    print("    F =", full(f))
    print("    MSE =", full(mse))
    print("    p =", full(p))
    print("    partial eta squared =", full(pes))
    print("    95% CI =", full(low), "to", full(high))

print("\nAdjusted means (pretest at its mean)")
at = pd.DataFrame({"program": groups, "pretest": frame["pretest"].mean()})
prediction = model.get_prediction(at).summary_frame(alpha=0.05)
for g, (_, r) in zip(groups, prediction.iterrows()):
    print(f"  {g}: M = {r['mean']:.2f}, 95% CI [{r['mean_ci_lower']:.2f}, {r['mean_ci_upper']:.2f}]")
    print("    M =", full(r["mean"]))
    print("    95% CI =", full(r["mean_ci_lower"]), "to", full(r["mean_ci_upper"]))

# The difference of two adjusted means at the same pretest is the difference
# of their design rows times the coefficients; its variance comes from the
# coefficients' covariance matrix.
print("\nPairwise differences of the adjusted means, Bonferroni")
# each group's design row at the mean pretest, in the order of model.params
def design_row(group):
    return np.array([1.0 if name == "Intercept" else frame["pretest"].mean() if name == "pretest"
                     else float(name == f"C(program)[T.{group}]") for name in model.params.index])
X = np.array([design_row(g) for g in groups])
pairs = list(combinations(range(len(groups)), 2))
for i, j in pairs:
    w = X[i] - X[j]
    difference = w @ model.params.values
    se = np.sqrt(w @ model.cov_params().values @ w)
    t = difference / se
    p = min(1.0, len(pairs) * 2 * stats.t.sf(abs(t), dfe))
    print(f"  {groups[i]} - {groups[j]}: difference = {difference:.2f}, SE = {se:.2f}, t({dfe:g}) = {t:.2f}, p {apa_p(p)}")
    print("    difference =", full(difference))
    print("    SE =", full(se))
    print("    t =", full(t))
    print("    p =", full(p))
