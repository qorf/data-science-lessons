# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy, SciPy and statsmodels (pip install numpy scipy statsmodels).
# Run from this folder:
#     python3 Regression.py
#
# Quorum's sequence for this design (three numerical inputs, one numerical
# output): the mean and standard deviation of each variable, then a multiple
# linear regression by ordinary least squares: the model's F test, R squared
# with its 95% confidence interval, adjusted R squared, and each input's
# coefficient B with its standard error, 95% confidence interval (B +/- the
# t critical value on n - p - 1 degrees of freedom times SE), t and p. No
# checks run before the test. R squared's interval inverts the noncentral F
# distribution (Steiger, 2004): the noncentralities lambda at which the
# observed F is the 97.5th and 2.5th percentile (0 if even the central F is
# below that), each turned into lambda / (lambda + df1 + df2 + 1); the search
# is written here with SciPy's root finder. Each number is printed rounded, as
# in Quorum's summary, and in full.
import csv
import numpy as np
from scipy import stats, optimize
import statsmodels.api as sm

inputs = ["hours", "sleep", "practiceTests"]
with open("StudyHabits.csv", newline="") as f:
    rows = list(csv.DictReader(f))
columns = {v: np.array([float(r[v]) for r in rows]) for v in inputs + ["exam"]}
full = lambda x: repr(float(x))

print("Data: N =", len(rows))
for v, x in columns.items():
    print(f"  {v}: M = {x.mean():.2f}, SD = {x.std(ddof=1):.2f}, n = {len(x)}   (M = {full(x.mean())}, SD = {full(x.std(ddof=1))})")

print("\nMultiple linear regression, exam on hours, sleep and practiceTests")
X = sm.add_constant(np.column_stack([columns[v] for v in inputs]))
fit = sm.OLS(columns["exam"], X).fit()
f, df1, df2 = fit.fvalue, fit.df_model, fit.df_resid

def noncentrality(f, df1, df2, target):
    if stats.f.cdf(f, df1, df2) < target:
        return 0.0
    high = max(1.0, f * df1)
    while stats.ncf.cdf(f, df1, df2, high) > target:
        high *= 2
    return optimize.brentq(lambda l: stats.ncf.cdf(f, df1, df2, l) - target, 0, high, xtol=1e-14, rtol=4 * np.finfo(float).eps)

# SciPy's noncentral F (Boost) and R's (pf with ncp, AS 226, which stops
# summing at an error of about 1e-9) differ slightly, so this interval's
# bounds agree with Regression.R to about 4e-9 relative, not to full precision.
low, high = [l / (l + df1 + df2 + 1) for l in (noncentrality(f, df1, df2, 0.975), noncentrality(f, df1, df2, 0.025))]
print(f"  F({df1:.0f}, {df2:.0f}) = {f:.2f}, p = {fit.f_pvalue:.3g}, R squared = {fit.rsquared:.2f}, 95% CI [{low:.2f}, {high:.2f}], "
      f"adjusted R squared = {fit.rsquared_adj:.2f}")
print("  F =", full(f))
print("  p =", full(fit.f_pvalue))
print("  R squared =", full(fit.rsquared))
print("  95% CI =", full(low), "to", full(high))
print("  adjusted R squared =", full(fit.rsquared_adj))
ci = fit.conf_int(0.05)
print("\nCoefficients")
for i, v in enumerate(inputs, start=1):
    b, se, t, p = fit.params[i], fit.bse[i], fit.tvalues[i], fit.pvalues[i]
    print(f"  {v}: B = {b:.2f}, SE = {se:.2f}, 95% CI [{ci[i, 0]:.2f}, {ci[i, 1]:.2f}], t({df2:.0f}) = {t:.2f}, p = {p:.3f}")
    print("    B =", full(b), " SE =", full(se), " t =", full(t), " p =", full(p))
    print("    95% CI =", full(ci[i, 0]), "to", full(ci[i, 1]))
