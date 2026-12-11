# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Base R only (no packages). Run from this folder:
#     Rscript CompareSeveralRelatedCategories.R
#
# Quorum's sequence for this design: each person measured three times
# (checkpoint: First, Second, Third) on an output with two categories
# (result: Fail, Pass), so Cochran's Q test, Q = (k - 1) (k sum(C_j^2) - N^2)
# / (k N - sum(R_i^2)) with k - 1 degrees of freedom, where C_j are the
# checkpoints' pass counts, R_i the people's pass counts and N all passes
# (base R has no Cochran's Q function, so it is computed from this formula).
# After it, McNemar's test for each pair of checkpoints, without a continuity
# correction (Quorum's McNemar has none; R's mcnemar.test applies one by
# default, so correct = FALSE is set), with a Bonferroni correction (p times
# the 3 pairs, at most 1).
# Each number is printed rounded, as in Quorum's summary, and in full.

frame <- read.csv("PassFailCheckpoints.csv", stringsAsFactors = TRUE)
full <- function(x) sprintf("%.17g", x)
apa_p <- function(p) if (p < 0.001) "< 0.001" else sprintf("= %.3f", p)

cat("Data: N =", length(unique(frame$person)), "subjects\n")
counts <- table(frame$checkpoint, frame$result)
for (t in rownames(counts)) for (r in colnames(counts))
    cat(sprintf("  %s, %s: n = %d (%.1f%%)\n", t, r, counts[t, r], 100 * counts[t, r] / sum(counts[t, ])))

# One row per person, one 0/1 column (1 = Pass) per checkpoint.
passes <- unclass(table(frame$person, frame$checkpoint, frame$result)[, , "Pass"])
stopifnot(all(table(frame$person, frame$checkpoint) == 1))

cat("\nCochran's Q test\n")
k <- ncol(passes)
cols <- colSums(passes)
people <- rowSums(passes)
total <- sum(passes)
q <- (k - 1) * (k * sum(cols^2) - total^2) / (k * total - sum(people^2))
p <- pchisq(q, k - 1, lower.tail = FALSE)
cat(sprintf("  Q(%d) = %.2f, p %s   (Q = %s, p = %s)\n", k - 1, q, apa_p(p), full(q), full(p)))

cat("\nPairwise McNemar's tests, no continuity correction, Bonferroni correction\n")
pairs <- combn(colnames(passes), 2)
for (j in seq_len(ncol(pairs))) {
    a <- factor(passes[, pairs[1, j]], 0:1)
    b <- factor(passes[, pairs[2, j]], 0:1)
    m <- mcnemar.test(table(a, b), correct = FALSE)
    adjusted <- min(1, m$p.value * ncol(pairs))
    cat(sprintf("  %s and %s: chi-squared(%d) = %.2f, adjusted p = %.3f   (chi-squared = %s, p = %s, adjusted p = %s)\n",
                pairs[1, j], pairs[2, j], m$parameter, m$statistic, adjusted,
                full(m$statistic), full(m$p.value), full(adjusted)))
}
