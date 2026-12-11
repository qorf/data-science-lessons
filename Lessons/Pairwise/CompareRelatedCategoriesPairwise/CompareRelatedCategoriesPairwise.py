# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CompareRelatedCategoriesPairwise.py
#
# Quorum's sequence for this design (GetPairwiseTest, no options): pairwise
# McNemar tests for each pair of checkpoints, without a continuity correction,
# with Bonferroni's correction (each p multiplied by the number of pairs, up
# to 1). No checks or omnibus test run first.
# McNemar's statistic is computed from its formula: with b people going one
# way and c the other, chi-squared = (b - c)^2 / (b + c), on 1 degree of freedom.
# Each number is printed rounded, as in Quorum's summary, and in full.
import csv
from itertools import combinations
from scipy import stats

with open("PassFailCheckpoints.csv", newline="") as f:
    rows = list(csv.DictReader(f))
levels = ["First", "Second", "Third"]
people = sorted({r["person"] for r in rows})
result = {(r["person"], r["checkpoint"]): r["result"] for r in rows}
pairs = list(combinations(levels, 2))
full = lambda x: repr(float(x))
format_p = lambda p: "< .001" if p < 0.001 else "= " + f"{p:.3f}".lstrip("0")

print("Data: N =", len(rows), "rows,", len(people), "people")
for level in levels:
    passes = sum(result[(p, level)] == "Pass" for p in people)
    print(f"  {level}: {passes} of {len(people)} pass")

print("\nPairwise McNemar tests (no continuity correction), Bonferroni correction")
for first, second in pairs:
    b = sum(result[(p, first)] == "Fail" and result[(p, second)] == "Pass" for p in people)
    c = sum(result[(p, first)] == "Pass" and result[(p, second)] == "Fail" for p in people)
    chi = (b - c) ** 2 / (b + c)
    p = stats.chi2.sf(chi, 1)
    adjusted = min(1.0, p * len(pairs))
    print(f"  {first} and {second}: chi-squared(1) = {chi:.2f}, p {format_p(adjusted)}   (b = {b}, c = {c})")
    print("    chi-squared =", full(chi))
    print("    p (unadjusted) =", full(p))
    print("    p (Bonferroni) =", full(adjusted))
