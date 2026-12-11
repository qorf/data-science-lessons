# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy, SciPy and statsmodels (pip install numpy scipy statsmodels).
# Run from this folder:
#     python3 CompareTwoRelatedCategories.py
#
# Quorum's sequence for this design: each person measured twice (time:
# Before, After) on an output with two categories (result: Fail, Pass), so
# McNemar's test on the Before-by-After table, without a continuity
# correction: chi-squared = (b - c)^2 / (b + c) with 1 degree of freedom,
# b and c the two counts of people who changed.
# Each number is printed rounded, as in Quorum's summary, and in full.
import csv
import numpy as np
from statsmodels.stats.contingency_tables import mcnemar

with open("SkillsCheck.csv", newline="") as f:
    rows = list(csv.DictReader(f))
times = sorted({r["time"] for r in rows})                 # After, Before
results = sorted({r["result"] for r in rows})             # Fail, Pass
full = lambda x: repr(float(x))

people = sorted({r["person"] for r in rows})
print("Data: N =", len(people), "subjects")
for t in times:
    at = [r for r in rows if r["time"] == t]
    for c in results:
        k = sum(r["result"] == c for r in at)
        print(f"  {t}, {c}: n = {k} ({100 * k / len(at):.1f}%)")

value = {(r["person"], r["time"]): r["result"] for r in rows}
paired = np.array([[sum(value[(p, "Before")] == a and value[(p, "After")] == b for p in people)
                    for b in results] for a in results])
print("\nBefore (rows) by After (columns), categories", results)
print(paired)

print("\nMcNemar's test, no continuity correction")
m = mcnemar(paired, exact=False, correction=False)
print(f"  chi-squared(1) = {m.statistic:.2f}, p = {m.pvalue:.3f}   (chi-squared = {full(m.statistic)}, p = {full(m.pvalue)})")
