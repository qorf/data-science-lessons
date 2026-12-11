# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CompareRelatedRankedMeansPairwise.R
#
# Quorum's sequence for this design (GetPairwiseTest with Nonparametric(true),
# default correction): Nemenyi's test for related samples. Each person's four
# weeks are ranked 1 to 4 (ties get average ranks), and each pair's difference
# in mean ranks is divided by sqrt(k(k + 1) / (6n)); sqrt(2) times that z is
# compared with the studentized range distribution for k groups and infinite
# degrees of freedom, which already corrects for the number of pairs.
# No checks or Friedman test run first.
# R's ptukey and SciPy's studentized_range agree to about 1e-12 except far in
# the tail: for Week1 and Week4 (p near 2.6e-7) they differ by about 2.5e-8
# relative. Integrating the range distribution directly (in a scratch check,
# not in this script) gave 2.5863113655e-07, closer to SciPy's; Quorum shows
# only "p < .001" there.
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

cat("Data: N =", nrow(frame), "rows,", n, "people\n")
for (w in weeks) cat(sprintf("  %s: mean rank = %.2f   (%s)\n", w, meanRanks[w], full(meanRanks[w])))

error <- sqrt(k * (k + 1) / (6 * n))
cat("\nNemenyi's test for related samples (standard error =", full(error), ")\n")
for (c in seq_len(ncol(pairs))) {
    difference <- meanRanks[pairs[1, c]] - meanRanks[pairs[2, c]]
    z <- difference / error
    p <- ptukey(sqrt(2) * abs(z), k, Inf, lower.tail = FALSE)
    cat(sprintf("  %s and %s: difference = %.2f, p %s\n", pairs[1, c], pairs[2, c], difference, format_p(p)))
    cat("    difference =", full(difference), "\n")
    cat("    z =", full(z), "\n")
    cat("    p =", full(p), "\n")
}
