# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CompareToValue.R
#
# Quorum's sequence for this design: a Shapiro-Wilk test of the output, then
# a one-sample t-test against the comparison value 8, with the mean
# difference's 95% confidence interval and Cohen's d (difference / SD) with
# its 95% interval from the noncentral t distribution (Cumming and Finch,
# 2001). Quorum reports t, the difference and d as absolute values and gives
# the direction in words ("lower than 8.00").
# Each number is printed rounded, as in Quorum's summary, and in full.

frame <- read.csv("SleepHours.csv")
x <- frame$hours
value <- 8
full <- function(x) sprintf("%.17g", x)

cat("Data: N =", nrow(frame), "\n")
cat(sprintf("  hours: M = %.2f, SD = %.2f, n = %d\n", mean(x), sd(x), length(x)))

cat("\nShapiro-Wilk test of normality\n")
s <- shapiro.test(x)
cat(sprintf("  W = %.2f, p = %.3f   (W = %s, p = %s)\n", s$statistic, s$p.value, full(s$statistic), full(s$p.value)))

# The interval on d: the noncentralities at which the observed |t| sits at the
# 97.5% and 2.5% points of the noncentral t, each times d / t = 1 / sqrt(n).
# R's noncentral pt warns that "full precision may not have been achieved";
# the bounds still agree with SciPy's to about 1e-11, so the warning is muted.
d_interval <- function(t, df, scale) {
    at <- function(target) uniroot(function(delta) suppressWarnings(pt(t, df, ncp = delta)) - target, c(t - 10, t + 10), tol = 1e-13)$root
    c(at(0.975), at(0.025)) * scale
}

cat(sprintf("\nOne-sample t-test against %g\n", value))
tt <- t.test(x, mu = value)
t <- abs(tt$statistic)
difference <- abs(mean(x) - value)
margin <- qt(0.975, tt$parameter) * difference / t
d <- abs(mean(x) - value) / sd(x)
di <- d_interval(t, tt$parameter, 1 / sqrt(length(x)))
cat(sprintf("  M = %.2f, %s than %.2f\n", mean(x), if (mean(x) < value) "lower" else "higher", value))
cat(sprintf("  t(%d) = %.2f, p = %.3g, mean difference = %.2f, 95%% CI [%.2f, %.2f], d = %.2f, 95%% CI [%.2f, %.2f]\n",
            tt$parameter, t, tt$p.value, difference, difference - margin, difference + margin, d, di[1], di[2]))
cat("  t =", full(t), "\n")
cat("  df =", full(tt$parameter), "\n")
cat("  p =", full(tt$p.value), "\n")
cat("  mean difference =", full(difference), "\n")
cat("  95% CI =", full(difference - margin), "to", full(difference + margin), "\n")
cat("  d =", full(d), "\n")
cat("  d 95% CI =", full(di[1]), "to", full(di[2]), "\n")
