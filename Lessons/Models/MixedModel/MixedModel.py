# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 MixedModel.py
#
# Quorum's sequence for this design: one step, a linear mixed model of score
# on hours with a random intercept for each classroom, fitted by restricted
# maximum likelihood (REML). Quorum reports the likelihood ratio test of the
# fixed effects against the intercept-only model (both refitted by maximum
# likelihood, as REML likelihoods can't compare different fixed effects),
# each fixed effect with its standard error, a 95% confidence interval and a
# z test from the normal distribution (estimate +/- 1.96 SE), the variances
# of the intercepts and of the residuals, the intraclass correlation, and the
# REML fit's AIC and BIC (4 parameters: 2 fixed effects and 2 variances).
#
# statsmodels' MixedLM fits this model too, but its fixed-effect standard
# errors come out different (2.259 and 0.211, against 2.255 and 0.210 from
# lme4 and Quorum), and with its default settings its variance estimates
# agreed with lme4's only to about 1e-5 here, so the model is fitted
# directly. With V = I + theta Z Z' (theta = intercept variance / residual
# variance; Z marks each row's classroom), the fixed effects are the
# generalized least squares estimates for V, and the residual variance and
# theta are profiled: for p fixed effects and N rows,
#   ML:   -2 log L = N log(2 pi s2) + log|V| + N,              s2 = r'V^-1 r / N
#   REML: -2 log L = (N - p) log(2 pi s2) + log|V| + log|X'V^-1 X| + (N - p),
#         s2 = r'V^-1 r / (N - p)
# minimized over theta. The standard errors are sqrt(diag(s2 (X'V^-1 X)^-1)).
# Each number is printed rounded, as in Quorum's summary, and in full.
# lme4's optimizer and this one stop at slightly different places (about
# 1e-8 relative in the variances); the intercept's p (about 1e-154) magnifies
# that to about 2e-6 relative, since z enters it squared in an exponent.
import csv
import numpy as np
from scipy import stats, optimize

with open("ClassroomScores.csv", newline="") as f:
    rows = list(csv.DictReader(f))
y = np.array([float(r["score"]) for r in rows])
hours = np.array([float(r["hours"]) for r in rows])
rooms = sorted({r["classroom"] for r in rows})
Z = np.array([[float(r["classroom"] == c) for c in rooms] for r in rows])
N = len(y)
full = lambda x: repr(float(x))
apa_p = lambda p: "< .001" if p < 0.001 else f"= {p:.3f}"

print("Data: N =", N)
print(f"  score: M = {y.mean():.2f}, SD = {y.std(ddof=1):.2f}, n = {N}")

def fit(X, theta, reml):
    """The fixed effects, residual variance, -2 log likelihood and (X'V^-1 X)^-1 at theta."""
    V = np.eye(N) + theta * Z @ Z.T
    Vi = np.linalg.inv(V)
    information = X.T @ Vi @ X
    inverse = np.linalg.inv(information)
    beta = inverse @ X.T @ Vi @ y
    r = y - X @ beta
    p = X.shape[1]
    dof = N - p if reml else N
    s2 = r @ Vi @ r / dof
    deviance = dof * np.log(2 * np.pi * s2) + np.linalg.slogdet(V)[1] + dof
    if reml:
        deviance += np.linalg.slogdet(information)[1]
    return beta, s2, deviance, inverse

def best(X, reml):
    found = optimize.minimize_scalar(lambda t: fit(X, np.exp(t), reml)[2], bounds=(-20, 10),
                                     method="bounded", options={"xatol": 1e-12})
    return np.exp(found.x), fit(X, np.exp(found.x), reml)

X = np.column_stack([np.ones(N), hours])
theta, (beta, s2, deviance, inverse) = best(X, reml=True)

print("\nLikelihood ratio test of the fixed effects (maximum likelihood fits)")
chi = best(X[:, :1], reml=False)[1][2] - best(X, reml=False)[1][2]
pchi = stats.chi2.sf(chi, 1)
print(f"  chi-squared(1) = {chi:.2f}, p {apa_p(pchi)}")
print("  chi-squared =", full(chi))
print("  p =", full(pchi))

print("\nFixed effects (REML)")
critical = stats.norm.ppf(0.975)
for name, b, se in zip(["(Intercept)", "hours"], beta, np.sqrt(np.diag(s2 * inverse))):
    z = b / se
    p = 2 * stats.norm.sf(abs(z))
    low, high = b - critical * se, b + critical * se
    print(f"  {name}: B = {b:.2f}, SE = {se:.2f}, 95% CI [{low:.2f}, {high:.2f}], z = {z:.2f}, p {apa_p(p)}")
    print("    B =", full(b))
    print("    SE =", full(se))
    print("    95% CI =", full(low), "to", full(high))
    print("    z =", full(z))
    print("    p =", full(p))

print("\nVariances (REML)")
intercepts, residual = theta * s2, s2
icc = intercepts / (intercepts + residual)
print(f"  intercepts = {intercepts:.2f}, residuals = {residual:.2f}, intraclass correlation = {icc:.2f}")
print("  intercepts =", full(intercepts))
print("  residuals =", full(residual))
print("  intraclass correlation =", full(icc))
aic, bic = deviance + 2 * 4, deviance + 4 * np.log(N)
print(f"  AIC = {aic:.2f}, BIC = {bic:.2f}")
print("  AIC =", full(aic))
print("  BIC =", full(bic))
