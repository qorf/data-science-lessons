# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CompareMeansAcrossFactors.py
#
# Quorum's sequence for this design: the Brown-Forsythe test of equal
# variances across the six cells (Levene's test centered on each cell's
# median), then the factorial ANOVA with Type II sums of squares (each main
# effect adjusted for the other, the interaction for both), each effect with
# partial eta squared and its 95% interval (Steiger, 2004: the
# noncentralities lambda at which the observed F sits at the 97.5% and 2.5%
# points of the noncentral F, each turned into lambda / (lambda + df1 + df2 + 1)),
# then the whole model's F with R squared and an interval made the same way,
# then Tukey's HSD within each family: feedback's levels, timing's levels,
# and the six cells, each with the model's MSE and error df. Quorum lists
# levels in the order they first appear in the data (Written, Spoken;
# Immediate, Delayed, None), each pair as the first minus the second. It runs
# no normality check for this design.
# The Type II sums of squares are differences in residual sums of squares
# between nested least-squares fits, written out below.
# Each number is printed rounded, as in Quorum's summary, and in full.
#
# The data are balanced (10 per cell), so Types I, II and III agree here.
#
# Known difference: Immediate minus Delayed is exactly 9.325 (scores have one
# decimal, n = 20 per level), halfway at two decimals: Quorum prints 9.33,
# R and Python 9.32, from the last bit of floating-point summation.
# Tukey p-values from R's ptukey and SciPy's studentized_range can differ by
# up to about 1e-7 relative at small p; see ../CompareSeveralMeans, where an
# independent integration sided with SciPy.
import csv
import numpy as np
from scipy import optimize, stats

with open("FeedbackStudy.csv", newline="") as f:
    rows = list(csv.DictReader(f))
score = np.array([float(r["score"]) for r in rows])
feedback = np.array([r["feedback"] for r in rows])
timing = np.array([r["timing"] for r in rows])
cell = np.array([f + "." + t for f, t in zip(feedback, timing)])
full = lambda x: repr(float(x))
apa_p = lambda p: "p < .001" if p < 0.001 else f"p = {p:.3f}"
n = len(rows)

print("Data: N =", n)
for f in sorted(set(feedback)):
    for t in sorted(set(timing)):
        x = score[(feedback == f) & (timing == t)]
        print(f"  {f}, {t}: M = {x.mean():.2f}, SD = {x.std(ddof=1):.2f}, n = {len(x)}")

print("\nBrown-Forsythe test of equal variances across the cells (Levene's test, median center)")
cells = sorted(set(cell))
f_value, p = stats.levene(*[score[cell == c] for c in cells], center="median")
print(f"  F({len(cells) - 1}, {n - len(cells)}) = {f_value:.2f}, p = {p:.3f}   (F = {full(f_value)}, p = {full(p)})")


def eta_interval(f, df1, df2):
    """Steiger's (2004) interval on partial eta squared from F."""
    def bound(target):
        if stats.f.cdf(f, df1, df2) < target:
            return 0.0
        lam = optimize.brentq(lambda l: stats.ncf.cdf(f, df1, df2, l) - target, 1e-12, max(1, f * df1) * 64, xtol=1e-13)
        return lam / (lam + df1 + df2 + 1)
    return bound(0.975), bound(0.025)


def dummies(labels):
    """Indicator columns for every level but the first."""
    levels = sorted(set(labels))
    return [(labels == level).astype(float) for level in levels[1:]]


def rss(*column_sets):
    """Residual sum of squares of the least-squares fit with an intercept."""
    columns = [np.ones(n)] + [c for s in column_sets for c in s]
    x = np.column_stack(columns)
    fitted = x @ np.linalg.lstsq(x, score, rcond=None)[0]
    return ((score - fitted) ** 2).sum()


print("\nFactorial ANOVA, Type II sums of squares")
a, b = dummies(feedback), dummies(timing)
ab = [u * v for u in a for v in b]
error_ss = rss(a, b, ab)
error_df = n - len(set(cell))
mse = error_ss / error_df
effects = {
    "feedback": (rss(b) - rss(a, b), len(a)),
    "timing": (rss(a) - rss(a, b), len(b)),
    "feedback x timing": (rss(a, b) - error_ss, len(ab)),
}
for name, (ss, df) in effects.items():
    f_value = (ss / df) / mse
    p = stats.f.sf(f_value, df, error_df)
    partial = ss / (ss + error_ss)
    low, high = eta_interval(f_value, df, error_df)
    print(f"  {name}: F({df}, {error_df}) = {f_value:.2f}, MSE = {mse:.2f}, p = {p:.3g}, "
          f"partial eta squared = {partial:.2f}, 95% CI [{low:.2f}, {high:.2f}]")
    print("    SS =", full(ss), " F =", full(f_value), " p =", full(p))
    print("    partial eta squared =", full(partial), " 95% CI =", full(low), "to", full(high))
print("  MSE =", full(mse))
total_ss = ((score - score.mean()) ** 2).sum()
model_df = n - 1 - error_df
model_f = ((total_ss - error_ss) / model_df) / mse
model_p = stats.f.sf(model_f, model_df, error_df)
r2 = 1 - error_ss / total_ss
low, high = eta_interval(model_f, model_df, error_df)
print(f"  Model: F({model_df}, {error_df}) = {model_f:.2f}, p = {model_p:.3g}, R squared = {r2:.2f}, 95% CI [{low:.2f}, {high:.2f}]")
print("    F =", full(model_f), " p =", full(model_p), " R squared =", full(r2), " 95% CI =", full(low), "to", full(high))

print("\nTukey's HSD (first minus second), MSE and df from the model")


def tukey(groups):
    order = list(dict.fromkeys(groups))
    k = len(order)
    for i in range(k - 1):
        for j in range(i + 1, k):
            x, y = score[groups == order[i]], score[groups == order[j]]
            difference = x.mean() - y.mean()
            t = difference / np.sqrt(mse * (1 / len(x) + 1 / len(y)))
            p = stats.studentized_range.sf(np.sqrt(2) * abs(t), k, error_df)
            print(f"  {order[i]} and {order[j]}: difference = {difference:.2f}, t({error_df}) = {t:.2f}, {apa_p(p)}   "
                  f"(difference = {full(difference)}, t = {full(t)}, p = {full(p)})")


tukey(feedback)
tukey(timing)
tukey(cell)
