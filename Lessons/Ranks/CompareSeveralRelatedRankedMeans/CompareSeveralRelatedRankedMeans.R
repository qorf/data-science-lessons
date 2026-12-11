# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CompareSeveralRelatedRankedMeans.R
#
# Quorum's sequence for this design (set to compare ranks, Nonparametric):
# each week's median and interquartile range (quartiles by R's default,
# type 7), then a Friedman test with Kendall's W = chi-squared / (n (k - 1)),
# then Nemenyi's pairwise test for related samples, written here from the
# formula: each person's measurements are ranked, z = (difference of mean
# ranks) / sqrt(k (k + 1) / (6 n)), q = |z| sqrt(2), and p from the studentized
# range with k groups and infinite degrees of freedom (the same as PMCMRplus's
# frdAllPairsNemenyiTest). ptukey and SciPy's studentized range compute that
# integral differently; their p values agree to 1e-10 (relative) or better here, and
# to about 3e-8 for the smallest (Week1 and Week4, p near 2.6e-07). Each number
# is printed rounded, as in Quorum's summary, and in full.

frame <- read.csv("RecallOverWeeks.csv", stringsAsFactors = TRUE)
weeks <- levels(frame$week)               # Week1 to Week4
wide <- reshape(frame, idvar = "person", timevar = "week", direction = "wide")
recall <- as.matrix(wide[, paste0("recall.", weeks)])
colnames(recall) <- weeks
n <- nrow(recall); k <- ncol(recall)
full <- function(x) sprintf("%.17g", x)
pvalue <- function(p) if (p < 0.001) "p < .001" else sprintf("p = %.3f", p)   # as Quorum shows p

cat("Data: N =", n, "subjects\n")
for (w in weeks) {
    x <- recall[, w]
    cat(sprintf("  %s: Mdn = %.2f, IQR = %.2f, n = %d   (Mdn = %s, IQR = %s)\n", w, median(x), IQR(x), length(x), full(median(x)), full(IQR(x))))
}

cat("\nFriedman test\n")
fr <- friedman.test(recall)
kendall <- unname(fr$statistic) / (n * (k - 1))
cat(sprintf("  chi-squared(%d) = %.2f, %s, W = %.2f\n", fr$parameter, fr$statistic, pvalue(fr$p.value), kendall))
cat("  chi-squared =", full(fr$statistic), "\n")
cat("  p =", full(fr$p.value), "\n")
cat("  Kendall's W =", full(kendall), "\n")

cat("\nNemenyi's test for related samples\n")
ranks <- t(apply(recall, 1, rank))        # each person's measurements ranked
for (i in 1:(k - 1)) for (j in (i + 1):k) {
    difference <- mean(ranks[, i]) - mean(ranks[, j])
    q <- abs(difference) / sqrt(k * (k + 1) / (6 * n)) * sqrt(2)
    p <- ptukey(q, k, Inf, lower.tail = FALSE)
    cat(sprintf("  %s and %s: difference = %.2f, %s   (difference = %s, p = %s)\n", weeks[i], weeks[j], difference, pvalue(p), full(difference), full(p)))
}
