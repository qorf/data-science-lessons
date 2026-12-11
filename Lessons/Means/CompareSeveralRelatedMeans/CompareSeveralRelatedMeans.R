# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CompareSeveralRelatedMeans.R
#
# Quorum's sequence for this design: a Shapiro-Wilk test for each week, then
# the one-way repeated measures ANOVA. Mauchly's test of sphericity decides
# whether the degrees of freedom and p are corrected with the
# Greenhouse-Geisser epsilon (here they are). The effect size is generalized
# eta squared (Olejnik and Algina, 2003): SS(week) / (SS(week) + SS(people) +
# SS(error)). MSE = SS(error) / the uncorrected error df. Then Tukey's HSD for
# every pair of weeks, with that MSE, t = difference / sqrt(2 MSE / n), and p
# from the studentized range with 4 means and the corrected df (error df x
# epsilon), as Quorum computes it (the lesson's review notes explain this
# choice). Each pair is the first week minus the second.
# Each number is printed rounded, as in Quorum's summary, and in full.
#
# Mauchly's (1940) W is computed on the covariance S of p = k - 1
# orthonormal contrasts, W = det(S) / (trace(S) / p)^p, with p from the
# chi-squared approximation with its second-order term (as in Anderson's An
# Introduction to Multivariate Statistical Analysis), as Quorum computes it;
# epsilon = trace(S)^2 / (p trace(S^2)) (Greenhouse and Geisser, 1959). Base
# R's mauchly.test and anova(..., test = "Spherical") are printed beside them
# as a check.
#
# Known differences:
# - Mauchly's p: base R's mauchly.test gives 3.0189e-18, Quorum and the
#   formula here 3.0050e-18 (the listener program in the lesson prints
#   Quorum's: 3.0050277356082825e-18). The W and the first-order term agree;
#   R's second-order term is 122/119 times the formula's, the value the
#   formula gives with 3p replaced by 3k (k = 4 columns, p = 3 contrasts) in
#   (2p^3 + 6p^2 + 3p + 2). The term is 0 when p = 2, so the 3-level designs
#   in the other lessons agree exactly.
# - Tukey p-values: R's ptukey and SciPy's studentized_range differ by up to
#   about 3e-6 relative for the smallest p here (7.3e-08). Quorum's (from the
#   listener program) is 7.3006622e-08, within 1.5e-7 of SciPy's 7.3006611e-08;
#   R's ptukey gives 7.3006807e-08. See also ../CompareSeveralMeans, where an
#   independent integration sided with SciPy.

frame <- read.csv("RecallOverWeeks.csv", stringsAsFactors = TRUE)
weeks <- levels(frame$week)                          # Week1 ... Week4
wide <- reshape(frame, idvar = "person", timevar = "week", direction = "wide")
y <- as.matrix(wide[, paste0("recall.", weeks)])
n <- nrow(y); k <- ncol(y)
full <- function(x) sprintf("%.17g", x)
apa_p <- function(p) if (p < 0.001) "p < .001" else sprintf("p = %.3f", p)

cat("Data: N =", n, "subjects\n")
for (j in 1:k) cat(sprintf("  %s: M = %.2f, SD = %.2f, n = %d\n", weeks[j], mean(y[, j]), sd(y[, j]), n))

cat("\nShapiro-Wilk test of normality, each week\n")
for (j in 1:k) {
    s <- shapiro.test(y[, j])
    cat(sprintf("  %s: W = %.2f, p = %.3f   (W = %s, p = %s)\n", weeks[j], s$statistic, s$p.value, full(s$statistic), full(s$p.value)))
}

cat("\nMauchly's test of sphericity\n")
mauchly <- function(s, df) {
    p <- nrow(s)
    w <- det(s) / (sum(diag(s)) / p)^p
    rho <- 1 - (2 * p^2 + p + 2) / (6 * p * df)
    z <- -df * rho * log(w)
    f <- p * (p + 1) / 2 - 1
    omega2 <- (p + 2) * (p - 1) * (p - 2) * (2 * p^3 + 6 * p^2 + 3 * p + 2) / (288 * (df * p * rho)^2)
    tail <- pchisq(z, f, lower.tail = FALSE)
    c(w, tail + omega2 * (pchisq(z, f + 4, lower.tail = FALSE) - tail))
}
contrasts <- qr.Q(qr(cbind(1, contr.poly(k))))[, -1]          # orthonormal, orthogonal to the mean
s <- cov(y %*% contrasts)
m <- mauchly(s, n - 1)
epsilon <- sum(diag(s))^2 / ((k - 1) * sum(diag(s %*% s)))
fit <- lm(y ~ 1)
r_check <- mauchly.test(fit, X = ~1)
check <- anova(fit, X = ~1, test = "Spherical")
cat(sprintf("  W = %.2f, p = %.3g, Greenhouse-Geisser epsilon = %.2f\n", m[1], m[2], epsilon))
cat("  W =", full(m[1]), "\n")
cat("  p =", full(m[2]), "\n")
cat("  epsilon =", full(epsilon), "\n")
cat("  (base R's mauchly.test: W =", full(r_check$statistic), ", p =", full(r_check$p.value), ")\n")

cat("\nRepeated measures ANOVA\n")
grand <- mean(y)
ss_week <- n * sum((colMeans(y) - grand)^2)
ss_people <- k * sum((rowMeans(y) - grand)^2)
ss_error <- sum((y - grand)^2) - ss_week - ss_people
df1 <- k - 1; df2 <- (n - 1) * (k - 1)
mse <- ss_error / df2
f <- (ss_week / df1) / mse
p <- pf(f, df1, df2, lower.tail = FALSE)
p_gg <- pf(f, df1 * epsilon, df2 * epsilon, lower.tail = FALSE)
generalized <- ss_week / (ss_week + ss_people + ss_error)
cat(sprintf("  F(%.2f, %.2f) = %.2f, MSE = %.2f, %s, generalized eta squared = %.2f\n",
            df1 * epsilon, df2 * epsilon, f, mse, apa_p(p_gg), generalized))
cat("  F =", full(f), "\n")
cat("  corrected df =", full(df1 * epsilon), "and", full(df2 * epsilon), "\n")
cat("  MSE =", full(mse), "\n")
cat("  p corrected =", full(p_gg), ", uncorrected =", full(p), "\n")
cat("  (base R's anova, test = \"Spherical\": F =", full(check$F[1]), ", G-G p =", full(check$`G-G Pr`[1]), ")\n")
cat("  generalized eta squared =", full(generalized), "\n")

cat("\nTukey's HSD (first minus second), MSE as above, df = error df x epsilon\n")
df_tukey <- df2 * epsilon
for (i in 1:(k - 1)) for (j in (i + 1):k) {
    difference <- mean(y[, i]) - mean(y[, j])
    t <- difference / sqrt(2 * mse / n)
    pt <- ptukey(sqrt(2) * abs(t), k, df_tukey, lower.tail = FALSE)
    cat(sprintf("  %s and %s: difference = %.2f, t(%.2f) = %.2f, %s   (difference = %s, t = %s, p = %s)\n",
                weeks[i], weeks[j], difference, df_tukey, t, apa_p(pt), full(difference), full(t), full(pt)))
}
