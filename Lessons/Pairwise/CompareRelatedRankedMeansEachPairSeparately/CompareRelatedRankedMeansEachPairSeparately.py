# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CompareRelatedRankedMeansEachPairSeparately.py
#
# Quorum's sequence for this design (GetPairwiseTest with Nonparametric(true)
# and TestEachPairSeparately(true)): a Wilcoxon signed-rank test for each pair
# of weeks, with Bonferroni's correction (each p multiplied by the number of
# pairs, up to 1). No checks or omnibus test run first.
# Quorum always uses the normal approximation: zero differences are dropped,
# tied absolute differences get average ranks, the variance is reduced by the
# tie term, and the continuity correction is 0.5:
#     z = (|W - n(n + 1)/4| - 0.5) / sqrt(n(n + 1)(2n + 1)/24 - sum(t^3 - t)/48)
# z is computed here from that formula; its p is checked against SciPy's
# wilcoxon(method="approx", correction=True). r is Rosenthal's r, z / sqrt(n),
# with n the number of nonzero differences.
# Each number is printed rounded, as in Quorum's summary, and in full.
import csv
from itertools import combinations
import numpy as np
from scipy import stats

with open("RecallOverWeeks.csv", newline="") as f:
    rows = list(csv.DictReader(f))
weeks = sorted({r["week"] for r in rows})                # Week1 to Week4
people = sorted({r["person"] for r in rows})
value = {(r["person"], r["week"]): float(r["recall"]) for r in rows}
recall = {w: np.array([value[(p, w)] for p in people]) for w in weeks}
pairs = list(combinations(weeks, 2))
full = lambda x: repr(float(x))
format_p = lambda p: "< .001" if p < 0.001 else "= " + f"{p:.3f}".lstrip("0")

print("Data: N =", len(rows), "rows,", len(people), "people")
for w in weeks:
    print(f"  {w}: median = {np.median(recall[w]):.2f}")

print("\nPairwise Wilcoxon signed-rank tests (normal approximation, continuity correction), Bonferroni correction")
for first, second in pairs:
    a, b = recall[first], recall[second]
    d = a - b
    d = d[d != 0]
    n = len(d)
    ranks = stats.rankdata(np.abs(d))
    w_stat = min(ranks[d > 0].sum(), ranks[d < 0].sum())
    _, counts = np.unique(ranks, return_counts=True)
    variance = n * (n + 1) * (2 * n + 1) / 24 - (counts ** 3 - counts).sum() / 48
    z = (abs(w_stat - n * (n + 1) / 4) - 0.5) / np.sqrt(variance)
    p = 2 * stats.norm.sf(z)
    check = stats.wilcoxon(a, b, zero_method="wilcox", correction=True, method="approx").pvalue
    adjusted = min(1.0, p * len(pairs))
    r = z / np.sqrt(n)
    print(f"  {first} and {second}: z = {z:.2f}, p {format_p(adjusted)}, r = {f"{r:.2f}".lstrip("0")}   (n = {n})")
    print("    z =", full(z))
    print("    p (unadjusted) =", full(p), "  scipy wilcoxon:", full(check))
    print("    p (Bonferroni) =", full(adjusted))
    print("    r =", full(r))
