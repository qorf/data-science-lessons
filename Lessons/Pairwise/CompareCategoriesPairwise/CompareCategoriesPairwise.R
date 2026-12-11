# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CompareCategoriesPairwise.R
#
# Quorum's sequence for this design (GetPairwiseTest, no options): for each
# pair of years, a chi-squared test of independence of year and major on
# that pair's rows alone, without a continuity correction, with a
# Bonferroni correction for the three pairs. No checks run first.
# Quorum lists the pairs in sorted order (First, Second, Third), as R's
# factor levels are. Each number is printed rounded, as in Quorum's summary,
# and in full. In the First-Second pair two expected counts are below 5
# (3.7 and 3.3); R would warn that the approximation may be incorrect, and
# Quorum runs the same test without a warning, so the script prints the
# smallest expected count instead of R's warning.

frame <- read.csv("CourseChoices.csv", stringsAsFactors = TRUE)
years <- levels(frame$year)               # First, Second, Third
pairs <- combn(years, 2)
full <- function(x) sprintf("%.17g", x)
p3 <- function(p) if (p < 0.001) "< .001" else sprintf("= %.3f", p)

cat("Data: N =", nrow(frame), "\n")
print(table(frame$year, frame$major))

cat("\nPairwise chi-squared tests of independence (no continuity correction), Bonferroni correction\n")
for (k in seq_len(ncol(pairs))) {
    part <- droplevels(frame[frame$year %in% pairs[, k], ])
    test <- suppressWarnings(chisq.test(table(part$year, part$major), correct = FALSE))
    adjusted <- min(1, test$p.value * ncol(pairs))
    cat(sprintf("  %s and %s: chi-squared(%d) = %.2f, p %s   (chi-squared = %s, p = %s, unadjusted p = %s; smallest expected count %.2f)\n",
                pairs[1, k], pairs[2, k], test$parameter, test$statistic, p3(adjusted),
                full(test$statistic), full(adjusted), full(test$p.value), min(test$expected)))
}
