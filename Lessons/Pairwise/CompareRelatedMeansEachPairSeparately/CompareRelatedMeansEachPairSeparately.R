# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CompareRelatedMeansEachPairSeparately.R
#
# Quorum's sequence for this design (GetPairwiseTest with
# TestEachPairSeparately(true)): a paired t-test for each pair of weeks, the
# difference being the first week's mean minus the second's, with
# Bonferroni's correction (each p multiplied by the number of pairs, up to 1).
# No checks or omnibus test run first.
# Each number is printed rounded, as in Quorum's summary, and in full.

frame <- read.csv("RecallOverWeeks.csv", stringsAsFactors = TRUE)
full <- function(x) sprintf("%.17g", x)
format_p <- function(p) if (p < 0.001) "< .001" else paste("=", sub("^0", "", sprintf("%.3f", p)))
wide <- reshape(frame, idvar = "person", timevar = "week", direction = "wide")
weeks <- levels(frame$week)                    # Week1 to Week4
pairs <- combn(weeks, 2)
m <- ncol(pairs)

cat("Data: N =", nrow(frame), "rows,", nrow(wide), "people\n")
for (w in weeks) {
    x <- wide[[paste0("recall.", w)]]
    cat(sprintf("  %s: M = %.2f, SD = %.2f\n", w, mean(x), sd(x)))
}

cat("\nPairwise paired t-tests, Bonferroni correction\n")
for (k in seq_len(m)) {
    a <- wide[[paste0("recall.", pairs[1, k])]]
    b <- wide[[paste0("recall.", pairs[2, k])]]
    test <- t.test(a, b, paired = TRUE)
    adjusted <- min(1, test$p.value * m)
    cat(sprintf("  %s and %s: difference = %.2f, t(%d) = %.2f, p %s\n", pairs[1, k], pairs[2, k],
                test$estimate, test$parameter, test$statistic, format_p(adjusted)))
    cat("    difference =", full(test$estimate), "\n")
    cat("    t =", full(test$statistic), "\n")
    cat("    p (unadjusted) =", full(test$p.value), "\n")
    cat("    p (Bonferroni) =", full(adjusted), "\n")
}
