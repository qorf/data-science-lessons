# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CompareRelatedRankedMeansForChosenPairs.R
#
# Quorum's sequence for this design (GetPairwiseTest with Nonparametric(true)
# and CorrectForChosenPairs(true)): Dunn's test for related samples with
# Bonferroni's correction. Each person's four weeks are ranked 1 to 4 (ties
# get average ranks); each pair's difference in mean ranks is divided by
# sqrt(k(k + 1) / (6n)) to give z, compared with the normal distribution
# (two-sided), and each p is multiplied by the number of pairs, up to 1.
# No checks or Friedman test run first.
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
meanRanks <- colMeans(ranks)
pairs <- combn(weeks, 2)
m <- ncol(pairs)

cat("Data: N =", nrow(frame), "rows,", n, "people\n")
for (w in weeks) cat(sprintf("  %s: mean rank = %.2f   (%s)\n", w, meanRanks[w], full(meanRanks[w])))

error <- sqrt(k * (k + 1) / (6 * n))
cat("\nDunn's test for related samples, Bonferroni correction (standard error =", full(error), ")\n")
for (c in seq_len(m)) {
    difference <- meanRanks[pairs[1, c]] - meanRanks[pairs[2, c]]
    z <- difference / error
    p <- 2 * pnorm(-abs(z))
    adjusted <- min(1, p * m)
    cat(sprintf("  %s and %s: difference = %.2f, z = %.2f, p %s\n", pairs[1, c], pairs[2, c], difference, z, format_p(adjusted)))
    cat("    difference =", full(difference), "\n")
    cat("    z =", full(z), "\n")
    cat("    p (unadjusted) =", full(p), "\n")
    cat("    p (Bonferroni) =", full(adjusted), "\n")
}
