# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CompareTwoMeans.R
#
# Quorum's sequence for this design: a Shapiro-Wilk test for each group, the
# Brown-Forsythe test of equal variances (Levene's test centered on the
# median), then Welch's t-test with Cohen's d (pooled standard deviation).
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

cat(sprintf("\nWelch's t-test (%s minus %s)\n", groups[1], groups[2]))
tt <- t.test(a, b, var.equal = FALSE)
pooled <- sqrt(((length(a) - 1) * var(a) + (length(b) - 1) * var(b)) / (length(a) + length(b) - 2))
d <- (mean(a) - mean(b)) / pooled
cat(sprintf("  t(%.2f) = %.2f, p = %.3g, mean difference = %.2f, 95%% CI [%.2f, %.2f], d = %.2f\n",
            tt$parameter, tt$statistic, tt$p.value, mean(a) - mean(b), tt$conf.int[1], tt$conf.int[2], d))
cat("  t =", full(tt$statistic), "\n")
cat("  df =", full(tt$parameter), "\n")
cat("  p =", full(tt$p.value), "\n")
cat("  mean difference =", full(mean(a) - mean(b)), "\n")
cat("  95% CI =", full(tt$conf.int[1]), "to", full(tt$conf.int[2]), "\n")
cat("  d =", full(d), "\n")
