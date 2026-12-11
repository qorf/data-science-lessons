# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CompareSeveralMeans.R
#
# Quorum's sequence for this design: a Shapiro-Wilk test for each group, the
# Brown-Forsythe test of equal variances (Levene's test centered on the
# median), then the one-way ANOVA with eta squared and its 95% interval
# (Steiger, 2004: the noncentralities lambda at which the observed F sits at
# the 97.5% and 2.5% points of the noncentral F, each turned into
# lambda / (lambda + df1 + df2 + 1)), then Tukey's HSD for every pair. Quorum
# lists the pairs in the order the groups first appear in the data (Lecture,
# Discussion, Project, Online), each as the first minus the second.
# Each number is printed rounded, as in Quorum's summary, and in full.
#
# Known differences, none of them real disagreements:
# - Three differences are exactly halfway at two decimals (scores have one
#   decimal and n = 20, so the means are multiples of 0.005): 9.415, 1.965 and
#   11.185. Which way they round depends on the last bit of floating-point
#   summation: Quorum prints -9.41, -1.97 and 11.18; R prints -9.42, -1.97 and
#   11.19; Python -9.42, -1.96 and 11.19.
# - Tukey p-values: R's ptukey and SciPy's studentized_range agree to about
#   3e-9 relative for p near .03 but only about 3e-7 for p = .0003. A separate
#   numerical integration of the studentized range distribution (written for
#   this check, not part of the lesson) agreed with SciPy to about 1e-12 for
#   both, so the difference is R's ptukey approximation.
# - The eta squared interval: R's and SciPy's noncentral F distributions
#   agree to about 1e-8 relative in the bounds.

frame <- read.csv("TeachingMethods.csv", stringsAsFactors = TRUE)
groups <- levels(frame$method)                   # alphabetical, for the descriptives
order <- unique(as.character(frame$method))      # first appearance, for the pairs
full <- function(x) sprintf("%.17g", x)

cat("Data: N =", nrow(frame), "\n")
for (g in groups) {
    x <- frame$score[frame$method == g]
    cat(sprintf("  %s: M = %.2f, SD = %.2f, n = %d\n", g, mean(x), sd(x), length(x)))
}

cat("\nShapiro-Wilk test of normality, each group\n")
for (g in groups) {
    s <- shapiro.test(frame$score[frame$method == g])
    cat(sprintf("  %s: W = %.2f, p = %.3f   (W = %s, p = %s)\n", g, s$statistic, s$p.value, full(s$statistic), full(s$p.value)))
}

cat("\nBrown-Forsythe test of equal variances (Levene's test, median center)\n")
deviation <- abs(frame$score - ave(frame$score, frame$method, FUN = median))
bf <- anova(lm(deviation ~ frame$method))
cat(sprintf("  F(%d, %d) = %.2f, p = %.3f   (F = %s, p = %s)\n", bf$Df[1], bf$Df[2], bf$`F value`[1], bf$`Pr(>F)`[1],
            full(bf$`F value`[1]), full(bf$`Pr(>F)`[1])))

# Steiger's (2004) interval on (partial) eta squared from F.
eta_interval <- function(f, df1, df2) {
    lambda <- function(target) {
        if (pf(f, df1, df2) < target) return(0)
        uniroot(function(l) pf(f, df1, df2, ncp = l) - target, c(0, max(1, f * df1) * 64), tol = 1e-13)$root
    }
    l <- c(lambda(0.975), lambda(0.025))
    l / (l + df1 + df2 + 1)
}

cat("\nOne-way ANOVA\n")
table <- anova(lm(score ~ method, frame))
f <- table$`F value`[1]; df1 <- table$Df[1]; df2 <- table$Df[2]
mse <- table$`Mean Sq`[2]
eta <- table$`Sum Sq`[1] / sum(table$`Sum Sq`)
ei <- eta_interval(f, df1, df2)
cat(sprintf("  F(%d, %d) = %.2f, MSE = %.2f, p = %.3g, eta squared = %.2f, 95%% CI [%.2f, %.2f]\n",
            df1, df2, f, mse, table$`Pr(>F)`[1], eta, ei[1], ei[2]))
cat("  F =", full(f), "\n")
cat("  MSE =", full(mse), "\n")
cat("  p =", full(table$`Pr(>F)`[1]), "\n")
cat("  eta squared =", full(eta), "\n")
cat("  95% CI =", full(ei[1]), "to", full(ei[2]), "\n")

cat("\nTukey's HSD (first minus second)\n")
means <- tapply(frame$score, frame$method, mean)
sizes <- tapply(frame$score, frame$method, length)
k <- length(groups)
for (i in 1:(k - 1)) for (j in (i + 1):k) {
    first <- order[i]; second <- order[j]
    difference <- means[[first]] - means[[second]]
    t <- difference / sqrt(mse * (1 / sizes[[first]] + 1 / sizes[[second]]))
    p <- ptukey(sqrt(2) * abs(t), k, df2, lower.tail = FALSE)
    cat(sprintf("  %s and %s: difference = %.2f, t(%d) = %.2f, p = %.3f   (difference = %s, t = %s, p = %s)\n",
                first, second, difference, df2, t, p, full(difference), full(t), full(p)))
}
