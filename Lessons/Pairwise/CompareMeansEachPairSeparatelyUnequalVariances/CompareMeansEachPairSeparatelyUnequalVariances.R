# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CompareMeansEachPairSeparatelyUnequalVariances.R
#
# Quorum's sequence for this design (GetPairwiseTest with
# TestEachPairSeparately(true) and AssumeEqualVariances(false)): Welch's
# t-test for each pair of sections, on that pair's rows alone, with a
# Bonferroni correction for the three pairs. No checks run first.
# Quorum takes the sections in the order they first appear in the data
# (Small, Medium, Large) and reports each difference as the first section's
# mean minus the second's. Each number is printed rounded, as in Quorum's
# summary, and in full.

frame <- read.csv("UnevenSpread.csv")
frame$section <- factor(frame$section, levels = unique(frame$section))   # Small, Medium, Large
groups <- levels(frame$section)
pairs <- combn(groups, 2)
full <- function(x) sprintf("%.17g", x)
p3 <- function(p) if (p < 0.001) "< .001" else sprintf("= %.3f", p)

cat("Data: N =", nrow(frame), "\n")
for (g in groups) {
    x <- frame$score[frame$section == g]
    cat(sprintf("  %s: M = %.2f, SD = %.2f, n = %d\n", g, mean(x), sd(x), length(x)))
}

cat("\nPairwise Welch's t-tests, Bonferroni correction\n")
for (k in seq_len(ncol(pairs))) {
    a <- frame$score[frame$section == pairs[1, k]]
    b <- frame$score[frame$section == pairs[2, k]]
    test <- t.test(a, b, var.equal = FALSE)
    difference <- mean(a) - mean(b)
    adjusted <- min(1, test$p.value * ncol(pairs))
    cat(sprintf("  %s and %s: difference = %.2f, t(%.2f) = %.2f, p %s\n", pairs[1, k], pairs[2, k], difference,
                test$parameter, test$statistic, p3(adjusted)))
    cat("      difference =", full(difference), " t =", full(test$statistic), " df =", full(test$parameter),
        " p =", full(adjusted), " unadjusted p =", full(test$p.value), "\n")
}
