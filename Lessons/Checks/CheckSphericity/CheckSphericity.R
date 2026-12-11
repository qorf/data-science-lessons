# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CheckSphericity.R
#
# Quorum runs one step for this design: Mauchly's test of sphericity for the
# repeated input week (4 weeks, 25 people), with the Greenhouse-Geisser and
# Huynh-Feldt epsilons. W comes from base R's mauchly.test; the
# chi-squared, p and epsilons are written out from their formulas (Mauchly, 1940;
# Greenhouse & Geisser, 1959; Huynh & Feldt, 1976), on orthonormal contrasts
# of the weeks.
# Each number is printed rounded, as in Quorum's summary, and in full.

frame <- read.csv("RecallOverWeeks.csv", stringsAsFactors = TRUE)
full <- function(x) sprintf("%.17g", x)

wide <- reshape(frame, idvar = "person", timevar = "week", direction = "wide")
Y <- as.matrix(wide[, paste0("recall.", levels(frame$week))])
n <- nrow(Y); k <- ncol(Y); d <- k - 1
cat("Data:", n, "people,", k, "weeks\n")
for (j in seq_len(k)) cat(sprintf("  %s: M = %.2f, SD = %.2f\n", levels(frame$week)[j], mean(Y[, j]), sd(Y[, j])))

cat("\nMauchly's test of sphericity, week\n")
mt <- mauchly.test(lm(Y ~ 1), X = ~1)
W <- unname(mt$statistic)
chi <- -(n - 1 - (2 * d^2 + d + 2) / (6 * d)) * log(W)
df <- d * (d + 1) / 2 - 1
# p with the second-order term of the chi-squared approximation (Anderson,
# 1958, section 10.7): Pr(chi2_df > chi) + w2 (Pr(chi2_df+4 > chi) - Pr(chi2_df > chi)).
# Quorum and the Python script use this textbook w2, with 3d in its last
# factor (d = 3 contrasts). R's mauchly.test (R 4.6.2, stats:::mauchly.test.SSD)
# has 3p there, p = 4 columns, so its p is a little larger: 3.0189e-18 against
# 3.0050e-18. Both are printed; Quorum's summary shows only p < .001.
nu <- n - 1
rho <- 1 - (2 * d^2 + d + 2) / (6 * d * nu)
w2 <- (d + 2) * (d - 1) * (d - 2) * (2 * d^3 + 6 * d^2 + 3 * d + 2) / (288 * d^2 * nu^2 * rho^2)
pv <- pchisq(chi, df, lower.tail = FALSE) + w2 * (pchisq(chi, df + 4, lower.tail = FALSE) - pchisq(chi, df, lower.tail = FALSE))

C <- qr.Q(qr(cbind(1, contr.poly(k))))[, -1]   # orthonormal contrasts
S <- t(C) %*% cov(Y) %*% C
gg <- sum(diag(S))^2 / (d * sum(S * S))
hf <- (n * d * gg - 2) / (d * (n - 1 - d * gg))  # one group, so no Lecoutre term
cat(sprintf("  W = %.2f, chi-squared(%d) = %.2f, p = %.3g; Greenhouse-Geisser epsilon = %.2f, Huynh-Feldt epsilon = %.2f\n",
            W, df, chi, pv, gg, hf))
cat("  W =", full(W), "\n")
cat("  chi-squared =", full(chi), "\n")
cat("  p =", full(pv), "\n")
cat("  p from mauchly.test =", full(mt$p.value), "\n")
cat("  Greenhouse-Geisser epsilon =", full(gg), "\n")
cat("  Huynh-Feldt epsilon =", full(hf), "\n")
