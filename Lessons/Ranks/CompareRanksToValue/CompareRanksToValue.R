# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CompareRanksToValue.R
#
# Quorum's sequence for this design: the median and interquartile range of
# rating (quartiles by R's default, type 7), then a one-sample Wilcoxon
# signed-rank test against 3. Values equal to 3 are left out (Wilcoxon's
# method); z is the normal approximation with the tie correction and the
# continuity correction, and Rosenthal's r = |z| / sqrt(n used). No checks run
# before this test. Each number is printed rounded, as in Quorum's summary, and
# in full.

frame <- read.csv("SatisfactionRatings.csv")
x <- frame$rating
value <- 3
full <- function(x) sprintf("%.17g", x)

cat("Data: N =", length(x), "\n")
cat(sprintf("  rating: Mdn = %.2f, IQR = %.2f, n = %d   (Mdn = %s, IQR = %s)\n",
            median(x), IQR(x), length(x), full(median(x)), full(IQR(x))))

cat(sprintf("\nOne-sample Wilcoxon signed-rank test against %g\n", value))
d <- x - value
d <- d[d != 0]                                   # values equal to 3 are left out
n <- length(d)
ranks <- rank(abs(d))                            # tied values get the average rank
positive <- sum(ranks[d > 0]); negative <- sum(ranks[d < 0])
w <- min(positive, negative)
ties <- table(ranks)
variance <- n * (n + 1) * (2 * n + 1) / 24 - sum(ties^3 - ties) / 48
z <- (abs(w - n * (n + 1) / 4) - 0.5) / sqrt(variance)
p <- 2 * pnorm(z, lower.tail = FALSE)
r <- abs(z) / sqrt(n)
check <- suppressWarnings(wilcox.test(x, mu = value, exact = FALSE, correct = TRUE))
cat(sprintf("  z = %.2f, p = %.3f, r = %.2f; %d values equal to %g left out, n = %d\n", z, p, r, length(x) - n, value, n))
cat("  positive rank sum =", full(positive), ", negative rank sum =", full(negative), "\n")
cat("  z =", full(z), "\n")
cat("  p =", full(p), "\n")
cat("  r =", full(r), "\n")
cat("  p from wilcox.test(exact = FALSE, correct = TRUE), for comparison =", full(check$p.value), "\n")
