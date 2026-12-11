# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CompareSeveralRankedMeans.R
#
# Quorum's sequence for this design: each clinic's median and interquartile
# range (quartiles by R's default, type 7), then a Kruskal-Wallis test (with
# the tie correction) and epsilon squared = H (N + 1) / (N^2 - 1), then
# Nemenyi's pairwise test. With ties in the data, Quorum uses Nemenyi's
# chi-squared approximation with the tie correction (Sachs 1997; the same as
# PMCMRplus's kwAllPairsNemenyiTest with dist = "Chisquare"), written here from
# the formula: z = (difference of mean ranks) / sqrt(N (N + 1) / 12 (1/ni + 1/nj)),
# divided by sqrt(C), C = 1 - sum(t^3 - t) / (N^3 - N), and p from chi-squared
# with k - 1 degrees of freedom at z^2. Quorum lists the pairs in the order the
# clinics first appear in the file (North, East, West). Each number is printed
# rounded, as in Quorum's summary, and in full.

frame <- read.csv("SatisfactionRatings.csv")
full <- function(x) sprintf("%.17g", x)
pvalue <- function(p) if (p < 0.001) "p < .001" else sprintf("p = %.3f", p)   # as Quorum shows p

cat("Data: N =", nrow(frame), "\n")
for (g in sort(unique(frame$clinic))) {
    x <- frame$rating[frame$clinic == g]
    cat(sprintf("  %s: Mdn = %.2f, IQR = %.2f, n = %d   (Mdn = %s, IQR = %s)\n", g, median(x), IQR(x), length(x), full(median(x)), full(IQR(x))))
}

cat("\nKruskal-Wallis test (with the tie correction)\n")
kw <- kruskal.test(rating ~ clinic, frame)
N <- nrow(frame)
epsilon <- unname(kw$statistic) * (N + 1) / (N^2 - 1)
cat(sprintf("  H(%d) = %.2f, %s, epsilon squared = %.2f\n", kw$parameter, kw$statistic, pvalue(kw$p.value), epsilon))
cat("  H =", full(kw$statistic), "\n")
cat("  p =", full(kw$p.value), "\n")
cat("  epsilon squared =", full(epsilon), "\n")

cat("\nNemenyi's test, chi-squared approximation with the tie correction\n")
clinics <- unique(frame$clinic)           # North, East, West: the order in the file
ranks <- rank(frame$rating)
ties <- table(ranks)
C <- 1 - sum(ties^3 - ties) / (N^3 - N)
k <- length(clinics)
for (i in 1:(k - 1)) for (j in (i + 1):k) {
    left <- frame$clinic == clinics[i]; right <- frame$clinic == clinics[j]
    difference <- mean(ranks[left]) - mean(ranks[right])
    z <- difference / sqrt(N * (N + 1) / 12 * (1 / sum(left) + 1 / sum(right))) / sqrt(C)
    p <- pchisq(z^2, k - 1, lower.tail = FALSE)
    cat(sprintf("  %s and %s: difference = %.2f, %s   (difference = %s, p = %s)\n", clinics[i], clinics[j], difference, pvalue(p), full(difference), full(p)))
}
