# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CompareRankedMeansPairwiseBuiltOnSignificantTest.R
#
# Quorum's sequence for this design (GetPairwiseTest, ranked output, with
# CorrectForChosenPairs(true) and BuildOnSignificantTest(true)): the
# Conover-Iman test for every pair of clinics, with a Bonferroni correction
# for the three pairs. No checks run first, and the Kruskal-Wallis test is
# not reported, but its H (with the tie correction) is part of the formula.
# All 90 ratings are ranked together (ties get the average rank). Written
# here from the formula (Conover and Iman, 1979), with ties:
#     S^2 = (sum of squared ranks - N (N + 1)^2 / 4) / (N - 1)
#     t = (mean rank 1 - mean rank 2) /
#         sqrt(S^2 (N - 1 - H) / (N - k) (1/n1 + 1/n2)),  df = N - k
#     p = two-sided t probability, times 3 pairs (at most 1).
# Quorum takes the clinics in the order they first appear in the data
# (North, East, West) and reports each difference as the first clinic's mean
# rank minus the second's. Each number is printed rounded, as in Quorum's
# summary, and in full.

frame <- read.csv("SatisfactionRatings.csv")
frame$clinic <- factor(frame$clinic, levels = unique(frame$clinic))   # North, East, West
groups <- levels(frame$clinic)
pairs <- combn(groups, 2)
full <- function(x) sprintf("%.17g", x)
p3 <- function(p) if (p < 0.001) "< .001" else sprintf("= %.3f", p)

n <- nrow(frame)
k <- length(groups)
ranks <- rank(frame$rating)
meanRanks <- tapply(ranks, frame$clinic, mean)
sizes <- tapply(ranks, frame$clinic, length)
h <- unname(kruskal.test(rating ~ clinic, data = frame)$statistic)   # tie-corrected H
s2 <- (sum(ranks^2) - n * (n + 1)^2 / 4) / (n - 1)
df <- n - k

cat("Data: N =", n, "\n")
for (g in groups) {
    x <- frame$rating[frame$clinic == g]
    cat(sprintf("  %s: Mdn = %.2f, mean rank = %.2f, n = %d   (mean rank %s)\n", g, median(x), meanRanks[[g]], length(x), full(meanRanks[[g]])))
}
cat(sprintf("\nKruskal-Wallis H (tie correction) = %.2f   (%s)\n", h, full(h)))
cat(sprintf("S^2 = %.2f   (%s)\n", s2, full(s2)))

cat("\nConover-Iman test, Bonferroni correction\n")
for (j in seq_len(ncol(pairs))) {
    a <- pairs[1, j]; b <- pairs[2, j]
    difference <- meanRanks[[a]] - meanRanks[[b]]
    t <- difference / sqrt(s2 * (n - 1 - h) / df * (1 / sizes[[a]] + 1 / sizes[[b]]))
    p <- 2 * pt(-abs(t), df)
    adjusted <- min(1, p * ncol(pairs))
    cat(sprintf("  %s and %s: difference = %.2f, t(%d) = %.2f, p %s\n", a, b, difference, df, t, p3(adjusted)))
    cat("      difference =", full(difference), " t =", full(t), " p =", full(adjusted), " unadjusted p =", full(p), "\n")
}
