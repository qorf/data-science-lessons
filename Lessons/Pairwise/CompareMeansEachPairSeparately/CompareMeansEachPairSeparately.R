# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CompareMeansEachPairSeparately.R
#
# Quorum's sequence for this design (GetPairwiseTest with
# TestEachPairSeparately(true) and AssumeEqualVariances(true)): a Student's
# t-test for each pair of methods, using the pooled standard deviation of
# all four groups (error df = N - k = 76), with a Bonferroni correction for
# the six pairs. This is pairwise.t.test's default (pool.sd = TRUE), not a
# two-group t-test on each pair's rows alone (df = 38). No checks run first.
# Quorum takes the methods in the order they first appear in the data and
# reports each difference as the first method's mean minus the second's.
# Each number is printed rounded, as in Quorum's summary, and in full.
#
# Three differences are exactly halfway at two decimals: Lecture - Project
# is -9.415, Discussion - Project -1.965 and Project - Online 11.185. Which
# way each prints depends on the last bits of the floating-point result:
# Quorum prints -9.41, -1.97 and 11.18; R's means give -9.4150000000000063,
# -1.9650000000000034 and 11.185000000000002, so this script prints -9.42,
# -1.97 and 11.19. The numbers are the same; only the last bits differ.

frame <- read.csv("TeachingMethods.csv")
frame$method <- factor(frame$method, levels = unique(frame$method))   # Lecture, Discussion, Project, Online
groups <- levels(frame$method)
pairs <- combn(groups, 2)
full <- function(x) sprintf("%.17g", x)
p3 <- function(p) if (p < 0.001) "< .001" else sprintf("= %.3f", p)

cat("Data: N =", nrow(frame), "\n")
for (g in groups) {
    x <- frame$score[frame$method == g]
    cat(sprintf("  %s: M = %.2f, SD = %.2f, n = %d\n", g, mean(x), sd(x), length(x)))
}

# The pooled variance: the within-group sum of squares over N - k
means <- tapply(frame$score, frame$method, mean)
sizes <- tapply(frame$score, frame$method, length)
df <- nrow(frame) - length(groups)
mse <- sum((frame$score - means[frame$method])^2) / df
cat(sprintf("\nPooled variance (mean square error) = %.2f, df = %d   (%s)\n", mse, df, full(mse)))

# pairwise.t.test computes the same p values; used here as a check
check <- pairwise.t.test(frame$score, frame$method, pool.sd = TRUE, p.adjust.method = "bonferroni")$p.value

cat("\nPairwise Student's t-tests, pooled standard deviation, Bonferroni correction\n")
for (k in seq_len(ncol(pairs))) {
    a <- pairs[1, k]; b <- pairs[2, k]
    difference <- means[[a]] - means[[b]]
    t <- difference / sqrt(mse * (1 / sizes[[a]] + 1 / sizes[[b]]))
    p <- 2 * pt(-abs(t), df)
    adjusted <- min(1, p * ncol(pairs))
    cat(sprintf("  %s and %s: difference = %.2f, t(%d) = %.2f, p %s\n", a, b, difference, df, t, p3(adjusted)))
    cat("      difference =", full(difference), " t =", full(t), " p =", full(adjusted), " unadjusted p =", full(p), "\n")
    cat("      pairwise.t.test's p =", full(if (b %in% rownames(check) && a %in% colnames(check)) check[b, a] else check[a, b]), "\n")
}
