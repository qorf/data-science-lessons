# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CheckEqualCovariances.R
#
# Quorum runs one step for this design: Box's M test that the covariance
# matrices of reading, writing and speaking are equal across the three
# programs. Box's M and its chi-squared approximation (Box, 1949) are written
# out from the formula, since base R has no Box's M; heplots::boxM gives the
# same chi-squared (15.404169949613861 in the Compute project's references).
# Each number is printed rounded, as in Quorum's summary, and in full.

frame <- read.csv("ThreeOutcomes.csv", stringsAsFactors = TRUE)
outputs <- c("reading", "writing", "speaking")
full <- function(x) sprintf("%.17g", x)

groups <- levels(frame$program)
k <- length(groups)                  # groups
p <- length(outputs)                 # outputs
N <- nrow(frame)
cat("Data: N =", N, "\n")
covariances <- list(); sizes <- numeric()
for (g in groups) {
    x <- as.matrix(frame[frame$program == g, outputs])
    covariances[[g]] <- cov(x)       # unbiased (n - 1) covariance matrix
    sizes[g] <- nrow(x)
    cat(sprintf("  %s: n = %d\n", g, nrow(x)))
}
pooled <- Reduce(`+`, Map(function(s, n) (n - 1) * s, covariances, sizes)) / (N - k)

# M = (N - k) ln|S pooled| - sum over groups of (n_i - 1) ln|S_i|
M <- (N - k) * log(det(pooled)) - sum((sizes - 1) * sapply(covariances, function(s) log(det(s))))
# Box's correction: chi-squared = M (1 - c), df = p (p + 1) (k - 1) / 2
c1 <- (2 * p^2 + 3 * p - 1) / (6 * (p + 1) * (k - 1)) * (sum(1 / (sizes - 1)) - 1 / (N - k))
chi <- M * (1 - c1)
df <- p * (p + 1) * (k - 1) / 2
pv <- pchisq(chi, df, lower.tail = FALSE)

cat("\nBox's M test of equal covariance matrices across program\n")
cat(sprintf("  M = %.2f, chi-squared(%d) = %.2f, p = %.3f\n", M, df, chi, pv))
cat("  M =", full(M), "\n")
cat("  chi-squared =", full(chi), "\n")
cat("  p =", full(pv), "\n")
