# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CompareTwoGroupsOfOutputs.R
#
# Quorum's sequence for this design: Box's M test of equal covariance
# matrices across the groups of track, then a one-way MANOVA of reading,
# writing and speaking by track, reported by Pillai's trace. With two groups
# the four multivariate statistics give the same F (Hotelling's T-squared).
# Each number is printed rounded, as in Quorum's summary, and in full.

frame <- read.csv("ThreeOutcomes.csv", stringsAsFactors = TRUE)
outputs <- c("reading", "writing", "speaking")
groups <- levels(frame$track)                 # Evening, Morning
Y <- as.matrix(frame[, outputs])
full <- function(x) sprintf("%.17g", x)
apa_p <- function(p) if (p < 0.001) "< .001" else sprintf("= %.3f", p)

cat("Data: N =", nrow(frame), "\n")
for (o in outputs) for (g in groups) {
    x <- frame[[o]][frame$track == g]
    cat(sprintf("  %s (%s): M = %.2f, SD = %.2f, n = %d\n", o, g, mean(x), sd(x), length(x)))
}

# Box's M: M = (N - g) ln|S pooled| - sum (n_i - 1) ln|S_i|, with Box's
# chi-squared approximation M (1 - c).
cat("\nBox's M test of equal covariance matrices across track\n")
p <- ncol(Y); k <- length(groups); N <- nrow(Y)
sizes <- sapply(groups, function(g) sum(frame$track == g))
covs <- lapply(groups, function(g) cov(Y[frame$track == g, ]))
pooled <- Reduce(`+`, Map(function(S, n) (n - 1) * S, covs, sizes)) / (N - k)
M <- (N - k) * log(det(pooled)) - sum((sizes - 1) * sapply(covs, function(S) log(det(S))))
c1 <- (sum(1 / (sizes - 1)) - 1 / (N - k)) * (2 * p^2 + 3 * p - 1) / (6 * (p + 1) * (k - 1))
chi <- M * (1 - c1); df <- p * (p + 1) * (k - 1) / 2
pchi <- pchisq(chi, df, lower.tail = FALSE)
cat(sprintf("  M = %.2f, chi-squared(%d) = %.2f, p %s\n", M, df, chi, apa_p(pchi)))
cat("  M =", full(M), "\n  chi-squared =", full(chi), "\n  p =", full(pchi), "\n")

cat("\nOne-way MANOVA by track, Pillai's trace\n")
fit <- manova(Y ~ track, frame)
s <- summary(fit, test = "Pillai")$stats
cat(sprintf("  V = %.2f, F(%d, %d) = %.2f, p %s\n", s["track", "Pillai"], s["track", "num Df"], s["track", "den Df"],
            s["track", "approx F"], apa_p(s["track", "Pr(>F)"])))
cat("  V =", full(s["track", "Pillai"]), "\n  F =", full(s["track", "approx F"]), "\n  p =", full(s["track", "Pr(>F)"]), "\n")
