# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy, SciPy and statsmodels (pip install numpy scipy statsmodels).
# Run from this folder:
#     python3 CheckEqualSlopes.py
#
# Quorum runs one step for this design: the homogeneity of regression slopes
# check before an ANCOVA. It tests the pretest x program interaction: an F test
# comparing the ANCOVA model (posttest ~ program + pretest) with the model that
# also lets each program have its own slope (posttest ~ program * pretest).
# Each number is printed rounded, as in Quorum's summary, and in full.
import numpy as np
import pandas as pd
import statsmodels.formula.api as smf
from statsmodels.stats.anova import anova_lm

frame = pd.read_csv("PretestPosttest.csv")
full = lambda x: repr(float(x))

print("Data: N =", len(frame))
for g in sorted(frame["program"].unique()):
    x = frame[frame["program"] == g]
    slope = np.polyfit(x["pretest"], x["posttest"], 1)[0]
    print(f"  {g}: n = {len(x)}, slope of posttest on pretest = {slope:.2f}")

print("\nHomogeneity of regression slopes (pretest x program interaction)")
same = smf.ols("posttest ~ C(program) + pretest", frame).fit()
separate = smf.ols("posttest ~ C(program) * pretest", frame).fit()
test = anova_lm(same, separate)
df1, df2 = int(test["df_diff"][1]), int(test["df_resid"][1])
f_value, p = test["F"][1], test["Pr(>F)"][1]
print(f"  F({df1}, {df2}) = {f_value:.2f}, p = {p:.3f}   (F = {full(f_value)}, p = {full(p)})")
