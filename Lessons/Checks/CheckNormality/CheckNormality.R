# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CheckNormality.R
#
# Quorum runs one step for this design: the Shapiro-Wilk test of normality
# on hours (no categorical input, so one test on all 40 values).
# Each number is printed rounded, as in Quorum's summary, and in full.

frame <- read.csv("SleepHours.csv")
full <- function(x) sprintf("%.17g", x)

cat(sprintf("Data: N = %d, M = %.2f, SD = %.2f\n", nrow(frame), mean(frame$hours), sd(frame$hours)))

cat("\nShapiro-Wilk test of normality, hours\n")
s <- shapiro.test(frame$hours)
cat(sprintf("  W = %.2f, p = %.3f   (W = %s, p = %s)\n", s$statistic, s$p.value, full(s$statistic), full(s$p.value)))
