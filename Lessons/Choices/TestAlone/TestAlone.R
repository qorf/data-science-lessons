# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript TestAlone.R
#
# Quorum's sequence for this design, with IncludeAssumptionChecks(false) and
# IncludePairwise(false): the mean and standard deviation of score in each
# method, then the one-way ANOVA alone (equal variances assumed) with its mean
# square error, eta squared and eta squared's 95% confidence interval. No
# checks run before the test and no pairwise comparisons after it. The
# interval inverts the noncentral F distribution (Steiger, 2004): the
# noncentralities lambda at which the observed F is the 97.5th and 2.5th
# percentile (0 if even the central F is below that), each turned into
# lambda / (lambda + df1 + df2 + 1). Each number is printed rounded, as in
# Quorum's summary, and in full.

frame <- read.csv("TeachingMethods.csv", stringsAsFactors = TRUE)
full <- function(x) sprintf("%.17g", x)

cat("Data: N =", nrow(frame), "\n")
for (g in levels(frame$method)) {
    x <- frame$score[frame$method == g]
    cat(sprintf("  %s: M = %.2f, SD = %.2f, n = %d   (M = %s, SD = %s)\n", g, mean(x), sd(x), length(x), full(mean(x)), full(sd(x))))
}

cat("\nOne-way ANOVA, score by method\n")
a <- anova(lm(score ~ method, frame))
f <- a$`F value`[1]; df1 <- a$Df[1]; df2 <- a$Df[2]; p <- a$`Pr(>F)`[1]
mse <- a$`Mean Sq`[2]
eta <- a$`Sum Sq`[1] / sum(a$`Sum Sq`)
lambda <- function(f, df1, df2, target) {
    if (pf(f, df1, df2) < target) return(0)
    high <- max(1, f * df1)
    while (pf(f, df1, df2, ncp = high) > target) high <- high * 2
    uniroot(function(l) pf(f, df1, df2, ncp = l) - target, c(0, high), tol = 1e-14)$root
}
# R's noncentral F (pf with ncp, AS 226) stops summing at an error of about
# 1e-9 and SciPy's (Boost) differs from it there, so this interval's bounds
# agree with TestAlone.py to about 1e-8 relative, not to full precision.
bounds <- sapply(c(0.975, 0.025), function(target) { l <- lambda(f, df1, df2, target); l / (l + df1 + df2 + 1) })
cat(sprintf("  F(%d, %d) = %.2f, MSE = %.2f, p = %.3g, eta squared = %.2f, 95%% CI [%.2f, %.2f]\n",
            df1, df2, f, mse, p, eta, bounds[1], bounds[2]))
cat("  F =", full(f), "\n")
cat("  MSE =", full(mse), "\n")
cat("  p =", full(p), "\n")
cat("  eta squared =", full(eta), "\n")
cat("  95% CI =", full(bounds[1]), "to", full(bounds[2]), "\n")
