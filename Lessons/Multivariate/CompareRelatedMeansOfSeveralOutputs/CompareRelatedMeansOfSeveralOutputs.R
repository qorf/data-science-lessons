# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CompareRelatedMeansOfSeveralOutputs.R
#
# Quorum's sequence for this design: a one-way multivariate repeated
# measures analysis of accuracy and speed across time, reported by Pillai's
# trace. No check runs before it. Quorum tests time within subjects, the
# multivariate mixed-model approach: the hypothesis SSCP of time against the
# person x time residual SSCP, as R's manova() does with Error(person). This
# approach assumes multivariate sphericity. The other common approach, the
# doubly multivariate one (Hotelling's T-squared on the differences from
# Time1), gives a different answer (Pillai = 0.757, F(4, 16) = 12.48 on these
# data); it is not what Quorum runs. The group column is not in the design.
# Each number is printed rounded, as in Quorum's summary, and in full.
# Accuracy at Time2 and Time3 has exact means 65.045 and 68.755, halfway
# between two-decimal values, so the last shown digit depends on the order of
# the floating-point sum and on the rounding rule: Quorum shows 65.04 and
# 68.76, R 65.05 and 68.75, Python 65.04 and 68.75. Not a real difference.

frame <- read.csv("OutcomesOverTime.csv", stringsAsFactors = TRUE)
outputs <- c("accuracy", "speed")
times <- levels(frame$time)                   # Time1, Time2, Time3
full <- function(x) sprintf("%.17g", x)
apa_p <- function(p) if (p < 0.001) "< .001" else sprintf("= %.3f", p)

cat("Data: N =", nlevels(frame$person), "subjects\n")
for (o in outputs) for (t in times) {
    x <- frame[[o]][frame$time == t]
    cat(sprintf("  %s (%s): M = %.2f, SD = %.2f, n = %d\n", o, t, mean(x), sd(x), length(x)))
}

cat("\nMultivariate repeated measures (time within person), Pillai's trace\n")
fit <- manova(cbind(accuracy, speed) ~ time + Error(person), frame)
s <- summary(fit, test = "Pillai")[["Error: Within"]]$stats
cat(sprintf("  V = %.2f, F(%d, %d) = %.2f, p %s\n", s["time", "Pillai"], s["time", "num Df"], s["time", "den Df"],
            s["time", "approx F"], apa_p(s["time", "Pr(>F)"])))
cat("  V =", full(s["time", "Pillai"]), "\n  F =", full(s["time", "approx F"]), "\n  p =", full(s["time", "Pr(>F)"]), "\n")
