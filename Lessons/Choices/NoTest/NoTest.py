# The same program as SourceCode/Main.quorum, in Python, for checking by hand.
# No packages needed. Run from this folder:
#     python3 NoTest.py
#
# Quorum's design here has a categorical input (program), a numerical input
# (pretest) and a numerical output (posttest). Quorum chooses no test for it
# and runs nothing: mixing categorical inputs with numerical ones needs the
# categories turned into numbers (encoding), which its standard library
# doesn't have yet. So this script, like Main.quorum, only loads the data,
# states the design and gives Quorum's reason. It calculates no statistics:
# there are no numbers to compare.
import csv

with open("PretestPosttest.csv", newline="") as f:
    rows = list(csv.DictReader(f))
design = {"program": "categorical input", "pretest": "numerical input", "posttest": "numerical output"}
missing = [column for column in design if column not in rows[0]]
if missing:
    raise SystemExit("Missing columns: " + ", ".join(missing))

print("Design:")
for column, role in design.items():
    print(f"  {column}: {role}")
reason = "Mixing categorical inputs with numerical or ranked ones needs the categories turned into numbers (encoding), which isn't here yet."
print("\nNo test:", reason)
print(reason)
