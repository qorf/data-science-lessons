# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CompareRankedMeansEachPairSeparately.R
#
# Quorum's sequence for this design (GetPairwiseTest, ranked output, with
# TestEachPairSeparately(true)): a Mann-Whitney U test for each pair of
# clinics, on that pair's rows alone (ranked within the pair), with the
# normal approximation, the tie correction and the continuity correction
# (wilcox.test with exact = FALSE), and a Bonferroni correction for the
# three pairs. No checks run first. Quorum reports the smaller of the two
# U values, and Rosenthal's r = |z| / sqrt(n1 + n2), where
#     z = (U - n1 n2 / 2 + 0.5) / sqrt(n1 n2 / 12 ((N + 1) - sum(t^3 - t) / (N (N - 1))))
# over the pair's N = n1 + n2 ratings and their tied groups (U is the
# smaller U, so it is below n1 n2 / 2 and the continuity correction adds
# 0.5). Quorum takes the clinics in the order they first appear in the data
# (North, East, West). Each number is printed rounded, as in Quorum's
# summary, and in full.

frame <- read.csv("SatisfactionRatings.csv")
frame$clinic <- factor(frame$clinic, levels = unique(frame$clinic))   # North, East, West
groups <- levels(frame$clinic)
pairs <- combn(groups, 2)
full <- function(x) sprintf("%.17g", x)
p3 <- function(p) if (p < 0.001) "< .001" else sprintf("= %.3f", p)
p2 <- function(r) sub("^0", "", sprintf("%.2f", r))

cat("Data: N =", nrow(frame), "\n")
for (g in groups) {
    x <- frame$rating[frame$clinic == g]
    cat(sprintf("  %s: Mdn = %.2f, n = %d\n", g, median(x), length(x)))
}

cat("\nPairwise Mann-Whitney U tests, Bonferroni correction\n")
for (k in seq_len(ncol(pairs))) {
    a <- frame$rating[frame$clinic == pairs[1, k]]
    b <- frame$rating[frame$clinic == pairs[2, k]]
    test <- wilcox.test(a, b, exact = FALSE, correct = TRUE)
    n1 <- length(a); n2 <- length(b); N <- n1 + n2
    u <- min(test$statistic, n1 * n2 - test$statistic)
    ties <- table(c(a, b))
    z <- (u - n1 * n2 / 2 + 0.5) / sqrt(n1 * n2 / 12 * ((N + 1) - sum(ties^3 - ties) / (N * (N - 1))))
    r <- abs(z) / sqrt(N)
    adjusted <- min(1, test$p.value * ncol(pairs))
    cat(sprintf("  %s and %s: U = %.2f, p %s, r = %s\n", pairs[1, k], pairs[2, k], u, p3(adjusted), p2(r)))
    cat("      U =", full(u), " z =", full(z), " p =", full(adjusted), " unadjusted p =", full(test$p.value),
        " p from z =", full(2 * pnorm(-abs(z))), " r =", full(r), "\n")
}
