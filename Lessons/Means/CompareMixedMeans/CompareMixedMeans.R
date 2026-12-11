# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CompareMixedMeans.R
#
# Quorum's sequence for this design: the mixed-design ANOVA, with group
# between people and session within them. Mauchly's test of sphericity (on
# the pooled within-group covariance of the session contrasts) decides
# whether session's degrees of freedom are corrected; here it is not
# significant, so Quorum's summary doesn't mention it and uses the
# uncorrected df. It is printed here as the step that made that choice.
# Session and group x session are tested against the session x person error,
# group against the people-within-groups error; MSE = error SS / error df;
# generalized eta squared (Olejnik and Algina, 2003) = SS(effect) /
# (SS(effect) + SS(people within groups) + SS(session x person error)). Then
# Tukey's HSD within each family: session's levels (session x person MSE,
# n = 30), group's levels (people-within-groups MSE, n = 45, df 28), and the
# six cells (session x person MSE and df for every pair, n = 15). Quorum lists
# levels in the order they first appear in the data, each pair as the first
# minus the second. It runs no normality or variance check for this design.
# Each number is printed rounded, as in Quorum's summary, and in full.
# Mauchly's W and p are computed from the formula (as in
# ../CompareSeveralRelatedMeans) and checked against base R's mauchly.test;
# the F tests against base R's aov with an Error term.
#
# Known difference: Tukey p-values below about 1e-6 are not reliable to many
# digits in R or SciPy, and Quorum prints them all as p < .001. Below about
# 1e-11 R's ptukey stops falling (about 7.3e-12 for several pairs whose t
# differs widely) and SciPy's studentized_range returns 0. For
# Coached.Session3 minus SelfTaught.Session3, Quorum gives
# 6.358136239725809e-12 (from the listener program in the lesson), SciPy
# 6.3427e-12 and R 1.3731e-11. Above .01, R and SciPy agree to about 1e-9;
# near 1e-4, to about 6e-8.
# See also ../CompareRelatedMeansAcrossFactors.

frame <- read.csv("PracticeByGroup.csv", stringsAsFactors = TRUE)
sessions <- levels(frame$session); groups <- levels(frame$group)
wide <- reshape(frame[, c("person", "group", "session", "score")], idvar = "person", timevar = "session", v.names = "score", direction = "wide")
y <- as.matrix(wide[, paste0("score.", sessions)])
g <- wide$group
n <- nrow(y); k <- ncol(y); a <- length(groups)
full <- function(x) sprintf("%.17g", x)
apa_p <- function(p) if (p < 0.001) "p < .001" else sprintf("p = %.3f", p)

cat("Data: N =", n, "subjects\n")
for (h in groups) for (j in 1:k)
    cat(sprintf("  %s, %s: M = %.2f, SD = %.2f, n = %d\n", h, sessions[j], mean(y[g == h, j]), sd(y[g == h, j]), sum(g == h)))

cat("\nMauchly's test of sphericity for session (pooled within groups)\n")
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
contrasts <- qr.Q(qr(cbind(1, contr.poly(k))))[, -1]
z <- y %*% contrasts
centered <- z - apply(z, 2, function(column) ave(column, g))
s <- crossprod(centered) / (n - a)
m <- mauchly(s, n - a)
epsilon <- sum(diag(s))^2 / ((k - 1) * sum(diag(s %*% s)))
r_check <- mauchly.test(lm(y ~ g), X = ~1)
cat(sprintf("  W = %.2f, p = %.3f, Greenhouse-Geisser epsilon = %.2f (not significant: no correction)\n", m[1], m[2], epsilon))
cat("  W =", full(m[1]), " p =", full(m[2]), " epsilon =", full(epsilon), "\n")
cat("  (base R's mauchly.test: W =", full(r_check$statistic), ", p =", full(r_check$p.value), ")\n")

cat("\nMixed-design ANOVA\n")
grand <- mean(y)
size <- table(g)[groups]
group_means <- sapply(groups, function(h) mean(y[g == h, ]))
cell <- t(sapply(groups, function(h) colMeans(y[g == h, , drop = FALSE])))
ss_group <- k * sum(size * (group_means - grand)^2)
ss_between_error <- k * sum((rowMeans(y) - group_means[as.character(g)])^2)
ss_session <- n * sum((colMeans(y) - grand)^2)
ss_cells <- sum(size * rowSums((cell - grand)^2))
ss_interaction <- ss_cells - ss_group - ss_session
ss_within_error <- sum((y - grand)^2) - ss_cells - ss_between_error
df_between <- n - a; df_within <- (n - a) * (k - 1)
mse_between <- ss_between_error / df_between
mse_within <- ss_within_error / df_within
effects <- list(session = c(ss_session, k - 1, mse_within, df_within),
                group = c(ss_group, a - 1, mse_between, df_between),
                `group x session` = c(ss_interaction, (a - 1) * (k - 1), mse_within, df_within))
for (name in names(effects)) {
    e <- effects[[name]]
    f <- (e[1] / e[2]) / e[3]
    p <- pf(f, e[2], e[4], lower.tail = FALSE)
    generalized <- e[1] / (e[1] + ss_between_error + ss_within_error)
    cat(sprintf("  %s: F(%d, %d) = %.2f, MSE = %.2f, %s, generalized eta squared = %.2f\n", name, e[2], e[4], f, e[3], apa_p(p), generalized))
    cat("    F =", full(f), " MSE =", full(e[3]), " p =", full(p), " generalized eta squared =", full(generalized), "\n")
    if (name != "group") cat("    Greenhouse-Geisser p (not used) =", full(pf(f, e[2] * epsilon, e[4] * epsilon, lower.tail = FALSE)), "\n")
}
check <- summary(aov(score ~ group * session + Error(person / session), frame))
cat("  (base R's aov with Error: F =", paste(full(c(check[[1]][[1]]$`F value`[1], check[[2]][[1]]$`F value`[1:2])), collapse = ", "), ")\n")

cat("\nTukey's HSD (first minus second)\n")
tukey <- function(means, order, size, mse, df) {
    k <- length(order)
    for (i in 1:(k - 1)) for (j in (i + 1):k) {
        difference <- means[[order[i]]] - means[[order[j]]]
        t <- difference / sqrt(2 * mse / size)
        p <- ptukey(sqrt(2) * abs(t), k, df, lower.tail = FALSE)
        cat(sprintf("  %s and %s: difference = %.2f, t(%d) = %.2f, %s   (difference = %s, t = %s, p = %s)\n",
                    order[i], order[j], difference, df, t, apa_p(p), full(difference), full(t), full(p)))
    }
}
tukey(as.list(setNames(colMeans(y), sessions)), unique(as.character(frame$session)), n, mse_within, df_within)
tukey(as.list(group_means), unique(as.character(frame$group)), n / a * k, mse_between, df_between)
cells <- list(); for (h in groups) for (j in 1:k) cells[[paste0(h, ".", sessions[j])]] <- cell[h, j]
tukey(cells, unique(paste0(frame$group, ".", frame$session)), n / a, mse_within, df_within)
