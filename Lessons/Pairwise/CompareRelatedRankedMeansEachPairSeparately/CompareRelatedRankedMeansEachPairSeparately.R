# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CompareRelatedRankedMeansEachPairSeparately.R
#
# Quorum's sequence for this design (GetPairwiseTest with Nonparametric(true)
# and TestEachPairSeparately(true)): a Wilcoxon signed-rank test for each pair
# of weeks, with Bonferroni's correction (each p multiplied by the number of
# pairs, up to 1). No checks or omnibus test run first.
# Quorum always uses the normal approximation: zero differences are dropped,
# tied absolute differences get average ranks, the variance is reduced by the
# tie term, and the continuity correction is 0.5:
#     z = (|W - n(n + 1)/4| - 0.5) / sqrt(n(n + 1)(2n + 1)/24 - sum(t^3 - t)/48)
# R's wilcox.test(paired = TRUE, exact = FALSE, correct = TRUE) uses the same
# approximation; it reports V rather than z, so z is computed here from the
# formula and its p checked against wilcox.test's. r is Rosenthal's r, z / sqrt(n),
# with n the number of nonzero differences.
# Each number is printed rounded, as in Quorum's summary, and in full.

frame <- read.csv("RecallOverWeeks.csv", stringsAsFactors = TRUE)
full <- function(x) sprintf("%.17g", x)
format_p <- function(p) if (p < 0.001) "< .001" else paste("=", sub("^0", "", sprintf("%.3f", p)))
format_r <- function(r) sub("^0", "", sprintf("%.2f", r))
wide <- reshape(frame, idvar = "person", timevar = "week", direction = "wide")
weeks <- levels(frame$week)                    # Week1 to Week4
pairs <- combn(weeks, 2)
m <- ncol(pairs)

cat("Data: N =", nrow(frame), "rows,", nrow(wide), "people\n")
for (w in weeks) cat(sprintf("  %s: median = %.2f\n", w, median(wide[[paste0("recall.", w)]])))

cat("\nPairwise Wilcoxon signed-rank tests (normal approximation, continuity correction), Bonferroni correction\n")
for (k in seq_len(m)) {
    a <- wide[[paste0("recall.", pairs[1, k])]]
    b <- wide[[paste0("recall.", pairs[2, k])]]
    d <- a - b
    d <- d[d != 0]
    n <- length(d)
    ranks <- rank(abs(d))
    W <- min(sum(ranks[d > 0]), sum(ranks[d < 0]))
    ties <- table(ranks)
    variance <- n * (n + 1) * (2 * n + 1) / 24 - sum(ties^3 - ties) / 48
    z <- (abs(W - n * (n + 1) / 4) - 0.5) / sqrt(variance)
    p <- 2 * pnorm(-z)
    check <- suppressWarnings(wilcox.test(a, b, paired = TRUE, exact = FALSE, correct = TRUE))$p.value
    adjusted <- min(1, p * m)
    r <- z / sqrt(n)
    cat(sprintf("  %s and %s: z = %.2f, p %s, r = %s   (n = %d)\n", pairs[1, k], pairs[2, k], z, format_p(adjusted), format_r(r), n))
    cat("    z =", full(z), "\n")
    cat("    p (unadjusted) =", full(p), "  wilcox.test:", full(check), "\n")
    cat("    p (Bonferroni) =", full(adjusted), "\n")
    cat("    r =", full(r), "\n")
}
