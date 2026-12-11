# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript GoodnessOfFit.R
#
# Quorum's sequence for this design: one categorical output and no inputs,
# so a chi-squared goodness-of-fit test against equal frequencies, with
# Cohen's w = sqrt(chi-squared / N) and its 95% confidence interval from the
# noncentral chi-squared distribution: the noncentralities lambda at which
# the observed chi-squared is the 97.5th and the 2.5th percentile (0 if even
# the central distribution can't reach it), then sqrt(lambda / N).
# Each number is printed rounded, as in Quorum's summary, and in full.

frame <- read.csv("CourseChoices.csv", stringsAsFactors = TRUE)
counts <- table(frame$major)
n <- sum(counts)
full <- function(x) sprintf("%.17g", x)

cat("Data: N =", n, "\n")
for (m in names(counts)) cat(sprintf("  %s: n = %d (%.1f%%)\n", m, counts[[m]], 100 * counts[[m]] / n))

# The noncentrality at which P(chi-squared' <= x) equals target.
lambda_for <- function(x, df, target) {
    if (pchisq(x, df) < target) return(0)
    high <- max(1, x)
    while (pchisq(x, df, ncp = high) > target) high <- high * 2
    uniroot(function(l) pchisq(x, df, ncp = l) - target, c(0, high), tol = 1e-14)$root
}

cat("\nChi-squared goodness-of-fit test (equal frequencies)\n")
gof <- chisq.test(counts)
w <- sqrt(gof$statistic / n)
low <- sqrt(lambda_for(gof$statistic, gof$parameter, 0.975) / n)
high <- sqrt(lambda_for(gof$statistic, gof$parameter, 0.025) / n)
cat(sprintf("  chi-squared(%d, N = %d) = %.2f, p = %.3f, w = %.2f, 95%% CI [%.2f, %.2f]\n",
            gof$parameter, n, gof$statistic, gof$p.value, w, low, high))
cat("  chi-squared =", full(gof$statistic), "\n")
cat("  p =", full(gof$p.value), "\n")
cat("  w =", full(w), "\n")
cat("  95% CI =", full(low), "to", full(high), "\n")
