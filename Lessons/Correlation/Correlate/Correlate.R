# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript Correlate.R
#
# Quorum's sequence for this design (one numerical input, one numerical
# output): the mean and standard deviation of each variable, then Pearson's
# correlation with a t test on n - 2 degrees of freedom and a 95% confidence
# interval by Fisher's z, tanh(atanh(r) +/- 1.96 / sqrt(n - 3)). No checks run
# before the test. Each number is printed rounded, as in Quorum's summary,
# and in full.

frame <- read.csv("StudyHabits.csv")
full <- function(x) sprintf("%.17g", x)

cat("Data: N =", nrow(frame), "\n")
for (v in c("hours", "exam")) {
    x <- frame[[v]]
    cat(sprintf("  %s: M = %.2f, SD = %.2f, n = %d   (M = %s, SD = %s)\n", v, mean(x), sd(x), length(x), full(mean(x)), full(sd(x))))
}

cat("\nPearson correlation, exam and hours\n")
ct <- cor.test(frame$hours, frame$exam, method = "pearson")
cat(sprintf("  r(%d) = %.2f, p = %.3g, 95%% CI [%.2f, %.2f]\n", ct$parameter, ct$estimate, ct$p.value, ct$conf.int[1], ct$conf.int[2]))
cat("  r =", full(ct$estimate), "\n")
cat("  t =", full(ct$statistic), "\n")
cat("  p =", full(ct$p.value), "\n")
cat("  95% CI =", full(ct$conf.int[1]), "to", full(ct$conf.int[2]), "\n")
