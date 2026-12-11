# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CompareMeansPairwiseUnequalVariances.R
#
# Quorum's sequence for this design (GetPairwiseTest with
# AssumeEqualVariances(false)): the Games-Howell test for every pair of
# sections. No checks run first. Base R has no Games-Howell function, so it
# is written here from the formula (Games and Howell, 1976): for each pair,
# Welch's standard error sqrt(s1^2/n1 + s2^2/n2) and Welch-Satterthwaite df;
# t = difference / standard error; the p value is the studentized range
# distribution's upper tail at q = |t| sqrt(2), with k = 3 groups and the
# pair's Welch df (ptukey). Quorum reports t and the Welch df, not q.
# Quorum takes the sections in the order they first appear in the data
# (Small, Medium, Large) and reports each difference as the first section's
# mean minus the second's. Each number is printed rounded, as in Quorum's
# summary, and in full.
#
# R's ptukey and SciPy's studentized_range compute the distribution by
# numerical integration with different algorithms. Their p values agree to
# about 1e-9 relative here (Small and Large: R 0.0085403380787, SciPy
# 0.0085403380847); the other numbers agree to about 1e-14.

frame <- read.csv("UnevenSpread.csv")
frame$section <- factor(frame$section, levels = unique(frame$section))   # Small, Medium, Large
groups <- levels(frame$section)
pairs <- combn(groups, 2)
full <- function(x) sprintf("%.17g", x)
p3 <- function(p) if (p < 0.001) "< .001" else sprintf("= %.3f", p)

cat("Data: N =", nrow(frame), "\n")
for (g in groups) {
    x <- frame$score[frame$section == g]
    cat(sprintf("  %s: M = %.2f, SD = %.2f, n = %d\n", g, mean(x), sd(x), length(x)))
}

cat("\nGames-Howell test\n")
for (k in seq_len(ncol(pairs))) {
    a <- frame$score[frame$section == pairs[1, k]]
    b <- frame$score[frame$section == pairs[2, k]]
    va <- var(a) / length(a); vb <- var(b) / length(b)
    df <- (va + vb)^2 / (va^2 / (length(a) - 1) + vb^2 / (length(b) - 1))
    difference <- mean(a) - mean(b)
    t <- difference / sqrt(va + vb)
    p <- ptukey(abs(t) * sqrt(2), length(groups), df, lower.tail = FALSE)
    cat(sprintf("  %s and %s: difference = %.2f, t(%.2f) = %.2f, p %s\n", pairs[1, k], pairs[2, k], difference, df, t, p3(p)))
    cat("      difference =", full(difference), " t =", full(t), " df =", full(df), " q =", full(abs(t) * sqrt(2)),
        " p =", full(p), "\n")
}
