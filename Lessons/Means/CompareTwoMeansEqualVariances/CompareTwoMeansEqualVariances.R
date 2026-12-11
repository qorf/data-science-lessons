# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CompareTwoMeansEqualVariances.R
#
# Quorum's sequence for this design (AssumeEqualVariances(true)): a
# Shapiro-Wilk test for each group, the Brown-Forsythe test of equal variances
# (Levene's test centered on the median), then Student's t-test (pooled
# variance) with Cohen's d (pooled standard deviation) and d's 95% interval
# from the noncentral t distribution (Cumming and Finch, 2001), scale
# sqrt(1/n1 + 1/n2).
# Each number is printed rounded, as in Quorum's summary, and in full.

frame <- read.csv("TutoringScores.csv", stringsAsFactors = TRUE)
groups <- levels(frame$tutoring)          # Tutored, Untutored
a <- frame$score[frame$tutoring == groups[1]]
b <- frame$score[frame$tutoring == groups[2]]
full <- function(x) sprintf("%.17g", x)

cat("Data: N =", nrow(frame), "\n")
for (g in groups) {
    x <- frame$score[frame$tutoring == g]
    cat(sprintf("  %s: M = %.2f, SD = %.2f, n = %d\n", g, mean(x), sd(x), length(x)))
}

cat("\nShapiro-Wilk test of normality, each group\n")
for (g in groups) {
    s <- shapiro.test(frame$score[frame$tutoring == g])
    cat(sprintf("  %s: W = %.2f, p = %.3f   (W = %s, p = %s)\n", g, s$statistic, s$p.value, full(s$statistic), full(s$p.value)))
}

cat("\nBrown-Forsythe test of equal variances (Levene's test, median center)\n")
deviation <- abs(frame$score - ave(frame$score, frame$tutoring, FUN = median))
bf <- anova(lm(deviation ~ frame$tutoring))
cat(sprintf("  F(%d, %d) = %.2f, p = %.3f   (F = %s, p = %s)\n", bf$Df[1], bf$Df[2], bf$`F value`[1], bf$`Pr(>F)`[1],
            full(bf$`F value`[1]), full(bf$`Pr(>F)`[1])))

# The interval on d: the noncentralities at which the observed t sits at the
# 97.5% and 2.5% points of the noncentral t, each times d / t.
# R's noncentral pt may warn that "full precision may not have been
# achieved"; the bounds still agree with SciPy's to about 1e-11, so it is muted.
d_interval <- function(t, df, scale) {
    at <- function(target) uniroot(function(delta) suppressWarnings(pt(t, df, ncp = delta)) - target, c(t - 10, t + 10), tol = 1e-13)$root
    c(at(0.975), at(0.025)) * scale
}

cat(sprintf("\nStudent's t-test (%s minus %s)\n", groups[1], groups[2]))
tt <- t.test(a, b, var.equal = TRUE)
pooled <- sqrt(((length(a) - 1) * var(a) + (length(b) - 1) * var(b)) / (length(a) + length(b) - 2))
d <- (mean(a) - mean(b)) / pooled
di <- d_interval(tt$statistic, tt$parameter, sqrt(1 / length(a) + 1 / length(b)))
cat(sprintf("  t(%d) = %.2f, p = %.3g, mean difference = %.2f, 95%% CI [%.2f, %.2f], d = %.2f, 95%% CI [%.2f, %.2f]\n",
            tt$parameter, tt$statistic, tt$p.value, mean(a) - mean(b), tt$conf.int[1], tt$conf.int[2], d, di[1], di[2]))
cat("  t =", full(tt$statistic), "\n")
cat("  df =", full(tt$parameter), "\n")
cat("  p =", full(tt$p.value), "\n")
cat("  mean difference =", full(mean(a) - mean(b)), "\n")
cat("  95% CI =", full(tt$conf.int[1]), "to", full(tt$conf.int[2]), "\n")
cat("  d =", full(d), "\n")
cat("  d 95% CI =", full(di[1]), "to", full(di[2]), "\n")
