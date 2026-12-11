# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CheckEqualSlopes.R
#
# Quorum runs one step for this design: the homogeneity of regression slopes
# check before an ANCOVA. It tests the pretest x program interaction: an F test
# comparing the ANCOVA model (posttest ~ program + pretest) with the model that
# also lets each program have its own slope (posttest ~ program * pretest).
# That F is the interaction row's Type II (and here also Type I) F.
# Each number is printed rounded, as in Quorum's summary, and in full.

frame <- read.csv("PretestPosttest.csv", stringsAsFactors = TRUE)
full <- function(x) sprintf("%.17g", x)

cat("Data: N =", nrow(frame), "\n")
for (g in levels(frame$program)) {
    x <- frame[frame$program == g, ]
    cat(sprintf("  %s: n = %d, slope of posttest on pretest = %.2f\n", g, nrow(x), coef(lm(posttest ~ pretest, x))[2]))
}

cat("\nHomogeneity of regression slopes (pretest x program interaction)\n")
same <- lm(posttest ~ program + pretest, frame)
separate <- lm(posttest ~ program * pretest, frame)
test <- anova(same, separate)
cat(sprintf("  F(%d, %d) = %.2f, p = %.3f   (F = %s, p = %s)\n", test$Df[2], test$Res.Df[2], test$F[2], test$`Pr(>F)`[2],
            full(test$F[2]), full(test$`Pr(>F)`[2])))
