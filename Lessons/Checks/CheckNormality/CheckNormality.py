# The same analysis as SourceCode/Main.quorum, in Python, for checking by hand.
# Needs NumPy and SciPy (pip install numpy scipy). Run from this folder:
#     python3 CheckNormality.py
#
# Quorum runs one step for this design: the Shapiro-Wilk test of normality
# on hours (no categorical input, so one test on all 40 values).
# Each number is printed rounded, as in Quorum's summary, and in full.
import csv
import numpy as np
from scipy import stats

with open("SleepHours.csv", newline="") as f:
    rows = list(csv.DictReader(f))
hours = np.array([float(r["hours"]) for r in rows])
full = lambda x: repr(float(x))

print(f"Data: N = {len(hours)}, M = {hours.mean():.2f}, SD = {hours.std(ddof=1):.2f}")

print("\nShapiro-Wilk test of normality, hours")
w, p = stats.shapiro(hours)
print(f"  W = {w:.2f}, p = {p:.3f}   (W = {full(w)}, p = {full(p)})")
