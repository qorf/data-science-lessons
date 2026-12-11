# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CompareTwoRelatedCategories.R
#
# Quorum's sequence for this design: each person measured twice (time:
# Before, After) on an output with two categories (result: Fail, Pass), so
# McNemar's test on the Before-by-After table, without a continuity
# correction: chi-squared = (b - c)^2 / (b + c) with 1 degree of freedom,
# b and c the two counts of people who changed. (R's mcnemar.test applies
# the correction by default, so correct = FALSE is set here.)
# Each number is printed rounded, as in Quorum's summary, and in full.

frame <- read.csv("SkillsCheck.csv", stringsAsFactors = TRUE)
full <- function(x) sprintf("%.17g", x)

cat("Data: N =", length(unique(frame$person)), "subjects\n")
counts <- table(frame$time, frame$result)
for (t in rownames(counts)) for (r in colnames(counts))
    cat(sprintf("  %s, %s: n = %d (%.1f%%)\n", t, r, counts[t, r], 100 * counts[t, r] / sum(counts[t, ])))

before <- frame[frame$time == "Before", ]
after <- frame[frame$time == "After", ]
before <- before[order(before$person), ]
after <- after[order(after$person), ]
stopifnot(identical(as.character(before$person), as.character(after$person)))
paired <- table(Before = before$result, After = after$result)
cat("\nBefore (rows) by After (columns)\n")
print(paired)

cat("\nMcNemar's test, no continuity correction\n")
m <- mcnemar.test(paired, correct = FALSE)
cat(sprintf("  chi-squared(%d) = %.2f, p = %.3f   (chi-squared = %s, p = %s)\n",
            m$parameter, m$statistic, m$p.value, full(m$statistic), full(m$p.value)))
