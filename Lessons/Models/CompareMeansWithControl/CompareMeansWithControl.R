# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CompareMeansWithControl.R
#
# Quorum's sequence for this design: the homogeneity of regression slopes
# check (the program x pretest interaction in posttest ~ program * pretest,
# Type II), then the ANCOVA posttest ~ program + pretest with Type II sums of
# squares, partial eta squared and its 95% confidence interval (Steiger,
# 2004: invert the noncentral F for the noncentrality lambda at each bound,
# then eta squared = lambda / (lambda + df1 + df2 + 1)), the adjusted means
# with pretest held at its mean, and the pairwise differences of the
# adjusted means with a Bonferroni correction.
# Each number is printed rounded, as in Quorum's summary, and in full.
# Standard's and Workshop's posttest means are exactly 52.415 and 60.525,
# halfway between two-decimal values, so the last shown digit depends on the
# floating-point sum and the rounding rule (Quorum shows 52.42 and 60.52).

frame <- read.csv("PretestPosttest.csv", stringsAsFactors = TRUE)
groups <- levels(frame$program)               # Mentoring, Standard, Workshop
full <- function(x) sprintf("%.17g", x)
apa_p <- function(p) if (p < 0.001) "< .001" else sprintf("= %.3f", p)

cat("Data: N =", nrow(frame), "\n")
for (g in groups) {
    x <- frame$posttest[frame$program == g]
    cat(sprintf("  posttest (%s): M = %.2f, SD = %.2f, n = %d\n", g, mean(x), sd(x), length(x)))
}
cat(sprintf("  pretest: M = %.2f, SD = %.2f\n", mean(frame$pretest), sd(frame$pretest)))

# The interaction is the last term, so its sequential test is its Type II test.
cat("\nHomogeneity of regression slopes (program x pretest)\n")
slopes <- anova(lm(posttest ~ program * pretest, frame))["program:pretest", ]
cat(sprintf("  F(%d, %d) = %.2f, p %s\n", slopes$Df, anova(lm(posttest ~ program * pretest, frame))["Residuals", "Df"],
            slopes$`F value`, apa_p(slopes$`Pr(>F)`)))
cat("  F =", full(slopes$`F value`), "\n  p =", full(slopes$`Pr(>F)`), "\n")

# 95% interval on partial eta squared from F (Steiger, 2004).
noncentrality <- function(f, df1, df2, target) {
    if (pf(f, df1, df2) < target) return(0)
    upper <- 1
    while (pf(f, df1, df2, ncp = upper) > target) upper <- upper * 2
    uniroot(function(l) pf(f, df1, df2, ncp = l) - target, c(0, upper), tol = 1e-12)$root
}
eta_interval <- function(f, df1, df2) {
    l <- c(noncentrality(f, df1, df2, 0.975), noncentrality(f, df1, df2, 0.025))
    l / (l + df1 + df2 + 1)
}

# With one factor and one covariate, Type II drops each term from the
# additive model: drop1 gives exactly that.
cat("\nANCOVA, Type II\n")
model <- lm(posttest ~ program + pretest, frame)
table <- drop1(model, test = "F")
dfe <- model$df.residual; mse <- sum(residuals(model)^2) / dfe
for (term in c("pretest", "program")) {
    ss <- table[term, "Sum of Sq"]; df1 <- table[term, "Df"]; f <- table[term, "F value"]; p <- table[term, "Pr(>F)"]
    pes <- ss / (ss + sum(residuals(model)^2)); ci <- eta_interval(f, df1, dfe)
    cat(sprintf("  %s: F(%d, %d) = %.2f, MSE = %.2f, p %s, partial eta squared = %.2f, 95%% CI [%.2f, %.2f]\n",
                term, df1, dfe, f, mse, apa_p(p), pes, ci[1], ci[2]))
    cat("    F =", full(f), "\n    MSE =", full(mse), "\n    p =", full(p), "\n    partial eta squared =", full(pes),
        "\n    95% CI =", full(ci[1]), "to", full(ci[2]), "\n")
}

cat("\nAdjusted means (pretest at its mean)\n")
at <- data.frame(program = factor(groups, levels = groups), pretest = mean(frame$pretest))
fit <- predict(model, at, se.fit = TRUE)
critical <- qt(0.975, dfe)
for (i in seq_along(groups)) {
    low <- fit$fit[i] - critical * fit$se.fit[i]; high <- fit$fit[i] + critical * fit$se.fit[i]
    cat(sprintf("  %s: M = %.2f, 95%% CI [%.2f, %.2f]\n", groups[i], fit$fit[i], low, high))
    cat("    M =", full(fit$fit[i]), "\n    95% CI =", full(low), "to", full(high), "\n")
}

# The difference of two adjusted means at the same pretest is the difference
# of their rows of the design times the coefficients; its variance comes
# from the coefficients' covariance matrix.
cat("\nPairwise differences of the adjusted means, Bonferroni\n")
X <- model.matrix(~ program + pretest, at)
pairs <- combn(length(groups), 2)
for (k in seq_len(ncol(pairs))) {
    i <- pairs[1, k]; j <- pairs[2, k]
    w <- X[i, ] - X[j, ]
    difference <- sum(w * coef(model)); se <- sqrt(drop(t(w) %*% vcov(model) %*% w))
    t <- difference / se; p <- min(1, ncol(pairs) * 2 * pt(-abs(t), dfe))
    cat(sprintf("  %s - %s: difference = %.2f, SE = %.2f, t(%d) = %.2f, p %s\n", groups[i], groups[j], difference, se, dfe, t, apa_p(p)))
    cat("    difference =", full(difference), "\n    SE =", full(se), "\n    t =", full(t), "\n    p =", full(p), "\n")
}
