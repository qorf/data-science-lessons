# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CompareRelatedCategoriesPairwise.R
#
# Quorum's sequence for this design (GetPairwiseTest, no options): pairwise
# McNemar tests for each pair of checkpoints, without a continuity correction,
# with Bonferroni's correction (each p multiplied by the number of pairs, up
# to 1). No checks or omnibus test run first.
# mcnemar.test's default adds a continuity correction (correct = TRUE); Quorum
# does not, so correct = FALSE here. With it, the Bonferroni p-values would be
# .745, .023 and .124, and Second and Third would not be significant.
# Each number is printed rounded, as in Quorum's summary, and in full.

frame <- read.csv("PassFailCheckpoints.csv", stringsAsFactors = TRUE)
full <- function(x) sprintf("%.17g", x)
format_p <- function(p) if (p < 0.001) "< .001" else paste("=", sub("^0", "", sprintf("%.3f", p)))
wide <- reshape(frame, idvar = "person", timevar = "checkpoint", direction = "wide")
levels <- c("First", "Second", "Third")
pairs <- combn(levels, 2)
m <- ncol(pairs)

cat("Data: N =", nrow(frame), "rows,", nrow(wide), "people\n")
for (l in levels) cat(sprintf("  %s: %d of %d pass\n", l, sum(wide[[paste0("result.", l)]] == "Pass"), nrow(wide)))

cat("\nPairwise McNemar tests (no continuity correction), Bonferroni correction\n")
for (k in seq_len(m)) {
    a <- factor(wide[[paste0("result.", pairs[1, k])]], c("Fail", "Pass"))
    b <- factor(wide[[paste0("result.", pairs[2, k])]], c("Fail", "Pass"))
    test <- mcnemar.test(table(a, b), correct = FALSE)
    adjusted <- min(1, test$p.value * m)
    cat(sprintf("  %s and %s: chi-squared(%d) = %.2f, p %s\n", pairs[1, k], pairs[2, k], test$parameter, test$statistic, format_p(adjusted)))
    cat("    chi-squared =", full(test$statistic), "\n")
    cat("    p (unadjusted) =", full(test$p.value), "\n")
    cat("    p (Bonferroni) =", full(adjusted), "\n")
}
