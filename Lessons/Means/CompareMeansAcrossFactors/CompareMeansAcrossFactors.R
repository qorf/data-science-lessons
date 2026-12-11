# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CompareMeansAcrossFactors.R
#
# Quorum's sequence for this design: the Brown-Forsythe test of equal
# variances across the six cells (Levene's test centered on each cell's
# median), then the factorial ANOVA with Type II sums of squares (each main
# effect adjusted for the other, the interaction for both), each effect with
# partial eta squared and its 95% interval (Steiger, 2004: the
# noncentralities lambda at which the observed F sits at the 97.5% and 2.5%
# points of the noncentral F, each turned into lambda / (lambda + df1 + df2 + 1)),
# then the whole model's F with R squared and an interval made the same way,
# then Tukey's HSD within each family: feedback's levels, timing's levels,
# and the six cells, each with the model's MSE and error df. Quorum lists
# levels in the order they first appear in the data (Written, Spoken;
# Immediate, Delayed, None), each pair as the first minus the second. It runs
# no normality check for this design.
# Each number is printed rounded, as in Quorum's summary, and in full.
#
# The data are balanced (10 per cell), so Types I, II and III agree here.
#
# Known difference: Immediate minus Delayed is exactly 9.325 (scores have one
# decimal, n = 20 per level), halfway at two decimals: Quorum prints 9.33,
# R and Python 9.32, from the last bit of floating-point summation.
# Tukey p-values from R's ptukey and SciPy's studentized_range can differ by
# up to about 1e-7 relative at small p; see ../CompareSeveralMeans, where an
# independent integration sided with SciPy.

frame <- read.csv("FeedbackStudy.csv", stringsAsFactors = TRUE)
frame$cell <- interaction(frame$feedback, frame$timing, sep = ".")
full <- function(x) sprintf("%.17g", x)
apa_p <- function(p) if (p < 0.001) "p < .001" else sprintf("p = %.3f", p)

cat("Data: N =", nrow(frame), "\n")
for (f in levels(frame$feedback)) for (t in levels(frame$timing)) {
    x <- frame$score[frame$feedback == f & frame$timing == t]
    cat(sprintf("  %s, %s: M = %.2f, SD = %.2f, n = %d\n", f, t, mean(x), sd(x), length(x)))
}

cat("\nBrown-Forsythe test of equal variances across the cells (Levene's test, median center)\n")
deviation <- abs(frame$score - ave(frame$score, frame$cell, FUN = median))
bf <- anova(lm(deviation ~ frame$cell))
cat(sprintf("  F(%d, %d) = %.2f, p = %.3f   (F = %s, p = %s)\n", bf$Df[1], bf$Df[2], bf$`F value`[1], bf$`Pr(>F)`[1],
            full(bf$`F value`[1]), full(bf$`Pr(>F)`[1])))

# Steiger's (2004) interval on partial eta squared from F.
eta_interval <- function(f, df1, df2) {
    lambda <- function(target) {
        if (pf(f, df1, df2) < target) return(0)
        uniroot(function(l) pf(f, df1, df2, ncp = l) - target, c(0, max(1, f * df1) * 64), tol = 1e-13)$root
    }
    l <- c(lambda(0.975), lambda(0.025))
    l / (l + df1 + df2 + 1)
}

cat("\nFactorial ANOVA, Type II sums of squares\n")
rss <- function(formula) sum(residuals(lm(formula, frame))^2)
full_model <- lm(score ~ feedback * timing, frame)
error_ss <- sum(residuals(full_model)^2)
error_df <- df.residual(full_model)
mse <- error_ss / error_df
effects <- list(
    feedback = c(rss(score ~ timing) - rss(score ~ feedback + timing), nlevels(frame$feedback) - 1),
    timing = c(rss(score ~ feedback) - rss(score ~ feedback + timing), nlevels(frame$timing) - 1),
    `feedback x timing` = c(rss(score ~ feedback + timing) - error_ss, (nlevels(frame$feedback) - 1) * (nlevels(frame$timing) - 1)))
for (name in names(effects)) {
    ss <- effects[[name]][1]; df <- effects[[name]][2]
    f <- (ss / df) / mse
    p <- pf(f, df, error_df, lower.tail = FALSE)
    partial <- ss / (ss + error_ss)
    ci <- eta_interval(f, df, error_df)
    cat(sprintf("  %s: F(%d, %d) = %.2f, MSE = %.2f, p = %.3g, partial eta squared = %.2f, 95%% CI [%.2f, %.2f]\n",
                name, df, error_df, f, mse, p, partial, ci[1], ci[2]))
    cat("    SS =", full(ss), " F =", full(f), " p =", full(p), "\n")
    cat("    partial eta squared =", full(partial), " 95% CI =", full(ci[1]), "to", full(ci[2]), "\n")
}
cat("  MSE =", full(mse), "\n")
model_df <- nrow(frame) - 1 - error_df
total_ss <- sum((frame$score - mean(frame$score))^2)
model_f <- ((total_ss - error_ss) / model_df) / mse
model_p <- pf(model_f, model_df, error_df, lower.tail = FALSE)
r2 <- 1 - error_ss / total_ss
r2_ci <- eta_interval(model_f, model_df, error_df)
cat(sprintf("  Model: F(%d, %d) = %.2f, p = %.3g, R squared = %.2f, 95%% CI [%.2f, %.2f]\n",
            model_df, error_df, model_f, model_p, r2, r2_ci[1], r2_ci[2]))
cat("    F =", full(model_f), " p =", full(model_p), " R squared =", full(r2), " 95% CI =", full(r2_ci[1]), "to", full(r2_ci[2]), "\n")

cat("\nTukey's HSD (first minus second), MSE and df from the model\n")
tukey <- function(groups) {
    order <- unique(as.character(groups))
    means <- tapply(frame$score, groups, mean)
    sizes <- tapply(frame$score, groups, length)
    k <- length(order)
    for (i in 1:(k - 1)) for (j in (i + 1):k) {
        a <- order[i]; b <- order[j]
        difference <- means[[a]] - means[[b]]
        t <- difference / sqrt(mse * (1 / sizes[[a]] + 1 / sizes[[b]]))
        p <- ptukey(sqrt(2) * abs(t), k, error_df, lower.tail = FALSE)
        cat(sprintf("  %s and %s: difference = %.2f, t(%d) = %.2f, %s   (difference = %s, t = %s, p = %s)\n",
                    a, b, difference, error_df, t, apa_p(p), full(difference), full(t), full(p)))
    }
}
tukey(frame$feedback)
tukey(frame$timing)
tukey(frame$cell)
