# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CompareSeveralCategories.R
#
# Quorum's sequence for this design: one categorical input and one
# categorical output, so a chi-squared test of independence (year by major)
# with Cramer's V = sqrt(chi-squared / (N (k - 1))), k the smaller of the
# table's rows and columns, and its 95% confidence interval from the
# noncentral chi-squared distribution (the noncentralities lambda at which
# the observed chi-squared is the 97.5th and the 2.5th percentile, 0 if even
# the central distribution can't reach it, then sqrt(lambda / (N (k - 1)))),
# and a check that every expected count is at least 5. After it, pairwise
# chi-squared tests of independence (no continuity correction) for each pair
# of years, with a Bonferroni correction (p times the 3 pairs, at most 1).
# Each number is printed rounded, as in Quorum's summary, and in full.

frame <- read.csv("CourseChoices.csv", stringsAsFactors = TRUE)
tab <- table(frame$year, frame$major)
n <- sum(tab)
full <- function(x) sprintf("%.17g", x)
apa_p <- function(p) if (p < 0.001) "< 0.001" else sprintf("= %.3f", p)

cat("Data: N =", n, "\n")
for (y in rownames(tab)) for (m in colnames(tab))
    cat(sprintf("  %s, %s: n = %d (%.1f%%)\n", y, m, tab[y, m], 100 * tab[y, m] / sum(tab[y, ])))

# The noncentrality at which P(chi-squared' <= x) equals target.
lambda_for <- function(x, df, target) {
    if (pchisq(x, df) < target) return(0)
    high <- max(1, x)
    while (pchisq(x, df, ncp = high) > target) high <- high * 2
    uniroot(function(l) pchisq(x, df, ncp = l) - target, c(0, high), tol = 1e-14)$root
}

cat("\nChi-squared test of independence (year by major)\n")
ch <- chisq.test(tab, correct = FALSE)
k <- min(dim(tab))
v <- sqrt(ch$statistic / (n * (k - 1)))
low <- sqrt(lambda_for(ch$statistic, ch$parameter, 0.975) / (n * (k - 1)))
high <- sqrt(lambda_for(ch$statistic, ch$parameter, 0.025) / (n * (k - 1)))
cat(sprintf("  chi-squared(%d, N = %d) = %.2f, p = %.3f, V = %.2f, 95%% CI [%.2f, %.2f]\n",
            ch$parameter, n, ch$statistic, ch$p.value, v, low, high))
cat("  chi-squared =", full(ch$statistic), "\n")
cat("  p =", full(ch$p.value), "\n")
cat("  V =", full(v), "\n")
cat("  95% CI =", full(low), "to", full(high), "\n")
cat(sprintf("  smallest expected count = %s; cells expecting fewer than 5: %d of %d\n",
            full(min(ch$expected)), sum(ch$expected < 5), length(ch$expected)))

cat("\nPairwise chi-squared tests of independence, Bonferroni correction\n")
years <- rownames(tab)
pairs <- combn(years, 2)
for (j in seq_len(ncol(pairs))) {
    # R warns that some expected counts in a pair's table are below 5;
    # Quorum checks expected counts only for the overall test.
    pc <- suppressWarnings(chisq.test(tab[pairs[, j], ], correct = FALSE))
    adjusted <- min(1, pc$p.value * ncol(pairs))
    cat(sprintf("  %s and %s: chi-squared(%d) = %.2f, adjusted p %s   (chi-squared = %s, p = %s, adjusted p = %s)\n",
                pairs[1, j], pairs[2, j], pc$parameter, pc$statistic, apa_p(adjusted),
                full(pc$statistic), full(pc$p.value), full(adjusted)))
}
