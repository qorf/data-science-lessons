# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CompareMeansOfSeveralOutputsAcrossFactors.R
#
# Quorum's sequence for this design: Box's M test of equal covariance
# matrices across the six program:track cells, then a two-way MANOVA of
# reading, writing and speaking by program, track and their interaction,
# with Type II sums of squares and cross-products, reported by Pillai's trace.
# Each Type II hypothesis matrix is the growth in the residual SSCP when the
# term is dropped from the model with every term that doesn't contain it
# (the data are balanced, 10 per cell, so Types I, II and III agree here).
# Each number is printed rounded, as in Quorum's summary, and in full.

frame <- read.csv("ThreeOutcomes.csv", stringsAsFactors = TRUE)
outputs <- c("reading", "writing", "speaking")
Y <- as.matrix(frame[, outputs])
cell <- interaction(frame$program, frame$track, sep = ", ", lex.order = TRUE)
full <- function(x) sprintf("%.17g", x)
apa_p <- function(p) if (p < 0.001) "< .001" else sprintf("= %.3f", p)

cat("Data: N =", nrow(frame), "\n")
for (o in outputs) for (g in levels(cell)) {
    x <- frame[[o]][cell == g]
    cat(sprintf("  %s (%s): M = %.2f, SD = %.2f, n = %d\n", o, g, mean(x), sd(x), length(x)))
}

# Box's M: M = (N - g) ln|S pooled| - sum (n_i - 1) ln|S_i|, with Box's
# chi-squared approximation M (1 - c).
cat("\nBox's M test of equal covariance matrices across program:track\n")
p <- ncol(Y); k <- nlevels(cell); N <- nrow(Y)
sizes <- as.vector(table(cell))
covs <- lapply(levels(cell), function(g) cov(Y[cell == g, ]))
pooled <- Reduce(`+`, Map(function(S, n) (n - 1) * S, covs, sizes)) / (N - k)
M <- (N - k) * log(det(pooled)) - sum((sizes - 1) * sapply(covs, function(S) log(det(S))))
c1 <- (sum(1 / (sizes - 1)) - 1 / (N - k)) * (2 * p^2 + 3 * p - 1) / (6 * (p + 1) * (k - 1))
chi <- M * (1 - c1); df <- p * (p + 1) * (k - 1) / 2
pchi <- pchisq(chi, df, lower.tail = FALSE)
cat(sprintf("  M = %.2f, chi-squared(%d) = %.2f, p %s\n", M, df, chi, apa_p(pchi)))
cat("  M =", full(M), "\n  chi-squared =", full(chi), "\n  p =", full(pchi), "\n")

# Pillai's trace V = trace(H (H + E)^-1), F as in R's summary.manova.
sscp <- function(model) crossprod(residuals(model))
pillai <- function(label, H, E, q, v) {
    V <- sum(diag(H %*% solve(H + E)))
    s <- min(p, q); m <- (abs(p - q) - 1) / 2; n <- (v - p - 1) / 2
    df1 <- s * (2 * m + s + 1); df2 <- s * (2 * n + s + 1)
    F <- df2 / df1 * V / (s - V); pv <- pf(F, df1, df2, lower.tail = FALSE)
    cat(sprintf("  %s: V = %.2f, F(%g, %g) = %.2f, p %s\n", label, V, df1, df2, F, apa_p(pv)))
    cat("    V =", full(V), "\n    F =", full(F), "\n    p =", full(pv), "\n")
}
cat("\nTwo-way MANOVA, Type II, Pillai's trace\n")
E <- sscp(lm(Y ~ program * track, frame)); v <- N - k
additive <- sscp(lm(Y ~ program + track, frame))
pillai("program", sscp(lm(Y ~ track, frame)) - additive, E, nlevels(frame$program) - 1, v)
pillai("track", sscp(lm(Y ~ program, frame)) - additive, E, nlevels(frame$track) - 1, v)
pillai("program x track", additive - E, E, (nlevels(frame$program) - 1) * (nlevels(frame$track) - 1), v)
