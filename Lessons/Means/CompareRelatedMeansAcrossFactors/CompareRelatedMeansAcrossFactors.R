# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CompareRelatedMeansAcrossFactors.R
#
# Quorum's sequence for this design: the two-way repeated measures ANOVA,
# each effect (task, lighting, task x lighting) tested against its own error
# term (the effect x person interaction), with MSE = that error's SS / df and
# generalized eta squared (Olejnik and Algina, 2003): SS(effect) /
# (SS(effect) + SS(people) + the three error SS). Both factors have two
# levels, so there is no sphericity test or correction. Then Tukey's HSD
# within each family: task's levels and lighting's levels (each with its own
# effect's MSE and error df, n = people x the other factor's levels), and the
# four cells (with the interaction's MSE and error df, n = people). Quorum
# lists levels in the order they first appear in the data (Reading, Typing;
# Dim, Bright), each pair as the first minus the second. It runs no
# normality check for this design.
# Each number is printed rounded, as in Quorum's summary, and in full.
# The F tests are checked against base R's aov with an Error term.
#
# Known differences:
# - Three numbers are exactly halfway at two decimals (one-decimal scores,
#   n = 20): the Typing, Bright mean 12.145 and the cell differences 1.365 and
#   0.095. Which way they round depends on the last bit of floating-point
#   summation: Quorum prints 12.15, 1.37 and 0.10; R 12.14, 1.37 and 0.10;
#   Python 12.15, 1.36 and 0.09.
# - Tukey p-values at very small p: R's ptukey and SciPy's studentized_range
#   differ by about 6e-7 relative at p = 1.9e-07 and by 1.5% at p = 6.5e-11.
#   With two levels Tukey's p must equal the F test's p: SciPy matches it to
#   about 5e-9, R's ptukey to about 6e-7, so SciPy is the more accurate here.
#   Quorum prints all of these as p < .001. See also ../CompareSeveralMeans.

frame <- read.csv("TaskAndLighting.csv", stringsAsFactors = TRUE)
tasks <- levels(frame$task); lights <- levels(frame$lighting)
people <- unique(as.character(frame$person))
n <- length(people)
y <- array(NA, c(n, 2, 2), dimnames = list(people, tasks, lights))
for (r in seq_len(nrow(frame))) y[as.character(frame$person[r]), as.character(frame$task[r]), as.character(frame$lighting[r])] <- frame$errors[r]
full <- function(x) sprintf("%.17g", x)
apa_p <- function(p) if (p < 0.001) "p < .001" else sprintf("p = %.3f", p)

cat("Data: N =", n, "subjects\n")
for (a in tasks) for (b in lights)
    cat(sprintf("  %s, %s: M = %.2f, SD = %.2f, n = %d\n", a, b, mean(y[, a, b]), sd(y[, a, b]), n))

cat("\nTwo-way repeated measures ANOVA\n")
grand <- mean(y)
person <- apply(y, 1, mean); task <- apply(y, 2, mean); light <- apply(y, 3, mean)
cell <- apply(y, c(2, 3), mean)
person_task <- apply(y, c(1, 2), mean); person_light <- apply(y, c(1, 3), mean)
ss_people <- 4 * sum((person - grand)^2)
ss_task <- n * 2 * sum((task - grand)^2)
ss_light <- n * 2 * sum((light - grand)^2)
ss_cell <- n * sum((cell - grand)^2) - ss_task - ss_light
# The effect x person sums of squares, written as residuals of each two-way table.
residual2 <- function(m) sum((m - outer(rowMeans(m), rep(1, ncol(m))) - outer(rep(1, nrow(m)), colMeans(m)) + mean(m))^2)
ss_task_error <- 2 * residual2(person_task)
ss_light_error <- 2 * residual2(person_light)
ss_total <- sum((y - grand)^2)
ss_cell_error <- ss_total - ss_people - ss_task - ss_light - ss_cell - ss_task_error - ss_light_error
error_df <- n - 1
all_error <- ss_task_error + ss_light_error + ss_cell_error
effects <- list(task = c(ss_task, ss_task_error), lighting = c(ss_light, ss_light_error),
                `task x lighting` = c(ss_cell, ss_cell_error))
mse <- list()
for (name in names(effects)) {
    ss <- effects[[name]][1]; error <- effects[[name]][2]
    mse[[name]] <- error / error_df
    f <- ss / mse[[name]]
    p <- pf(f, 1, error_df, lower.tail = FALSE)
    generalized <- ss / (ss + ss_people + all_error)
    cat(sprintf("  %s: F(1, %d) = %.2f, MSE = %.2f, %s, generalized eta squared = %.2f\n", name, error_df, f, mse[[name]], apa_p(p), generalized))
    cat("    F =", full(f), " MSE =", full(mse[[name]]), " p =", full(p), " generalized eta squared =", full(generalized), "\n")
}
check <- summary(aov(errors ~ task * lighting + Error(person / (task * lighting)), frame))
cat("  (base R's aov with Error: F =", paste(sapply(check[-1], function(s) full(s[[1]]$`F value`[1])), collapse = ", "), ")\n")

cat("\nTukey's HSD (first minus second)\n")
tukey <- function(means, order, size, mse, k) {
    for (i in 1:(k - 1)) for (j in (i + 1):k) {
        difference <- means[[order[i]]] - means[[order[j]]]
        t <- difference / sqrt(2 * mse / size)
        p <- ptukey(sqrt(2) * abs(t), k, error_df, lower.tail = FALSE)
        cat(sprintf("  %s and %s: difference = %.2f, t(%d) = %.2f, %s   (difference = %s, t = %s, p = %s)\n",
                    order[i], order[j], difference, error_df, t, apa_p(p), full(difference), full(t), full(p)))
    }
}
tukey(as.list(task), unique(as.character(frame$task)), n * 2, mse$task, 2)
tukey(as.list(light), unique(as.character(frame$lighting)), n * 2, mse$lighting, 2)
cells <- list(); for (a in tasks) for (b in lights) cells[[paste0(a, ".", b)]] <- cell[a, b]
tukey(cells, unique(paste0(frame$task, ".", frame$lighting)), n, mse$`task x lighting`, 4)
