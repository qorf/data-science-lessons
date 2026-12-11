# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Uses the emmeans package (estimated marginal means). Run from this folder:
#     Rscript CompareMeansForChosenPairs.R
#
# Quorum's sequence for this design (GetPairwiseTest with
# CorrectForChosenPairs(true)): the linear model score ~ method is fitted,
# and each pair of methods' estimated marginal means is compared with a
# t-test on the model's residual standard deviation (df = N - k = 76), with
# a Bonferroni correction for the six pairs. No checks run first. With one
# categorical input these are the same numbers as pairwise t-tests on the
# pooled standard deviation. Quorum takes the methods in the order they
# first appear in the data and reports each difference as the first
# method's mean minus the second's. Each number is printed rounded, as in
# Quorum's summary, and in full.
#
# Three differences are exactly halfway at two decimals: Lecture - Project
# is -9.415, Discussion - Project -1.965 and Project - Online 11.185. Which
# way each prints depends on the last bits of the floating-point result:
# Quorum prints -9.41, -1.97 and 11.18, and this script prints what emmeans's
# full-precision values (below) round to. The numbers are the same; only the
# last bits differ.

suppressMessages(library(emmeans))

frame <- read.csv("TeachingMethods.csv")
frame$method <- factor(frame$method, levels = unique(frame$method))   # Lecture, Discussion, Project, Online
groups <- levels(frame$method)
full <- function(x) sprintf("%.17g", x)
p3 <- function(p) if (p < 0.001) "< .001" else sprintf("= %.3f", p)

cat("Data: N =", nrow(frame), "\n")
for (g in groups) {
    x <- frame$score[frame$method == g]
    cat(sprintf("  %s: M = %.2f, SD = %.2f, n = %d\n", g, mean(x), sd(x), length(x)))
}

model <- lm(score ~ method, data = frame)
cat(sprintf("\nResidual mean square = %.2f, df = %d   (%s)\n", sigma(model)^2, df.residual(model), full(sigma(model)^2)))

# emmeans names each contrast "first - second", in the factor's level order,
# which is Quorum's order
comparisons <- as.data.frame(pairs(emmeans(model, "method"), adjust = "bonferroni", reverse = FALSE))
unadjusted <- as.data.frame(pairs(emmeans(model, "method"), adjust = "none", reverse = FALSE))
cat("\nPairwise comparisons of estimated marginal means, Bonferroni correction\n")
for (k in seq_len(nrow(comparisons))) {
    names <- strsplit(as.character(comparisons$contrast[k]), " - ")[[1]]
    cat(sprintf("  %s and %s: difference = %.2f, t(%d) = %.2f, p %s\n", names[1], names[2], comparisons$estimate[k],
                comparisons$df[k], comparisons$t.ratio[k], p3(comparisons$p.value[k])))
    cat("      difference =", full(comparisons$estimate[k]), " t =", full(comparisons$t.ratio[k]),
        " p =", full(comparisons$p.value[k]), " unadjusted p =", full(unadjusted$p.value[k]), "\n")
}
