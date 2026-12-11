# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript Regression.R
#
# Quorum's sequence for this design (three numerical inputs, one numerical
# output): the mean and standard deviation of each variable, then a multiple
# linear regression by ordinary least squares: the model's F test, R squared
# with its 95% confidence interval, adjusted R squared, and each input's
# coefficient B with its standard error, 95% confidence interval (B +/- the
# t critical value on n - p - 1 degrees of freedom times SE), t and p. No
# checks run before the test. R squared's interval inverts the noncentral F
# distribution (Steiger, 2004): the noncentralities lambda at which the
# observed F is the 97.5th and 2.5th percentile (0 if even the central F is
# below that), each turned into lambda / (lambda + df1 + df2 + 1). Each number
# is printed rounded, as in Quorum's summary, and in full.

frame <- read.csv("StudyHabits.csv")
inputs <- c("hours", "sleep", "practiceTests")
full <- function(x) sprintf("%.17g", x)

cat("Data: N =", nrow(frame), "\n")
for (v in c(inputs, "exam")) {
    x <- frame[[v]]
    cat(sprintf("  %s: M = %.2f, SD = %.2f, n = %d   (M = %s, SD = %s)\n", v, mean(x), sd(x), length(x), full(mean(x)), full(sd(x))))
}

cat("\nMultiple linear regression, exam on hours, sleep and practiceTests\n")
fit <- lm(exam ~ hours + sleep + practiceTests, frame)
s <- summary(fit)
f <- unname(s$fstatistic[1]); df1 <- unname(s$fstatistic[2]); df2 <- unname(s$fstatistic[3])
p <- pf(f, df1, df2, lower.tail = FALSE)
lambda <- function(f, df1, df2, target) {
    if (pf(f, df1, df2) < target) return(0)
    high <- max(1, f * df1)
    while (pf(f, df1, df2, ncp = high) > target) high <- high * 2
    uniroot(function(l) pf(f, df1, df2, ncp = l) - target, c(0, high), tol = 1e-14)$root
}
# R's noncentral F (pf with ncp, AS 226) stops summing at an error of about
# 1e-9 and SciPy's (Boost) differs from it there, so this interval's bounds
# agree with Regression.py to about 4e-9 relative, not to full precision.
bounds <- sapply(c(0.975, 0.025), function(target) { l <- lambda(f, df1, df2, target); l / (l + df1 + df2 + 1) })
cat(sprintf("  F(%d, %d) = %.2f, p = %.3g, R squared = %.2f, 95%% CI [%.2f, %.2f], adjusted R squared = %.2f\n",
            df1, df2, f, p, s$r.squared, bounds[1], bounds[2], s$adj.r.squared))
cat("  F =", full(f), "\n")
cat("  p =", full(p), "\n")
cat("  R squared =", full(s$r.squared), "\n")
cat("  95% CI =", full(bounds[1]), "to", full(bounds[2]), "\n")
cat("  adjusted R squared =", full(s$adj.r.squared), "\n")
ci <- confint(fit, level = 0.95)
cat("\nCoefficients\n")
for (v in inputs) {
    row <- s$coefficients[v, ]
    cat(sprintf("  %s: B = %.2f, SE = %.2f, 95%% CI [%.2f, %.2f], t(%d) = %.2f, p = %.3f\n", v, row[1], row[2], ci[v, 1], ci[v, 2], df2, row[3], row[4]))
    cat("    B =", full(row[1]), " SE =", full(row[2]), " t =", full(row[3]), " p =", full(row[4]), "\n")
    cat("    95% CI =", full(ci[v, 1]), "to", full(ci[v, 2]), "\n")
}
