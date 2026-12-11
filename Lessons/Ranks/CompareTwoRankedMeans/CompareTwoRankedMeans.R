# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CompareTwoRankedMeans.R
#
# Quorum's sequence for this design (set to compare ranks, Nonparametric):
# each group's median and interquartile range (quartiles by R's default,
# type 7), then a Mann-Whitney U test. U is the smaller of the two U values;
# z is the normal approximation with the tie correction and the continuity
# correction, and Rosenthal's r = |z| / sqrt(N). No checks run before this
# test. Each number is printed rounded, as in Quorum's summary, and in full.

frame <- read.csv("TutoringScores.csv", stringsAsFactors = TRUE)
groups <- levels(frame$tutoring)          # Tutored, Untutored
a <- frame$score[frame$tutoring == groups[1]]
b <- frame$score[frame$tutoring == groups[2]]
full <- function(x) sprintf("%.17g", x)
pvalue <- function(p) if (p < 0.001) "p < .001" else sprintf("p = %.3f", p)   # as Quorum shows p

cat("Data: N =", nrow(frame), "\n")
for (g in groups) {
    x <- frame$score[frame$tutoring == g]
    cat(sprintf("  %s: Mdn = %.2f, IQR = %.2f, n = %d   (Mdn = %s, IQR = %s)\n", g, median(x), IQR(x), length(x), full(median(x)), full(IQR(x))))
}

cat(sprintf("\nMann-Whitney U test (%s and %s)\n", groups[1], groups[2]))
n1 <- length(a); n2 <- length(b); N <- n1 + n2
ranks <- rank(c(a, b))                    # ranked together; ties get the average rank
u1 <- n1 * n2 + n1 * (n1 + 1) / 2 - sum(ranks[1:n1])
u2 <- n1 * n2 + n2 * (n2 + 1) / 2 - sum(ranks[(n1 + 1):N])
u <- min(u1, u2)
ties <- table(ranks)
variance <- n1 * n2 / 12 * ((N + 1) - sum(ties^3 - ties) / (N * (N - 1)))
z <- (u - n1 * n2 / 2 + 0.5) / sqrt(variance)  # U is below its mean, so the correction adds a half
p <- 2 * pnorm(z)
r <- abs(z) / sqrt(N)
check <- suppressWarnings(wilcox.test(a, b, exact = FALSE, correct = TRUE))
cat(sprintf("  U = %.2f, %s, r = %.2f\n", u, pvalue(p), r))
cat("  U =", full(u), "\n")
cat("  z =", full(z), "\n")
cat("  p =", full(p), "\n")
cat("  r =", full(r), "\n")
cat("  p from wilcox.test(exact = FALSE, correct = TRUE), for comparison =", full(check$p.value), "\n")
