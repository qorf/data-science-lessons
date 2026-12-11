# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CompareSeveralMeansUnequalVariances.R
#
# Quorum's sequence for this design (AssumeEqualVariances(false)): a
# Shapiro-Wilk test for each group, the Brown-Forsythe test of equal variances
# (Levene's test centered on the median), then Welch's ANOVA with omega
# squared, then the Games-Howell test for every pair. Quorum lists the pairs
# in the order the groups first appear in the data (Small, Medium, Large),
# each as the first minus the second; it prints t and the difference as
# absolute values.
# Omega squared is the estimate Quorum computes from Welch's F:
# df1 (F - 1) / (df1 (F - 1) + N).
# Games-Howell: t = difference / sqrt(s1^2/n1 + s2^2/n2) with the
# Welch-Satterthwaite df, p from the studentized range with k groups,
# q = sqrt(2) |t|.
# Each number is printed rounded, as in Quorum's summary, and in full.
#
# Known difference: Games-Howell p-values from R's ptukey and SciPy's
# studentized_range agree here to about 1e-9 relative; at smaller p they can
# differ more (about 3e-7 at p = .0003); see
# CompareSeveralMeans.R, where an independent integration sided with SciPy.

frame <- read.csv("UnevenSpread.csv", stringsAsFactors = TRUE)
groups <- levels(frame$section)                   # alphabetical, for the descriptives
order <- unique(as.character(frame$section))      # first appearance, for the pairs
full <- function(x) sprintf("%.17g", x)

cat("Data: N =", nrow(frame), "\n")
for (g in groups) {
    x <- frame$score[frame$section == g]
    cat(sprintf("  %s: M = %.2f, SD = %.2f, n = %d\n", g, mean(x), sd(x), length(x)))
}

cat("\nShapiro-Wilk test of normality, each group\n")
for (g in groups) {
    s <- shapiro.test(frame$score[frame$section == g])
    cat(sprintf("  %s: W = %.2f, p = %.3f   (W = %s, p = %s)\n", g, s$statistic, s$p.value, full(s$statistic), full(s$p.value)))
}

cat("\nBrown-Forsythe test of equal variances (Levene's test, median center)\n")
deviation <- abs(frame$score - ave(frame$score, frame$section, FUN = median))
bf <- anova(lm(deviation ~ frame$section))
cat(sprintf("  F(%d, %d) = %.2f, p = %.3g   (F = %s, p = %s)\n", bf$Df[1], bf$Df[2], bf$`F value`[1], bf$`Pr(>F)`[1],
            full(bf$`F value`[1]), full(bf$`Pr(>F)`[1])))

cat("\nWelch's ANOVA\n")
w <- oneway.test(score ~ section, frame, var.equal = FALSE)
f <- unname(w$statistic); df1 <- unname(w$parameter[1]); df2 <- unname(w$parameter[2])
omega <- df1 * (f - 1) / (df1 * (f - 1) + nrow(frame))
cat(sprintf("  F(%d, %.2f) = %.2f, p = %.3f, omega squared = %.2f\n", df1, df2, f, w$p.value, omega))
cat("  F =", full(f), "\n")
cat("  df2 =", full(df2), "\n")
cat("  p =", full(w$p.value), "\n")
cat("  omega squared =", full(omega), "\n")

cat("\nGames-Howell test (first minus second)\n")
means <- tapply(frame$score, frame$section, mean)
vars <- tapply(frame$score, frame$section, var)
sizes <- tapply(frame$score, frame$section, length)
k <- length(groups)
for (i in 1:(k - 1)) for (j in (i + 1):k) {
    a <- order[i]; b <- order[j]
    difference <- means[[a]] - means[[b]]
    va <- vars[[a]] / sizes[[a]]; vb <- vars[[b]] / sizes[[b]]
    t <- difference / sqrt(va + vb)
    df <- (va + vb)^2 / (va^2 / (sizes[[a]] - 1) + vb^2 / (sizes[[b]] - 1))
    p <- ptukey(sqrt(2) * abs(t), k, df, lower.tail = FALSE)
    cat(sprintf("  %s and %s: difference = %.2f, t(%.2f) = %.2f, p = %.3f   (difference = %s, t = %s, df = %s, p = %s)\n",
                a, b, difference, df, t, p, full(difference), full(t), full(df), full(p)))
}
