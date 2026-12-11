# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CorrelateEachPair.R
#
# Quorum's sequence for this design (four numerical outputs and no input):
# the mean and standard deviation of each variable, then Pearson's
# correlation for each pair, in the order the outputs were added, each with a
# t test on n - 2 degrees of freedom and a 95% confidence interval by Fisher's
# z, tanh(atanh(r) +/- 1.96 / sqrt(n - 3)). No checks run before the test,
# and the p values are not corrected for the number of pairs. Each number is
# printed rounded, as in Quorum's summary, and in full.

frame <- read.csv("StudyHabits.csv")
variables <- c("hours", "sleep", "practiceTests", "exam")
full <- function(x) sprintf("%.17g", x)

cat("Data: N =", nrow(frame), "\n")
for (v in variables) {
    x <- frame[[v]]
    cat(sprintf("  %s: M = %.2f, SD = %.2f, n = %d   (M = %s, SD = %s)\n", v, mean(x), sd(x), length(x), full(mean(x)), full(sd(x))))
}

cat("\nPearson correlation, each pair\n")
for (i in 1:3) for (j in (i + 1):4) {
    ct <- cor.test(frame[[variables[i]]], frame[[variables[j]]], method = "pearson")
    cat(sprintf("  %s and %s: r(%d) = %.2f, p = %.3f, 95%% CI [%.2f, %.2f]\n", variables[i], variables[j],
                ct$parameter, ct$estimate, ct$p.value, ct$conf.int[1], ct$conf.int[2]))
    cat("    r =", full(ct$estimate), " t =", full(ct$statistic), " p =", full(ct$p.value), "\n")
    cat("    95% CI =", full(ct$conf.int[1]), "to", full(ct$conf.int[2]), "\n")
}
