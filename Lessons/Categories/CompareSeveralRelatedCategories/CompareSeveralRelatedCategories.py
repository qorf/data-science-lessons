# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy, SciPy and statsmodels (pip install numpy scipy statsmodels).
# Run from this folder:
#     python3 CompareSeveralRelatedCategories.py
#
# Quorum's sequence for this design: each person measured three times
# (checkpoint: First, Second, Third) on an output with two categories
# (result: Fail, Pass), so Cochran's Q test (statsmodels' cochrans_q), with
# k - 1 degrees of freedom. After it, McNemar's test for each pair of
# checkpoints, without a continuity correction, with a Bonferroni correction
# (p times the 3 pairs, at most 1).
# Each number is printed rounded, as in Quorum's summary, and in full.
import csv
from itertools import combinations
import numpy as np
from statsmodels.stats.contingency_tables import cochrans_q, mcnemar

with open("PassFailCheckpoints.csv", newline="") as f:
    rows = list(csv.DictReader(f))
checkpoints = sorted({r["checkpoint"] for r in rows})     # First, Second, Third
results = sorted({r["result"] for r in rows})             # Fail, Pass
people = sorted({r["person"] for r in rows})
full = lambda x: repr(float(x))
apa_p = lambda p: "< 0.001" if p < 0.001 else f"= {p:.3f}"

print("Data: N =", len(people), "subjects")
for c in checkpoints:
    at = [r for r in rows if r["checkpoint"] == c]
    for v in results:
        k = sum(r["result"] == v for r in at)
        print(f"  {c}, {v}: n = {k} ({100 * k / len(at):.1f}%)")

# One row per person, one 0/1 column (1 = Pass) per checkpoint.
value = {(r["person"], r["checkpoint"]): r["result"] for r in rows}
passes = np.array([[int(value[(p, c)] == "Pass") for c in checkpoints] for p in people])

print("\nCochran's Q test")
q = cochrans_q(passes)
print(f"  Q({q.df:.0f}) = {q.statistic:.2f}, p {apa_p(q.pvalue)}   (Q = {full(q.statistic)}, p = {full(q.pvalue)})")

print("\nPairwise McNemar's tests, no continuity correction, Bonferroni correction")
pairs = list(combinations(range(len(checkpoints)), 2))
for a, b in pairs:
    table = np.array([[np.sum((passes[:, a] == i) & (passes[:, b] == j)) for j in (0, 1)] for i in (0, 1)])
    m = mcnemar(table, exact=False, correction=False)
    adjusted = min(1.0, m.pvalue * len(pairs))
    print(f"  {checkpoints[a]} and {checkpoints[b]}: chi-squared(1) = {m.statistic:.2f}, adjusted p = {adjusted:.3f}   "
          f"(chi-squared = {full(m.statistic)}, p = {full(m.pvalue)}, adjusted p = {full(adjusted)})")
