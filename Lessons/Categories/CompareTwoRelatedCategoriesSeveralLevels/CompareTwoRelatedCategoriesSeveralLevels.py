# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy, SciPy and statsmodels (pip install numpy scipy statsmodels).
# Run from this folder:
#     python3 CompareTwoRelatedCategoriesSeveralLevels.py
#
# Quorum's sequence for this design: each person measured twice (time:
# Before, After) on an output with three categories (confidence: Low,
# Medium, High), so the McNemar-Bowker test of symmetry on the
# Before-by-After table: chi-squared = the sum over pairs of cells i < j of
# (n_ij - n_ji)^2 / (n_ij + n_ji), with k (k - 1) / 2 = 3 degrees of freedom
# (statsmodels' SquareTable.symmetry("bowker")).
# Each number is printed rounded, as in Quorum's summary, and in full.
import csv
import numpy as np
from statsmodels.stats.contingency_tables import SquareTable

with open("SkillsCheck.csv", newline="") as f:
    rows = list(csv.DictReader(f))
times = sorted({r["time"] for r in rows})                 # After, Before
full = lambda x: repr(float(x))

people = sorted({r["person"] for r in rows})
print("Data: N =", len(people), "subjects")
for t in times:
    at = [r for r in rows if r["time"] == t]
    for c in sorted({r["confidence"] for r in rows}):
        k = sum(r["confidence"] == c for r in at)
        print(f"  {t}, {c}: n = {k} ({100 * k / len(at):.1f}%)")

levels3 = ["Low", "Medium", "High"]
value = {(r["person"], r["time"]): r["confidence"] for r in rows}
paired = np.array([[sum(value[(p, "Before")] == a and value[(p, "After")] == b for p in people)
                    for b in levels3] for a in levels3])
print("\nBefore (rows) by After (columns), categories", levels3)
print(paired)

print("\nMcNemar-Bowker test of symmetry")
s = SquareTable(paired, shift_zeros=False).symmetry("bowker")
print(f"  chi-squared({s.df:.0f}) = {s.statistic:.2f}, p = {s.pvalue:.3f}   (chi-squared = {full(s.statistic)}, p = {full(s.pvalue)})")
