# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy, pandas and statsmodels (pip install numpy pandas statsmodels).
# Run from this folder:
#     python3 CompareMeansForChosenPairs.py
#
# Quorum's sequence for this design (GetPairwiseTest with
# CorrectForChosenPairs(true)): the linear model score ~ method is fitted,
# and each pair of methods' estimated marginal means is compared with a
# t-test on the model's residual standard deviation (df = N - k = 76), with
# a Bonferroni correction for the six pairs. No checks run first. Here the
# model is fitted with statsmodels with one coefficient per method (no
# intercept), so each coefficient is that method's estimated marginal mean,
# and each pair is the contrast "first minus second" tested with t_test.
# Quorum takes the methods in the order they first appear in the data.
# Each number is printed rounded, as in Quorum's summary, and in full.
#
# Three differences are exactly halfway at two decimals: Lecture - Project
# is -9.415, Discussion - Project -1.965 and Project - Online 11.185. Which
# way each prints depends on the last bits of the floating-point result:
# Quorum prints -9.41, -1.97 and 11.18, and this script prints what the
# full-precision values (below) round to. The numbers are the same; only the
# last bits differ.
from itertools import combinations
import numpy as np
import pandas as pd
import statsmodels.formula.api as smf

frame = pd.read_csv("TeachingMethods.csv")
groups = list(dict.fromkeys(frame["method"]))            # Lecture, Discussion, Project, Online
full = lambda x: repr(float(x))
p3 = lambda p: "< .001" if p < 0.001 else f"= {p:.3f}"

print("Data: N =", len(frame))
for g in groups:
    x = frame.loc[frame["method"] == g, "score"]
    print(f"  {g}: M = {x.mean():.2f}, SD = {x.std(ddof=1):.2f}, n = {len(x)}")

model = smf.ols(f"score ~ C(method, levels={groups}) - 1", data=frame).fit()
print(f"\nResidual mean square = {model.scale:.2f}, df = {model.df_resid:.0f}   ({full(model.scale)})")

pairs = list(combinations(range(len(groups)), 2))
print("\nPairwise comparisons of estimated marginal means, Bonferroni correction")
for i, j in pairs:
    contrast = np.zeros(len(groups))
    contrast[i], contrast[j] = 1, -1
    test = model.t_test(contrast)
    difference, t, p = test.effect[0], test.tvalue[0][0], test.pvalue
    adjusted = min(1.0, p * len(pairs))
    print(f"  {groups[i]} and {groups[j]}: difference = {difference:.2f}, t({model.df_resid:.0f}) = {t:.2f}, p {p3(adjusted)}")
    print(f"      difference = {full(difference)}  t = {full(t)}  p = {full(adjusted)}  unadjusted p = {full(p)}")
