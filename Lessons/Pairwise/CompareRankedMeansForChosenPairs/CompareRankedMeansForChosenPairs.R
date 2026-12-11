# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CompareRankedMeansForChosenPairs.R
#
# Quorum's sequence for this design (GetPairwiseTest, ranked output, with
# CorrectForChosenPairs(true)): Dunn's test for every pair of clinics, with
# a Bonferroni correction for the three pairs. No checks run first. All 90
# ratings are ranked together (ties get the average rank). Written here
# from the formula (Dunn, 1964), with the tie correction:
#     z = (mean rank 1 - mean rank 2) /
#         sqrt((N (N + 1) / 12 - sum(t^3 - t) / (12 (N - 1))) (1/n1 + 1/n2))
#     p = 2 (1 - Phi(|z|)), times 3 pairs (at most 1).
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
ranks <- rank(frame$rating)
meanRanks <- tapply(ranks, frame$clinic, mean)
sizes <- tapply(ranks, frame$clinic, length)
ties <- table(frame$rating)
tieTerm <- sum(ties^3 - ties) / (12 * (n - 1))

cat("Data: N =", n, "\n")
for (g in groups) {
    x <- frame$rating[frame$clinic == g]
    cat(sprintf("  %s: Mdn = %.2f, mean rank = %.2f, n = %d   (mean rank %s)\n", g, median(x), meanRanks[[g]], length(x), full(meanRanks[[g]])))
}

cat("\nDunn's test (tie correction), Bonferroni correction\n")
for (k in seq_len(ncol(pairs))) {
    a <- pairs[1, k]; b <- pairs[2, k]
    difference <- meanRanks[[a]] - meanRanks[[b]]
    z <- difference / sqrt((n * (n + 1) / 12 - tieTerm) * (1 / sizes[[a]] + 1 / sizes[[b]]))
    p <- 2 * pnorm(-abs(z))
    adjusted <- min(1, p * ncol(pairs))
    cat(sprintf("  %s and %s: difference = %.2f, z = %.2f, p %s\n", a, b, difference, z, p3(adjusted)))
    cat("      difference =", full(difference), " z =", full(z), " p =", full(adjusted), " unadjusted p =", full(p), "\n")
}
