# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript PrincipalComponentAnalysis.R
#
# Quorum's sequence for this design: each item's mean and standard deviation,
# Bartlett's test of sphericity, the Kaiser-Meyer-Olkin measure of sampling
# adequacy, a principal component analysis of the correlation matrix, then an
# orthogonal varimax rotation of the loadings. Bartlett's test and the KMO
# measure are written from their formulas:
#   Bartlett: chi-squared = -(n - 1 - (2p + 5) / 6) ln |R|, df = p (p - 1) / 2
#   KMO: sum of squared correlations / (that sum + sum of squared partial
#        correlations), over every pair of different items; the partial
#        correlations come from the inverse of R.
# Quorum keeps every component (all eight), not only those with eigenvalues
# above 1, and rotates all eight. Its summary does not print the rotated
# loadings, so the rotation below has no Quorum numbers to compare with; it is
# here to follow the same steps. It matches the Python script to about 1e-7
# (relative), not further: near its best the varimax criterion is very flat, so
# each program's stopping rule decides the last digits. With all
# eight components each item's communality is 1, so Kaiser normalization
# changes nothing. varimax's default stopping point (eps = 1e-5) stops before
# the criterion settles, so eps is set much smaller. The rotated components are
# put in order of their sums of squared loadings, with signs that make each
# column sum positive, since a rotation's columns have no set order or sign.
# Each number is printed rounded, as in Quorum's summary, and in full.

frame <- read.csv("SurveyItems.csv")
items <- as.matrix(frame[, paste0("item", 1:8)])
n <- nrow(items); p <- ncol(items)
full <- function(x) sprintf("%.17g", x)
pvalue <- function(p) if (p < 0.001) "p < .001" else sprintf("p = %.3f", p)   # as Quorum shows p

cat("Data: N =", n, "\n")
for (item in colnames(items)) {
    x <- items[, item]
    cat(sprintf("  %s: M = %.2f, SD = %.2f, n = %d   (M = %s, SD = %s)\n", item, mean(x), sd(x), length(x), full(mean(x)), full(sd(x))))
}

R <- cor(items)

cat("\nBartlett's test of sphericity\n")
chi <- -(n - 1 - (2 * p + 5) / 6) * log(det(R))
df <- p * (p - 1) / 2
pv <- pchisq(chi, df, lower.tail = FALSE)
cat(sprintf("  chi-squared(%d) = %.2f, %s   (chi-squared = %s, p = %s)\n", df, chi, pvalue(pv), full(chi), full(pv)))

cat("\nKaiser-Meyer-Olkin measure of sampling adequacy\n")
inverse <- solve(R)
partial <- -inverse / sqrt(outer(diag(inverse), diag(inverse)))
off <- row(R) != col(R)
kmo <- sum(R[off]^2) / (sum(R[off]^2) + sum(partial[off]^2))
cat(sprintf("  KMO = %.2f   (KMO = %s)\n", kmo, full(kmo)))

cat("\nPrincipal component analysis (correlation matrix)\n")
e <- eigen(R, symmetric = TRUE)
share <- e$values / p
cat("  components with eigenvalue above 1:", sum(e$values > 1), "; Quorum keeps all", p, "\n")
for (i in 1:p) {
    cat(sprintf("  component %d: eigenvalue = %.2f (%.1f%% of the variance)   (eigenvalue = %s, share = %s)\n",
                i, e$values[i], 100 * share[i], full(e$values[i]), full(share[i])))
}

cat("\nOrthogonal varimax rotation of all", p, "components (not printed by Quorum's summary)\n")
loadings <- e$vectors %*% diag(sqrt(e$values))
rotated <- unclass(varimax(loadings, normalize = TRUE, eps = 1e-14)$loadings)
rotated <- rotated[, order(-colSums(rotated^2))]
rotated <- sweep(rotated, 2, sign(colSums(rotated)), "*")
dimnames(rotated) <- list(colnames(items), paste0("RC", 1:p))
print(round(rotated, 2))
cat("  sums of squared loadings:", full(colSums(rotated^2)), "\n")
