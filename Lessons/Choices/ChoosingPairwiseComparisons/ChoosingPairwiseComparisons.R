# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript ChoosingPairwiseComparisons.R
#
# Quorum's sequence for this design (GetPairwiseTest on a ranked output by a
# categorical input, with CorrectForChosenPairs and BuildOnSignificantTest):
# the pairwise comparisons alone, by the Conover-Iman test with Bonferroni's
# correction (Conover and Iman, 1979). The Kruskal-Wallis H (tie corrected)
# is computed only because the test's error uses it; Quorum doesn't report
# it, and it doesn't decide whether the pairs run. Written from the formulas,
# since base R has no Conover-Iman test:
#     ranks of all N ratings together, ties given their average rank
#     S^2 = (sum of squared ranks - N (N + 1)^2 / 4) / (N - 1)
#     error = sqrt(S^2 (N - 1 - H) / (N - k) (1 / n_i + 1 / n_j))
#     t = (mean rank i - mean rank j) / error, on N - k degrees of freedom
#     p = two-sided p times the number of pairs (3), at most 1
# Pairs in the order the clinics first appear in the data: North, East, West.
# Each number is printed rounded, as in Quorum's summary, and in full.

frame <- read.csv("SatisfactionRatings.csv")
full <- function(x) sprintf("%.17g", x)
clinics <- unique(frame$clinic)                 # North, East, West
N <- nrow(frame); k <- length(clinics)
ranks <- rank(frame$rating)
H <- unname(kruskal.test(frame$rating, factor(frame$clinic))$statistic)
S2 <- (sum(ranks^2) - N * (N + 1)^2 / 4) / (N - 1)
cat("Data: N =", N, "\n")
cat("  Kruskal-Wallis H =", full(H), "\n")
cat("  S^2 =", full(S2), "\n")

cat("\nConover-Iman test with a Bonferroni correction\n")
pairs <- combn(k, 2)
df <- N - k
for (c in seq_len(ncol(pairs))) {
    i <- clinics[pairs[1, c]]; j <- clinics[pairs[2, c]]
    ri <- ranks[frame$clinic == i]; rj <- ranks[frame$clinic == j]
    difference <- mean(ri) - mean(rj)
    error <- sqrt(S2 * (N - 1 - H) / df * (1 / length(ri) + 1 / length(rj)))
    t <- difference / error
    p <- min(1, 2 * pt(-abs(t), df) * ncol(pairs))
    cat(sprintf("  %s and %s: difference = %.2f, t(%d) = %.2f, p = %.3f\n", i, j, difference, df, t, p))
    cat("    difference =", full(difference), " t =", full(t), " p =", full(p), "\n")
}
