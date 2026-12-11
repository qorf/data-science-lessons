# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CompareTwoRelatedCategoriesSeveralLevels.R
#
# Quorum's sequence for this design: each person measured twice (time:
# Before, After) on an output with three categories (confidence: Low,
# Medium, High), so the McNemar-Bowker test of symmetry on the
# Before-by-After table: chi-squared = the sum over pairs of cells i < j of
# (n_ij - n_ji)^2 / (n_ij + n_ji), with k (k - 1) / 2 = 3 degrees of freedom.
# For a table bigger than 2 x 2, R's mcnemar.test is this test.
# Each number is printed rounded, as in Quorum's summary, and in full.

frame <- read.csv("SkillsCheck.csv", stringsAsFactors = TRUE)
full <- function(x) sprintf("%.17g", x)

cat("Data: N =", length(unique(frame$person)), "subjects\n")
counts <- table(frame$time, frame$confidence)
for (t in rownames(counts)) for (r in colnames(counts))
    cat(sprintf("  %s, %s: n = %d (%.1f%%)\n", t, r, counts[t, r], 100 * counts[t, r] / sum(counts[t, ])))

levels3 <- c("Low", "Medium", "High")
before <- frame[frame$time == "Before", ]
after <- frame[frame$time == "After", ]
before <- before[order(before$person), ]
after <- after[order(after$person), ]
stopifnot(identical(as.character(before$person), as.character(after$person)))
paired <- table(Before = factor(before$confidence, levels3), After = factor(after$confidence, levels3))
cat("\nBefore (rows) by After (columns)\n")
print(paired)

cat("\nMcNemar-Bowker test of symmetry\n")
m <- mcnemar.test(paired)
cat(sprintf("  chi-squared(%d) = %.2f, p = %.3f   (chi-squared = %s, p = %s)\n",
            m$parameter, m$statistic, m$p.value, full(m$statistic), full(m$p.value)))
