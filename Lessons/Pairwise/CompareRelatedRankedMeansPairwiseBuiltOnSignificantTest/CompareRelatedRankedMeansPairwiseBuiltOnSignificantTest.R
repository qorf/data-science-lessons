# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CompareRelatedRankedMeansPairwiseBuiltOnSignificantTest.R
#
# Quorum's sequence for this design (GetPairwiseTest with Nonparametric(true),
# CorrectForChosenPairs(true) and BuildOnSignificantTest(true)): the
# Conover-Iman test for related samples with Bonferroni's correction.
# Each person's four weeks are ranked 1 to 4 (ties get average ranks). With
# A the sum of all squared ranks and R_j each week's rank sum (Conover 1999),
#     standard error = sqrt(2 (n A - sum R_j^2) / ((n - 1)(k - 1)))
#     t = (R_i - R_j) / standard error, on (n - 1)(k - 1) degrees of freedom,
# two-sided, and each p is multiplied by the number of pairs, up to 1.
# These data have three people with tied weeks, so A (748.5) is less than its
# untied value nk(k + 1)(2k + 1)/6 (750). Quorum's printed t values (1.87,
# 5.00, 7.47, ...) match A from the actual ranks; the untied value would give
# 1.85, 4.95, 7.38. No checks or Friedman test run first.
# The Friedman statistic is printed only because the library's form of the
# standard error uses it; the two forms are algebraically the same.
# Each number is printed rounded, as in Quorum's summary, and in full.

frame <- read.csv("RecallOverWeeks.csv", stringsAsFactors = TRUE)
full <- function(x) sprintf("%.17g", x)
format_p <- function(p) if (p < 0.001) "< .001" else paste("=", sub("^0", "", sprintf("%.3f", p)))
wide <- reshape(frame, idvar = "person", timevar = "week", direction = "wide")
weeks <- levels(frame$week)                    # Week1 to Week4
ranks <- t(apply(as.matrix(wide[, paste0("recall.", weeks)]), 1, rank))
colnames(ranks) <- weeks
n <- nrow(ranks)
k <- ncol(ranks)
rankSums <- colSums(ranks)
pairs <- combn(weeks, 2)
m <- ncol(pairs)

cat("Data: N =", nrow(frame), "rows,", n, "people\n")
for (w in weeks) cat(sprintf("  %s: rank sum = %.2f\n", w, rankSums[w]))

A <- sum(ranks^2)
C <- n * k * (k + 1)^2 / 4
friedman <- (k - 1) * (sum(rankSums^2) - n * C) / (A - C)
cat("\n  A =", full(A), "\n")
cat("  Friedman statistic (tie-corrected) =", full(friedman), "  friedman.test:",
    full(friedman.test(ranks)$statistic), "\n")
error <- sqrt(2 * (n * A - sum(rankSums^2)) / ((n - 1) * (k - 1)))
df <- (n - 1) * (k - 1)

cat("\nConover-Iman test for related samples, Bonferroni correction (standard error =", full(error), ")\n")
for (c in seq_len(m)) {
    difference <- rankSums[pairs[1, c]] - rankSums[pairs[2, c]]
    t <- difference / error
    p <- 2 * pt(-abs(t), df)
    adjusted <- min(1, p * m)
    cat(sprintf("  %s and %s: difference = %.2f, t(%d) = %.2f, p %s\n", pairs[1, c], pairs[2, c], difference, df, t, format_p(adjusted)))
    cat("    difference =", full(difference), "\n")
    cat("    t =", full(t), "\n")
    cat("    p (unadjusted) =", full(p), "\n")
    cat("    p (Bonferroni) =", full(adjusted), "\n")
}
