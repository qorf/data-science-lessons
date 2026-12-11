# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CompareRankedMeansPairwise.R
#
# Quorum's sequence for this design (GetPairwiseTest, ranked output, no
# options): Nemenyi's test for every pair of clinics. No checks run first.
# All 90 ratings are ranked together (ties get the average rank). Because
# the ratings have ties, Quorum uses the chi-squared form with a tie
# correction (as PMCMRplus's kwAllPairsNemenyiTest with dist = "Chisquare"
# does), written here from the formula:
#     z = (mean rank 1 - mean rank 2) / sqrt(N (N + 1) / 12 (1/n1 + 1/n2))
#     C = 1 - sum(t^3 - t) / (N^3 - N), over the tied groups of ratings
#     chi-squared = z^2 / C, p = upper tail of chi-squared with k - 1 df.
# Quorum reports the difference in mean ranks and p. Quorum takes the
# clinics in the order they first appear in the data (North, East, West)
# and reports each difference as the first clinic's mean rank minus the
# second's. Each number is printed rounded, as in Quorum's summary, and in
# full.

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
correction <- 1 - sum(ties^3 - ties) / (n^3 - n)

cat("Data: N =", n, "\n")
for (g in groups) {
    x <- frame$rating[frame$clinic == g]
    cat(sprintf("  %s: Mdn = %.2f, mean rank = %.2f, n = %d   (mean rank %s)\n", g, median(x), meanRanks[[g]], length(x), full(meanRanks[[g]])))
}
cat(sprintf("\nTie correction C = %.4f   (%s)\n", correction, full(correction)))

cat("\nNemenyi's test (chi-squared form, tie correction)\n")
for (k in seq_len(ncol(pairs))) {
    a <- pairs[1, k]; b <- pairs[2, k]
    difference <- meanRanks[[a]] - meanRanks[[b]]
    z <- difference / sqrt(n * (n + 1) / 12 * (1 / sizes[[a]] + 1 / sizes[[b]]))
    chi <- z^2 / correction
    p <- pchisq(chi, length(groups) - 1, lower.tail = FALSE)
    cat(sprintf("  %s and %s: difference = %.2f, p %s\n", a, b, difference, p3(p)))
    cat("      difference =", full(difference), " chi-squared =", full(chi), " p =", full(p), "\n")
}
