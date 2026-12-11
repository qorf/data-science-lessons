# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CompareTwoRelatedMeans.R
#
# Quorum's sequence for this design: a Shapiro-Wilk test for each time
# (After, Before), then the paired t-test with the mean difference's 95%
# confidence interval and Cohen's d of the differences (mean difference / SD
# of the differences), with d's 95% interval from the noncentral t
# distribution (Cumming and Finch, 2001), scale 1 / sqrt(n). Quorum reports
# the higher mean minus the lower (Before minus After) as positive numbers.
# Quorum checks normality at each time, not of the differences (the lesson
# says so); the check of the differences is printed last, labeled, because
# the lesson quotes it.
# Each number is printed rounded, as in Quorum's summary, and in full.

frame <- read.csv("PrePostStress.csv", stringsAsFactors = TRUE)
times <- levels(frame$time)               # After, Before
wide <- reshape(frame, idvar = "person", timevar = "time", direction = "wide")
before <- wide$stress.Before
after <- wide$stress.After
full <- function(x) sprintf("%.17g", x)

cat("Data: N =", nrow(wide), "subjects\n")
for (g in times) {
    x <- frame$stress[frame$time == g]
    cat(sprintf("  %s: M = %.2f, SD = %.2f, n = %d\n", g, mean(x), sd(x), length(x)))
}

cat("\nShapiro-Wilk test of normality, each time\n")
for (g in times) {
    s <- shapiro.test(frame$stress[frame$time == g])
    cat(sprintf("  %s: W = %.2f, p = %.3f   (W = %s, p = %s)\n", g, s$statistic, s$p.value, full(s$statistic), full(s$p.value)))
}

# The interval on d: the noncentralities at which the observed t sits at the
# 97.5% and 2.5% points of the noncentral t, each times d / t = 1 / sqrt(n).
# R's noncentral pt may warn that "full precision may not have been
# achieved"; the bounds still agree with SciPy's to about 1e-11, so it is muted.
d_interval <- function(t, df, scale) {
    at <- function(target) uniroot(function(delta) suppressWarnings(pt(t, df, ncp = delta)) - target, c(t - 10, t + 10), tol = 1e-13)$root
    c(at(0.975), at(0.025)) * scale
}

cat("\nPaired t-test (Before minus After)\n")
tt <- t.test(before, after, paired = TRUE)
differences <- before - after
d <- mean(differences) / sd(differences)
di <- d_interval(tt$statistic, tt$parameter, 1 / sqrt(length(differences)))
cat(sprintf("  t(%d) = %.2f, p = %.3g, mean difference = %.2f, 95%% CI [%.2f, %.2f], d = %.2f, 95%% CI [%.2f, %.2f]\n",
            tt$parameter, tt$statistic, tt$p.value, mean(differences), tt$conf.int[1], tt$conf.int[2], d, di[1], di[2]))
cat("  t =", full(tt$statistic), "\n")
cat("  df =", full(tt$parameter), "\n")
cat("  p =", full(tt$p.value), "\n")
cat("  mean difference =", full(mean(differences)), "\n")
cat("  95% CI =", full(tt$conf.int[1]), "to", full(tt$conf.int[2]), "\n")
cat("  d =", full(d), "\n")
cat("  d 95% CI =", full(di[1]), "to", full(di[2]), "\n")

cat("\nNot run by Quorum (quoted in the lesson): Shapiro-Wilk test of the differences\n")
s <- shapiro.test(differences)
cat(sprintf("  W = %.2f, p = %.3f   (W = %s, p = %s)\n", s$statistic, s$p.value, full(s$statistic), full(s$p.value)))
