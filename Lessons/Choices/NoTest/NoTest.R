# The same program as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript NoTest.R
#
# Quorum's design here has a categorical input (program), a numerical input
# (pretest) and a numerical output (posttest). Quorum chooses no test for it
# and runs nothing: mixing categorical inputs with numerical ones needs the
# categories turned into numbers (encoding), which its standard library
# doesn't have yet. So this script, like Main.quorum, only loads the data,
# states the design and gives Quorum's reason. It calculates no statistics:
# there are no numbers to compare.

frame <- read.csv("PretestPosttest.csv")
design <- c(program = "categorical input", pretest = "numerical input", posttest = "numerical output")
missing <- setdiff(names(design), names(frame))
if (length(missing) > 0) stop("Missing columns: ", paste(missing, collapse = ", "))

cat("Design:\n")
for (column in names(design)) cat(sprintf("  %s: %s\n", column, design[[column]]))
reason <- "Mixing categorical inputs with numerical or ranked ones needs the categories turned into numbers (encoding), which isn't here yet."
cat("\nNo test: ", reason, "\n", sep = "")
cat(reason, "\n", sep = "")
