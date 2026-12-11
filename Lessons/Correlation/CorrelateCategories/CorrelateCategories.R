# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CorrelateCategories.R
#
# Quorum's sequence for this design (GetCorrelation with a categorical input
# and a categorical output): the counts of each major within each year, with
# each count's percentage of its year, then the chi-squared test of
# independence (no continuity correction) with Cramér's V,
# sqrt(chi-squared / (N (k - 1))) for the smaller number of levels k. V's 95%
# confidence interval inverts the noncentral chi-squared distribution: the
# noncentralities lambda at which the observed chi-squared is the 97.5th and
# 2.5th percentile (0 if even the central distribution is below that), each
# turned into sqrt(lambda / (N (k - 1))) (Smithson, 2003). Last, whether every
# expected count was at least 5. Each number is printed rounded, as in
# Quorum's summary, and in full.

frame <- read.csv("CourseChoices.csv", stringsAsFactors = TRUE)
full <- function(x) sprintf("%.17g", x)
counts <- table(frame$year, frame$major)
N <- sum(counts)

cat("Data: N =", N, "\n")
for (y in rownames(counts)) for (m in colnames(counts)) {
    cat(sprintf("  %s, n = %d (%.1f%%) in %s\n", m, counts[y, m], 100 * counts[y, m] / sum(counts[y, ]), y))
}

cat("\nChi-squared test of independence, year and major\n")
ch <- chisq.test(counts, correct = FALSE)
k <- min(dim(counts))
v <- sqrt(unname(ch$statistic) / (N * (k - 1)))
lambda <- function(x, df, target) {
    if (pchisq(x, df) < target) return(0)
    high <- max(1, x)
    while (pchisq(x, df, ncp = high) > target) high <- high * 2
    uniroot(function(l) pchisq(x, df, ncp = l) - target, c(0, high), tol = 1e-14)$root
}
x <- unname(ch$statistic)
bounds <- sqrt(c(lambda(x, ch$parameter, 0.975), lambda(x, ch$parameter, 0.025)) / (N * (k - 1)))
cat(sprintf("  chi-squared(%d, N = %d) = %.2f, p = %.3f, V = %.2f, 95%% CI [%.2f, %.2f]\n",
            ch$parameter, N, x, ch$p.value, v, bounds[1], bounds[2]))
cat("  chi-squared =", full(x), "\n")
cat("  p =", full(ch$p.value), "\n")
cat("  V =", full(v), "\n")
cat("  95% CI =", full(bounds[1]), "to", full(bounds[2]), "\n")
cat(sprintf("  smallest expected count = %s; cells expecting fewer than 5: %d of %d\n",
            full(min(ch$expected)), sum(ch$expected < 5), length(ch$expected)))
