# The same analysis as SourceCode/Main.quorum, in R, for checking by hand.
# Uses the car package (install.packages("car")) for the Type II repeated
# measures tests. Run from this folder:
#     Rscript CompareSeveralRelatedMeansWithControl.R
#
# Quorum's sequence for this design: one step, a repeated measures ANCOVA of
# score with group between subjects, session within subjects and experience
# (measured once per person) as a control variable, with Type II sums of
# squares, each effect's MSE and generalized eta squared (Olejnik and Algina,
# 2003, every factor treated as manipulated: an effect's SS over itself plus
# both strata's error SS). No check is reported before it: Quorum computes
# Mauchly's test (W = 0.908, p = .284 here) but its summary mentions
# sphericity only when the test rejects. car's Type II test of session (its
# intercept row's within-subjects test) uses an empty base model, as Quorum's
# does. The rows are printed in Quorum's order.
# Each number is printed rounded, as in Quorum's summary, and in full.

suppressMessages(library(car))
frame <- read.csv("PracticeByGroup.csv", stringsAsFactors = TRUE)
full <- function(x) sprintf("%.17g", x)
apa_p <- function(p) if (p < 0.001) "< .001" else sprintf("= %.3f", p)

cat("Data: N =", nlevels(frame$person), "subjects\n")
for (g in levels(frame$group)) for (s in levels(frame$session)) {
    x <- frame$score[frame$group == g & frame$session == s]
    cat(sprintf("  score (%s, %s): M = %.2f, SD = %.2f, n = %d\n", g, s, mean(x), sd(x), length(x)))
}

# one row per person, a column per session
wide <- reshape(frame, idvar = c("person", "group", "experience"), timevar = "session", direction = "wide")
wide <- wide[order(wide$person), ]
Y <- as.matrix(wide[, paste0("score.", levels(frame$session))])
model <- lm(Y ~ group + experience, wide)
idata <- data.frame(session = factor(levels(frame$session)))
tests <- summary(Anova(model, idata = idata, idesign = ~ session, type = 2), multivariate = FALSE)$univariate.tests

cat("\nRepeated measures ANCOVA, Type II\n")
errors <- unique(tests[-1, "Error SS"])        # the between-subjects and within-subjects error SS
for (row in c("experience", "group", "session", "experience:session", "group:session")) {
    ss <- tests[row, "Sum Sq"]; df1 <- tests[row, "num Df"]; df2 <- tests[row, "den Df"]
    f <- tests[row, "F value"]; p <- tests[row, "Pr(>F)"]; mse <- tests[row, "Error SS"] / df2
    ges <- ss / (ss + sum(errors))
    cat(sprintf("  %s: F(%d, %d) = %.2f, MSE = %.2f, p %s, generalized eta squared = %.2f\n", row, df1, df2, f, mse, apa_p(p), ges))
    cat("    F =", full(f), "\n    MSE =", full(mse), "\n    p =", full(p), "\n    generalized eta squared =", full(ges), "\n")
}
