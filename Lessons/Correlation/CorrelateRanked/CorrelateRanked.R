# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CorrelateRanked.R
#
# Quorum's sequence for this design (a ranked input and a numerical output):
# the median and interquartile range of each variable (quartiles by linear
# interpolation, R's default type 7), then Spearman's rank correlation:
# Pearson's r of the two columns' ranks (ties get their average rank), with a
# t test on n - 2 degrees of freedom (cor.test with exact = FALSE does the
# same) and a 95% confidence interval by Fisher's z with Bonett and Wright's
# (2000) standard error, tanh(atanh(rs) +/- 1.96 sqrt((1 + rs^2 / 2) / (n - 3))).
# No checks run before the test. Each number is printed rounded, as in
# Quorum's summary, and in full.

frame <- read.csv("SatisfactionRatings.csv")
full <- function(x) sprintf("%.17g", x)
n <- nrow(frame)

cat("Data: N =", n, "\n")
for (v in c("rating", "returns")) {
    x <- frame[[v]]
    q <- quantile(x, c(0.25, 0.75), type = 7)
    cat(sprintf("  %s: Mdn = %.2f, IQR = %.2f, n = %d   (Mdn = %s, IQR = %s)\n", v, median(x), q[2] - q[1], length(x),
                full(median(x)), full(q[2] - q[1])))
}

cat("\nSpearman rank correlation, returns and rating\n")
ct <- suppressWarnings(cor.test(frame$rating, frame$returns, method = "spearman", exact = FALSE))
rs <- unname(ct$estimate)
se <- sqrt((1 + rs^2 / 2) / (n - 3))           # Bonett and Wright (2000)
ci <- tanh(atanh(rs) + c(-1, 1) * qnorm(0.975) * se)
t <- rs * sqrt((n - 2) / (1 - rs^2))
cat(sprintf("  rs(%d) = %.2f, p = %.3g, 95%% CI [%.2f, %.2f]\n", n - 2, rs, ct$p.value, ci[1], ci[2]))
cat("  rs =", full(rs), "\n")
cat("  t =", full(t), "\n")
cat("  p =", full(ct$p.value), "\n")
cat("  95% CI =", full(ci[1]), "to", full(ci[2]), "\n")
