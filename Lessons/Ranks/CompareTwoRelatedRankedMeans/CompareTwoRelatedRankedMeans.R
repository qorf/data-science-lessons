# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CompareTwoRelatedRankedMeans.R
#
# Quorum's sequence for this design (set to compare ranks, Nonparametric):
# each time's median and interquartile range (quartiles by R's default,
# type 7), then a paired Wilcoxon signed-rank test on each person's
# difference. Zero differences are left out (Wilcoxon's method; here there are
# none); z is the normal approximation with the tie correction and the
# continuity correction, and Rosenthal's r = |z| / sqrt(n used). No checks run
# before this test. Each number is printed rounded, as in Quorum's summary, and
# in full.

frame <- read.csv("PrePostStress.csv", stringsAsFactors = TRUE)
times <- levels(frame$time)               # After, Before
wide <- reshape(frame, idvar = "person", timevar = "time", direction = "wide")
after <- wide$stress.After; before <- wide$stress.Before
full <- function(x) sprintf("%.17g", x)
pvalue <- function(p) if (p < 0.001) "p < .001" else sprintf("p = %.3f", p)   # as Quorum shows p

cat("Data: N =", nrow(wide), "subjects\n")
for (t in times) {
    x <- frame$stress[frame$time == t]
    cat(sprintf("  %s: Mdn = %.2f, IQR = %.2f, n = %d   (Mdn = %s, IQR = %s)\n", t, median(x), IQR(x), length(x), full(median(x)), full(IQR(x))))
}

cat("\nPaired Wilcoxon signed-rank test (After minus Before)\n")
d <- after - before
d <- d[d != 0]                            # zero differences are left out
n <- length(d)
ranks <- rank(abs(d))                     # tied values get the average rank
positive <- sum(ranks[d > 0]); negative <- sum(ranks[d < 0])
w <- min(positive, negative)
ties <- table(ranks)
variance <- n * (n + 1) * (2 * n + 1) / 24 - sum(ties^3 - ties) / 48
z <- (abs(w - n * (n + 1) / 4) - 0.5) / sqrt(variance)
p <- 2 * pnorm(z, lower.tail = FALSE)
r <- abs(z) / sqrt(n)
check <- suppressWarnings(wilcox.test(after, before, paired = TRUE, exact = FALSE, correct = TRUE))
cat(sprintf("  z = %.2f, %s, r = %.2f; %d zero differences left out, n = %d\n", z, pvalue(p), r, nrow(wide) - n, n))
cat("  positive rank sum =", full(positive), ", negative rank sum =", full(negative), "\n")
cat("  z =", full(z), "\n")
cat("  p =", full(p), "\n")
cat("  r =", full(r), "\n")
cat("  p from wilcox.test(paired = TRUE, exact = FALSE, correct = TRUE), for comparison =", full(check$p.value), "\n")
