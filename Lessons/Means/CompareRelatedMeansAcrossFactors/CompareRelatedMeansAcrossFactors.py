# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CompareRelatedMeansAcrossFactors.py
#
# Quorum's sequence for this design: the two-way repeated measures ANOVA,
# each effect (task, lighting, task x lighting) tested against its own error
# term (the effect x person interaction), with MSE = that error's SS / df and
# generalized eta squared (Olejnik and Algina, 2003): SS(effect) /
# (SS(effect) + SS(people) + the three error SS). Both factors have two
# levels, so there is no sphericity test or correction. Then Tukey's HSD
# within each family: task's levels and lighting's levels (each with its own
# effect's MSE and error df, n = people x the other factor's levels), and the
# four cells (with the interaction's MSE and error df, n = people). Quorum
# lists levels in the order they first appear in the data (Reading, Typing;
# Dim, Bright), each pair as the first minus the second. It runs no
# normality check for this design.
# SciPy has no repeated measures ANOVA, so the sums of squares of the
# people x task x lighting table are written out below.
# Each number is printed rounded, as in Quorum's summary, and in full.
#
# Known differences:
# - Three numbers are exactly halfway at two decimals (one-decimal scores,
#   n = 20): the Typing, Bright mean 12.145 and the cell differences 1.365 and
#   0.095. Which way they round depends on the last bit of floating-point
#   summation: Quorum prints 12.15, 1.37 and 0.10; R 12.14, 1.37 and 0.10;
#   Python 12.15, 1.36 and 0.09.
# - Tukey p-values at very small p: R's ptukey and SciPy's studentized_range
#   differ by about 6e-7 relative at p = 1.9e-07 and by 1.5% at p = 6.5e-11.
#   With two levels Tukey's p must equal the F test's p: SciPy matches it to
#   about 5e-9, R's ptukey to about 6e-7, so SciPy is the more accurate here.
#   Quorum prints all of these as p < .001. See also ../CompareSeveralMeans.
import csv
import numpy as np
from scipy import stats

with open("TaskAndLighting.csv", newline="") as f:
    rows = list(csv.DictReader(f))
tasks = sorted({r["task"] for r in rows})                        # alphabetical, for the descriptives
lights = sorted({r["lighting"] for r in rows})
people = list(dict.fromkeys(r["person"] for r in rows))
n = len(people)
y = np.zeros((n, len(tasks), len(lights)))
for r in rows:
    y[people.index(r["person"]), tasks.index(r["task"]), lights.index(r["lighting"])] = float(r["errors"])
full = lambda x: repr(float(x))
apa_p = lambda p: "p < .001" if p < 0.001 else f"p = {p:.3f}"

print("Data: N =", n, "subjects")
for i, a in enumerate(tasks):
    for j, b in enumerate(lights):
        x = y[:, i, j]
        print(f"  {a}, {b}: M = {x.mean():.2f}, SD = {x.std(ddof=1):.2f}, n = {n}")


def residual2(m):
    """The interaction sum of squares of a two-way table of means."""
    return ((m - m.mean(axis=1, keepdims=True) - m.mean(axis=0, keepdims=True) + m.mean()) ** 2).sum()


print("\nTwo-way repeated measures ANOVA")
grand = y.mean()
person, task, light = y.mean(axis=(1, 2)), y.mean(axis=(0, 2)), y.mean(axis=(0, 1))
cell = y.mean(axis=0)
ss_people = 4 * ((person - grand) ** 2).sum()
ss_task = n * 2 * ((task - grand) ** 2).sum()
ss_light = n * 2 * ((light - grand) ** 2).sum()
ss_cell = n * ((cell - grand) ** 2).sum() - ss_task - ss_light
ss_task_error = 2 * residual2(y.mean(axis=2))
ss_light_error = 2 * residual2(y.mean(axis=1))
ss_total = ((y - grand) ** 2).sum()
ss_cell_error = ss_total - ss_people - ss_task - ss_light - ss_cell - ss_task_error - ss_light_error
error_df = n - 1
all_error = ss_task_error + ss_light_error + ss_cell_error
effects = {"task": (ss_task, ss_task_error), "lighting": (ss_light, ss_light_error),
           "task x lighting": (ss_cell, ss_cell_error)}
mse = {}
for name, (ss, error) in effects.items():
    mse[name] = error / error_df
    f_value = ss / mse[name]
    p = stats.f.sf(f_value, 1, error_df)
    generalized = ss / (ss + ss_people + all_error)
    print(f"  {name}: F(1, {error_df}) = {f_value:.2f}, MSE = {mse[name]:.2f}, {apa_p(p)}, generalized eta squared = {generalized:.2f}")
    print("    F =", full(f_value), " MSE =", full(mse[name]), " p =", full(p), " generalized eta squared =", full(generalized))

print("\nTukey's HSD (first minus second)")


def tukey(means, order, size, mse, k):
    for i in range(k - 1):
        for j in range(i + 1, k):
            difference = means[order[i]] - means[order[j]]
            t = difference / np.sqrt(2 * mse / size)
            p = stats.studentized_range.sf(np.sqrt(2) * abs(t), k, error_df)
            print(f"  {order[i]} and {order[j]}: difference = {difference:.2f}, t({error_df}) = {t:.2f}, {apa_p(p)}   "
                  f"(difference = {full(difference)}, t = {full(t)}, p = {full(p)})")


tukey(dict(zip(tasks, task)), list(dict.fromkeys(r["task"] for r in rows)), n * 2, mse["task"], 2)
tukey(dict(zip(lights, light)), list(dict.fromkeys(r["lighting"] for r in rows)), n * 2, mse["lighting"], 2)
cells = {f"{a}.{b}": cell[i, j] for i, a in enumerate(tasks) for j, b in enumerate(lights)}
tukey(cells, list(dict.fromkeys(r["task"] + "." + r["lighting"] for r in rows)), n, mse["task x lighting"], 4)
