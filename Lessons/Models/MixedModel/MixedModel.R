# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Uses the lme4 package (install.packages("lme4")) for the mixed model.
# Run from this folder:
#     Rscript MixedModel.R
#
# Quorum's sequence for this design: one step, a linear mixed model of score
# on hours with a random intercept for each classroom, fitted by restricted
# maximum likelihood (REML). Quorum reports the likelihood ratio test of the
# fixed effects against the intercept-only model (both refitted by maximum
# likelihood, as REML likelihoods can't compare different fixed effects),
# each fixed effect with its standard error, a 95% confidence interval and a
# z test from the normal distribution (estimate +/- 1.96 SE), the variances
# of the intercepts and of the residuals, the intraclass correlation, and the
# REML fit's AIC and BIC (4 parameters: 2 fixed effects and 2 variances).
# Each number is printed rounded, as in Quorum's summary, and in full.

suppressMessages(library(lme4))
frame <- read.csv("ClassroomScores.csv", stringsAsFactors = TRUE)
full <- function(x) sprintf("%.17g", x)
apa_p <- function(p) if (p < 0.001) "< .001" else sprintf("= %.3f", p)

cat("Data: N =", nrow(frame), "\n")
cat(sprintf("  score: M = %.2f, SD = %.2f, n = %d\n", mean(frame$score), sd(frame$score), nrow(frame)))

model <- lmer(score ~ hours + (1 | classroom), frame, REML = TRUE)

cat("\nLikelihood ratio test of the fixed effects (maximum likelihood fits)\n")
ml <- lmer(score ~ hours + (1 | classroom), frame, REML = FALSE)
null <- lmer(score ~ 1 + (1 | classroom), frame, REML = FALSE)
chi <- 2 * (as.numeric(logLik(ml)) - as.numeric(logLik(null)))
pchi <- pchisq(chi, 1, lower.tail = FALSE)
cat(sprintf("  chi-squared(1) = %.2f, p %s\n", chi, apa_p(pchi)))
cat("  chi-squared =", full(chi), "\n  p =", full(pchi), "\n")

cat("\nFixed effects (REML)\n")
co <- summary(model)$coefficients
for (r in rownames(co)) {
    b <- co[r, "Estimate"]; se <- co[r, "Std. Error"]; z <- b / se; p <- 2 * pnorm(-abs(z))
    low <- b - qnorm(0.975) * se; high <- b + qnorm(0.975) * se
    cat(sprintf("  %s: B = %.2f, SE = %.2f, 95%% CI [%.2f, %.2f], z = %.2f, p %s\n", r, b, se, low, high, z, apa_p(p)))
    cat("    B =", full(b), "\n    SE =", full(se), "\n    95% CI =", full(low), "to", full(high), "\n    z =", full(z), "\n    p =", full(p), "\n")
}

cat("\nVariances (REML)\n")
vc <- as.data.frame(VarCorr(model))
intercepts <- vc$vcov[vc$grp == "classroom"]; residual <- vc$vcov[vc$grp == "Residual"]
icc <- intercepts / (intercepts + residual)
cat(sprintf("  intercepts = %.2f, residuals = %.2f, intraclass correlation = %.2f\n", intercepts, residual, icc))
cat("  intercepts =", full(intercepts), "\n  residuals =", full(residual), "\n  intraclass correlation =", full(icc), "\n")
cat(sprintf("  AIC = %.2f, BIC = %.2f\n", AIC(model), BIC(model)))
cat("  AIC =", full(AIC(model)), "\n  BIC =", full(BIC(model)), "\n")
