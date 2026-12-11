# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CheckEqualVariances.R
#
# Quorum runs one step for this design: the Brown-Forsythe test of equal variances (Levene's test centered on
# each group's median), of score across the three
# sections: a one-way ANOVA on each score's absolute distance from its
# group's center.
# Each number is printed rounded, as in Quorum's summary, and in full.

frame <- read.csv("UnevenSpread.csv", stringsAsFactors = TRUE)
full <- function(x) sprintf("%.17g", x)

cat("Data: N =", nrow(frame), "\n")
for (g in levels(frame$section)) {
    x <- frame$score[frame$section == g]
    cat(sprintf("  %s: M = %.2f, SD = %.2f, n = %d\n", g, mean(x), sd(x), length(x)))
}

cat("\nBrown-Forsythe test of equal variances (center: median)\n")
deviation <- abs(frame$score - ave(frame$score, frame$section, FUN = median))
test <- anova(lm(deviation ~ frame$section))
cat(sprintf("  F(%d, %d) = %.2f, p = %.3g   (F = %s, p = %s)\n", test$Df[1], test$Df[2], test$`F value`[1], test$`Pr(>F)`[1],
            full(test$`F value`[1]), full(test$`Pr(>F)`[1])))
