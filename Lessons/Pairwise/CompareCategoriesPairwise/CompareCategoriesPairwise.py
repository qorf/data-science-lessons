# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CompareCategoriesPairwise.py
#
# Quorum's sequence for this design (GetPairwiseTest, no options): for each
# pair of years, a chi-squared test of independence of year and major on
# that pair's rows alone, without a continuity correction, with a
# Bonferroni correction for the three pairs. No checks run first.
# Quorum lists the pairs in sorted order (First, Second, Third).
# Each number is printed rounded, as in Quorum's summary, and in full. In the
# First-Second pair two expected counts are below 5 (3.7 and 3.3); Quorum runs
# the same test without a warning, and the script prints the smallest
# expected count.
import csv
from itertools import combinations
import numpy as np
from scipy import stats

with open("CourseChoices.csv", newline="") as f:
    rows = list(csv.DictReader(f))
years = sorted({r["year"] for r in rows})              # First, Second, Third
majors = sorted({r["major"] for r in rows})
full = lambda x: repr(float(x))
p3 = lambda p: "< .001" if p < 0.001 else f"= {p:.3f}"

def table(chosen):
    return np.array([[sum(1 for r in rows if r["year"] == y and r["major"] == m) for m in majors] for y in chosen])

print("Data: N =", len(rows))
print("        " + " ".join(f"{m:>12}" for m in majors))
for y, counts in zip(years, table(years)):
    print(f"{y:8}" + " ".join(f"{c:12d}" for c in counts))

pairs = list(combinations(years, 2))
print("\nPairwise chi-squared tests of independence (no continuity correction), Bonferroni correction")
for first, second in pairs:
    counts = table([first, second])
    counts = counts[:, counts.sum(axis=0) > 0]           # drop majors absent from both years
    chi2, p, df, expected = stats.chi2_contingency(counts, correction=False)
    adjusted = min(1.0, p * len(pairs))
    print(f"  {first} and {second}: chi-squared({df}) = {chi2:.2f}, p {p3(adjusted)}   "
          f"(chi-squared = {full(chi2)}, p = {full(adjusted)}, unadjusted p = {full(p)}; "
          f"smallest expected count {expected.min():.2f})")
