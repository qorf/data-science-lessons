# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CompareMeansOfSeveralOutputsWithControl.R
#
# Quorum's sequence for this design: the multivariate homogeneity of
# regression slopes check (the program x pretest interaction in
# cbind(posttest, confidence) ~ program * pretest), then the MANCOVA
# cbind(posttest, confidence) ~ program + pretest with Type II sums of squares
# and cross-products, each reported by Pillai's trace. Each Type II hypothesis
# matrix is the growth in the residual SSCP when the term is dropped from the
# model with every term that doesn't contain it.
# Each number is printed rounded, as in Quorum's summary, and in full.
# Standard's posttest mean (52.415) and Mentoring's and Standard's confidence
# means (50.735, 45.855) are exactly halfway between two-decimal values, so
# the last shown digit depends on the floating-point sum and the rounding
# rule (Quorum shows 52.42, 50.74 and 45.86).

frame <- read.csv("PretestPosttest.csv", stringsAsFactors = TRUE)
outputs <- c("posttest", "confidence")
groups <- levels(frame$program)               # Mentoring, Standard, Workshop
Y <- as.matrix(frame[, outputs])
p <- ncol(Y); N <- nrow(Y)
full <- function(x) sprintf("%.17g", x)
apa_p <- function(p) if (p < 0.001) "< .001" else sprintf("= %.3f", p)

cat("Data: N =", N, "\n")
for (o in outputs) for (g in groups) {
    x <- frame[[o]][frame$program == g]
    cat(sprintf("  %s (%s): M = %.2f, SD = %.2f, n = %d\n", o, g, mean(x), sd(x), length(x)))
}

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
k <- length(groups)
additive <- lm(Y ~ program + pretest, frame)

cat("\nHomogeneity of regression slopes, Pillai's trace\n")
interaction <- lm(Y ~ program * pretest, frame)
pillai("pretest x program", sscp(additive) - sscp(interaction), sscp(interaction), k - 1, interaction$df.residual)

cat("\nMANCOVA, Type II, Pillai's trace\n")
E <- sscp(additive); v <- additive$df.residual
pillai("pretest", sscp(lm(Y ~ program, frame)) - E, E, 1, v)
pillai("program", sscp(lm(Y ~ pretest, frame)) - E, E, k - 1, v)
