# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CompareMeansPairwise.R
#
# Quorum's sequence for this design (GetPairwiseTest, no options): Tukey's
# HSD for every pair of methods, on the one-way ANOVA's mean square error
# (df = N - k = 76). No checks run first. Quorum reports t = difference /
# sqrt(MSE (1/n1 + 1/n2)), not Tukey's q (q = |t| sqrt(2)); the p value is
# from the studentized range distribution of q, as TukeyHSD computes it.
# Quorum takes the methods in the order they first appear in the data and
# reports each difference as the first method's mean minus the second's
# (TukeyHSD names its rows the other way round, "second-first").
# Each number is printed rounded, as in Quorum's summary, and in full.
#
# Three differences are exactly halfway at two decimals: Lecture - Project
# is -9.415, Discussion - Project -1.965 and Project - Online 11.185. Which
# way each prints depends on the last bits of the floating-point result:
# Quorum prints -9.41, -1.97 and 11.18, and this script prints what R's
# full-precision values (below) round to. The numbers are the same; only the
# last bits differ.
#
# R's ptukey and SciPy's studentized_range compute the studentized range
# distribution by numerical integration, with different algorithms. Their
# p values agree to about 3e-7 relative here (Project and Online: R
# 0.00033218532951, SciPy 0.00033218542414); the other numbers agree to
# about 1e-14.

frame <- read.csv("TeachingMethods.csv")
frame$method <- factor(frame$method, levels = unique(frame$method))   # Lecture, Discussion, Project, Online
groups <- levels(frame$method)
pairs <- combn(groups, 2)
full <- function(x) sprintf("%.17g", x)
p3 <- function(p) if (p < 0.001) "< .001" else sprintf("= %.3f", p)

cat("Data: N =", nrow(frame), "\n")
for (g in groups) {
    x <- frame$score[frame$method == g]
    cat(sprintf("  %s: M = %.2f, SD = %.2f, n = %d\n", g, mean(x), sd(x), length(x)))
}

model <- aov(score ~ method, data = frame)
df <- df.residual(model)
mse <- sum(residuals(model)^2) / df
means <- tapply(frame$score, frame$method, mean)
sizes <- tapply(frame$score, frame$method, length)
cat(sprintf("\nMean square error = %.2f, df = %d   (%s)\n", mse, df, full(mse)))

tukey <- TukeyHSD(model)$method
cat("\nTukey's HSD\n")
for (k in seq_len(ncol(pairs))) {
    a <- pairs[1, k]; b <- pairs[2, k]
    difference <- means[[a]] - means[[b]]
    t <- difference / sqrt(mse * (1 / sizes[[a]] + 1 / sizes[[b]]))
    p <- tukey[paste0(b, "-", a), "p adj"]
    cat(sprintf("  %s and %s: difference = %.2f, t(%d) = %.2f, p %s\n", a, b, difference, df, t, p3(p)))
    cat("      difference =", full(difference), " t =", full(t), " q =", full(abs(t) * sqrt(2)), " p =", full(p), "\n")
}
