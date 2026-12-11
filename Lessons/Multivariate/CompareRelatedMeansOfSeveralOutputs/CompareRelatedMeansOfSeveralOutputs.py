# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CompareRelatedMeansOfSeveralOutputs.py
#
# Quorum's sequence for this design: a one-way multivariate repeated
# measures analysis of accuracy and speed across time, reported by Pillai's
# trace. No check runs before it. Quorum tests time within subjects, the
# multivariate mixed-model approach: the hypothesis SSCP of time against the
# person x time residual SSCP (as R's manova() does with Error(person)),
# written here from those formulas, since SciPy has no MANOVA. This approach
# assumes multivariate sphericity. The other common approach, the doubly
# multivariate one (Hotelling's T-squared on the differences from Time1),
# gives a different answer (Pillai = 0.757, F(4, 16) = 12.48 on these data);
# it is not what Quorum runs. The group column is not in the design.
# Each number is printed rounded, as in Quorum's summary, and in full.
# Accuracy at Time2 and Time3 has exact means 65.045 and 68.755, halfway
# between two-decimal values, so the last shown digit depends on the order of
# the floating-point sum and on the rounding rule: Quorum shows 65.04 and
# 68.76, R 65.05 and 68.75, Python 65.04 and 68.75. Not a real difference.
import csv
import numpy as np
from scipy import stats

with open("OutcomesOverTime.csv", newline="") as f:
    rows = list(csv.DictReader(f))
outputs = ["accuracy", "speed"]
people = sorted({r["person"] for r in rows})
times = sorted({r["time"] for r in rows})                 # Time1, Time2, Time3
# Y[i, t, :] is person i's outputs at time t
Y = np.zeros((len(people), len(times), len(outputs)))
for r in rows:
    Y[people.index(r["person"]), times.index(r["time"])] = [float(r[o]) for o in outputs]
full = lambda x: repr(float(x))
apa_p = lambda p: "< .001" if p < 0.001 else f"= {p:.3f}"

print("Data: N =", len(people), "subjects")
for j, o in enumerate(outputs):
    for t, name in enumerate(times):
        x = Y[:, t, j]
        print(f"  {o} ({name}): M = {x.mean():.2f}, SD = {x.std(ddof=1):.2f}, n = {len(x)}")

# H = n sum_t (mean_t - grand)(mean_t - grand)'; E = sum over person and time of
# the residual y - person mean - time mean + grand mean, times its transpose.
print("\nMultivariate repeated measures (time within person), Pillai's trace")
n_people, k, p = Y.shape
grand = Y.mean(axis=(0, 1))
time_means = Y.mean(axis=0)
person_means = Y.mean(axis=1)
H = n_people * sum(np.outer(time_means[t] - grand, time_means[t] - grand) for t in range(k))
R = Y - person_means[:, None, :] - time_means[None, :, :] + grand
E = np.einsum("itj,itl->jl", R, R)
q, v = k - 1, (n_people - 1) * (k - 1)
# Pillai's trace V = trace(H (H + E)^-1), with the usual F approximation:
# s = min(p, q), m = (|p - q| - 1) / 2, n = (v - p - 1) / 2,
# F = (2n + s + 1) / (2m + s + 1) x V / (s - V) on s(2m + s + 1), s(2n + s + 1) df.
V = np.trace(H @ np.linalg.inv(H + E))
s, m, n = min(p, q), (abs(p - q) - 1) / 2, (v - p - 1) / 2
df1, df2 = s * (2 * m + s + 1), s * (2 * n + s + 1)
F = df2 / df1 * V / (s - V)
pf = stats.f.sf(F, df1, df2)
print(f"  V = {V:.2f}, F({df1:g}, {df2:g}) = {F:.2f}, p {apa_p(pf)}")
print("  V =", full(V))
print("  F =", full(F))
print("  p =", full(pf))
