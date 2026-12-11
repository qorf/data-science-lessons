# Comparing Several Related Ranked Means: the Friedman Test

## Overview

A **Friedman test** asks whether the same people tend to rank their three or more measurements differently. It ranks each person's own measurements, from lowest to highest, and then checks whether some measurements tend to get the high ranks. Quorum runs it when each person is measured three or more times on a ranked output, or on a numerical output when the test is set to compare ranks. It is the rank version of the one-way repeated measures analysis of variance (ANOVA).

### Goals

- Name the test both ways: comparing several related ranked means, and the Friedman test.
- Read the Friedman chi-squared as how far the measurements' rank totals spread apart, and Kendall's W as its effect size.
- Run the test on repeated measurements of the same people, and read its formal summary.
- Argue for the Friedman test or the repeated measures ANOVA for a described study.

## Warm up

Twenty-five people take a memory test at weeks 1, 2, 3 and 4. Some people forget quickly, others slowly. If you ranked each person's four scores from 1 (lowest) to 4 (highest), what pattern of ranks would you expect if memory fades over time? What would you expect if it doesn't?

### Vocabulary

```csv
Term,Definition
Ranking within a person,"Putting one person's own measurements in order, so each person's ranks run from 1 to the number of measurements."
Rank total,"The sum of the ranks one measurement gets across all the people."
Friedman chi-squared,"A measure of how far the measurements' rank totals are from equal, compared with chance."
Kendall's W,"An effect size from 0 to 1: how much the people agree in how they rank the measurements."
Sphericity,"The assumption of a repeated measures ANOVA that the differences between each pair of measurements are equally spread."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
SetSubjectIdentifier,"design:SetSubjectIdentifier(""person"")","Names the column that says which person each row belongs to."
AddRepeatedInput,"design:AddRepeatedInput(""week"")","Names the column that says which measurement each row is."
Nonparametric,test:Nonparametric(true),"Ranks a numerical output and compares the ranks instead of the means."
```

## Explore

### What the Test Is

The test compares several related measurements by ranks. Its technical name is the **Friedman test**, or Friedman's two-way analysis of variance by ranks. Milton Friedman, the economist, published it in 1937, as a way to avoid the normality assumption of the analysis of variance [1]. In 1939, Maurice Kendall and Bernard Babington Smith described the coefficient of concordance, W, which measures how much several rankers agree and is closely tied to Friedman's statistic [2]. Because each person is ranked only against themselves, the test doesn't need sphericity. Simulation studies have compared its power with other approaches, such as an ANOVA on ranks [3]. After the test, Quorum compares each pair of measurements with Nemenyi's test for related samples [4].

### The Equations

For n people each measured at k times, rank each person's k values from 1 to k, and let Rⱼ be the total of the ranks at measurement j:

<math display="block">
  <msubsup><mi>χ</mi><mi>F</mi><mn>2</mn></msubsup><mo>=</mo>
  <mfrac><mn>12</mn><mrow><mi>n</mi><mi>k</mi><mo>(</mo><mi>k</mi><mo>+</mo><mn>1</mn><mo>)</mo></mrow></mfrac>
  <munder><mo>∑</mo><mi>j</mi></munder><msubsup><mi>R</mi><mi>j</mi><mn>2</mn></msubsup>
  <mo>−</mo><mn>3</mn><mi>n</mi><mo>(</mo><mi>k</mi><mo>+</mo><mn>1</mn><mo>)</mo>
</math>

If no measurement tended to rank higher, every Rⱼ would be near n(k + 1)/2 and the statistic near 0. It is compared with a chi-squared distribution with k − 1 degrees of freedom; Quorum also corrects it for ties. Kendall's W rescales it to run from 0 to 1:

<math display="block">
  <mi>W</mi><mo>=</mo><mfrac><msubsup><mi>χ</mi><mi>F</mi><mn>2</mn></msubsup><mrow><mi>n</mi><mo>(</mo><mi>k</mi><mo>−</mo><mn>1</mn><mo>)</mo></mrow></mfrac>
</math>

### Running It

The data set RecallOverWeeks is imaginary: 25 people take a recall test at four weekly sessions. Each person has four rows, one for each `week`.

<details>
<summary>The data: RecallOverWeeks.csv, 100 rows, columns person, week and recall</summary>
<div role="region" aria-label="RecallOverWeeks data table" tabindex="0" style="max-height: 20em; overflow: auto;">
<table>
<caption>RecallOverWeeks.csv (imaginary): 100 rows</caption>
<thead><tr><th scope="col">person</th><th scope="col">week</th><th scope="col">recall</th></tr></thead>
<tbody>
<tr><td>P01</td><td>Week1</td><td>31.5</td></tr>
<tr><td>P01</td><td>Week2</td><td>31.8</td></tr>
<tr><td>P01</td><td>Week3</td><td>34.2</td></tr>
<tr><td>P01</td><td>Week4</td><td>32.6</td></tr>
<tr><td>P02</td><td>Week1</td><td>33.1</td></tr>
<tr><td>P02</td><td>Week2</td><td>31.6</td></tr>
<tr><td>P02</td><td>Week3</td><td>29</td></tr>
<tr><td>P02</td><td>Week4</td><td>27.4</td></tr>
<tr><td>P03</td><td>Week1</td><td>33</td></tr>
<tr><td>P03</td><td>Week2</td><td>29.5</td></tr>
<tr><td>P03</td><td>Week3</td><td>21.8</td></tr>
<tr><td>P03</td><td>Week4</td><td>4.3</td></tr>
<tr><td>P04</td><td>Week1</td><td>29.1</td></tr>
<tr><td>P04</td><td>Week2</td><td>27.7</td></tr>
<tr><td>P04</td><td>Week3</td><td>25.3</td></tr>
<tr><td>P04</td><td>Week4</td><td>22.5</td></tr>
<tr><td>P05</td><td>Week1</td><td>24</td></tr>
<tr><td>P05</td><td>Week2</td><td>23.1</td></tr>
<tr><td>P05</td><td>Week3</td><td>20.2</td></tr>
<tr><td>P05</td><td>Week4</td><td>18.2</td></tr>
<tr><td>P06</td><td>Week1</td><td>35.3</td></tr>
<tr><td>P06</td><td>Week2</td><td>33.6</td></tr>
<tr><td>P06</td><td>Week3</td><td>32.3</td></tr>
<tr><td>P06</td><td>Week4</td><td>28.4</td></tr>
<tr><td>P07</td><td>Week1</td><td>23.5</td></tr>
<tr><td>P07</td><td>Week2</td><td>22.1</td></tr>
<tr><td>P07</td><td>Week3</td><td>17.2</td></tr>
<tr><td>P07</td><td>Week4</td><td>6.4</td></tr>
<tr><td>P08</td><td>Week1</td><td>34.5</td></tr>
<tr><td>P08</td><td>Week2</td><td>32.9</td></tr>
<tr><td>P08</td><td>Week3</td><td>30.5</td></tr>
<tr><td>P08</td><td>Week4</td><td>30.6</td></tr>
<tr><td>P09</td><td>Week1</td><td>32.5</td></tr>
<tr><td>P09</td><td>Week2</td><td>34.1</td></tr>
<tr><td>P09</td><td>Week3</td><td>28.4</td></tr>
<tr><td>P09</td><td>Week4</td><td>20.1</td></tr>
<tr><td>P10</td><td>Week1</td><td>29.6</td></tr>
<tr><td>P10</td><td>Week2</td><td>29.6</td></tr>
<tr><td>P10</td><td>Week3</td><td>26.9</td></tr>
<tr><td>P10</td><td>Week4</td><td>22.8</td></tr>
<tr><td>P11</td><td>Week1</td><td>35.6</td></tr>
<tr><td>P11</td><td>Week2</td><td>34.6</td></tr>
<tr><td>P11</td><td>Week3</td><td>32.8</td></tr>
<tr><td>P11</td><td>Week4</td><td>27.5</td></tr>
<tr><td>P12</td><td>Week1</td><td>43</td></tr>
<tr><td>P12</td><td>Week2</td><td>40.8</td></tr>
<tr><td>P12</td><td>Week3</td><td>38.9</td></tr>
<tr><td>P12</td><td>Week4</td><td>36.3</td></tr>
<tr><td>P13</td><td>Week1</td><td>27.3</td></tr>
<tr><td>P13</td><td>Week2</td><td>26.7</td></tr>
<tr><td>P13</td><td>Week3</td><td>28.8</td></tr>
<tr><td>P13</td><td>Week4</td><td>27.8</td></tr>
<tr><td>P14</td><td>Week1</td><td>26.4</td></tr>
<tr><td>P14</td><td>Week2</td><td>25.4</td></tr>
<tr><td>P14</td><td>Week3</td><td>23</td></tr>
<tr><td>P14</td><td>Week4</td><td>17.4</td></tr>
<tr><td>P15</td><td>Week1</td><td>27.3</td></tr>
<tr><td>P15</td><td>Week2</td><td>26.9</td></tr>
<tr><td>P15</td><td>Week3</td><td>27.6</td></tr>
<tr><td>P15</td><td>Week4</td><td>24.4</td></tr>
<tr><td>P16</td><td>Week1</td><td>27.3</td></tr>
<tr><td>P16</td><td>Week2</td><td>28.4</td></tr>
<tr><td>P16</td><td>Week3</td><td>27</td></tr>
<tr><td>P16</td><td>Week4</td><td>22.5</td></tr>
<tr><td>P17</td><td>Week1</td><td>28.1</td></tr>
<tr><td>P17</td><td>Week2</td><td>26.8</td></tr>
<tr><td>P17</td><td>Week3</td><td>19.2</td></tr>
<tr><td>P17</td><td>Week4</td><td>6.2</td></tr>
<tr><td>P18</td><td>Week1</td><td>28</td></tr>
<tr><td>P18</td><td>Week2</td><td>28.2</td></tr>
<tr><td>P18</td><td>Week3</td><td>27.5</td></tr>
<tr><td>P18</td><td>Week4</td><td>24.6</td></tr>
<tr><td>P19</td><td>Week1</td><td>34.7</td></tr>
<tr><td>P19</td><td>Week2</td><td>35.3</td></tr>
<tr><td>P19</td><td>Week3</td><td>35.1</td></tr>
<tr><td>P19</td><td>Week4</td><td>35.6</td></tr>
<tr><td>P20</td><td>Week1</td><td>34.7</td></tr>
<tr><td>P20</td><td>Week2</td><td>35</td></tr>
<tr><td>P20</td><td>Week3</td><td>30.2</td></tr>
<tr><td>P20</td><td>Week4</td><td>27</td></tr>
<tr><td>P21</td><td>Week1</td><td>25.1</td></tr>
<tr><td>P21</td><td>Week2</td><td>23.7</td></tr>
<tr><td>P21</td><td>Week3</td><td>22.6</td></tr>
<tr><td>P21</td><td>Week4</td><td>19.4</td></tr>
<tr><td>P22</td><td>Week1</td><td>32.2</td></tr>
<tr><td>P22</td><td>Week2</td><td>30.9</td></tr>
<tr><td>P22</td><td>Week3</td><td>28.3</td></tr>
<tr><td>P22</td><td>Week4</td><td>28.6</td></tr>
<tr><td>P23</td><td>Week1</td><td>31.6</td></tr>
<tr><td>P23</td><td>Week2</td><td>30.6</td></tr>
<tr><td>P23</td><td>Week3</td><td>24.3</td></tr>
<tr><td>P23</td><td>Week4</td><td>17.9</td></tr>
<tr><td>P24</td><td>Week1</td><td>32.7</td></tr>
<tr><td>P24</td><td>Week2</td><td>29.6</td></tr>
<tr><td>P24</td><td>Week3</td><td>29.6</td></tr>
<tr><td>P24</td><td>Week4</td><td>30.5</td></tr>
<tr><td>P25</td><td>Week1</td><td>29.5</td></tr>
<tr><td>P25</td><td>Week2</td><td>28.6</td></tr>
<tr><td>P25</td><td>Week3</td><td>25.1</td></tr>
<tr><td>P25</td><td>Week4</td><td>25.1</td></tr>
</tbody>
</table>
</div>
</details>

> **Block editor:** starting program:

```quorum
use Libraries.Compute.Statistics.DataFrame
use Libraries.Compute.Statistics.Decisions.ModelDesign
use Libraries.Compute.Statistics.Decisions.PreparedTest
use Libraries.Compute.Statistics.Decisions.Results.TestResult

DataFrame frame
frame:Load("RecallOverWeeks.csv")
ModelDesign design
design:SetSubjectIdentifier("person")
design:AddRepeatedInput("week")
design:AddNumericalOutput("recall")
PreparedTest test = design:GetPreparedTest(frame)
test:Nonparametric(true)
TestResult result = test:Run()
output result:GetFormalSummary()
```

Its output reports each week's median and interquartile range, then the test, then Nemenyi's pairs:

> The ranks of recall differed significantly across the measurements, χ²(3) = 35.82, p < .001, W = .48.

Here χ² is the Friedman chi-squared, 3 is its degrees of freedom, and W is Kendall's W. This W is not the W of the Shapiro-Wilk normality check. By hand: W = 35.82 / (25 × 3) ≈ .48.

## Engage

The goal of this activity is to choose between the Friedman test and its neighbor, the one-way repeated measures ANOVA, which compares means. Work in pairs, on paper or with index cards.

Quorum's repeated measures ANOVA on the same imaginary data reported:

> Mauchly's test indicated that sphericity was violated for week, W = .02, p < .001, so its degrees of freedom were corrected with the Greenhouse-Geisser estimate (ε = .37). The effect of week on recall was significant, F(1.12, 26.97) = 25.87, MSE = 10.67, p < .001, ηG² = .20.

Here ε is the Greenhouse-Geisser correction, F is the ANOVA's statistic, MSE is its mean squared error, and ηG² is generalized eta squared, an effect size.

1. Both tests find that recall changes over the weeks. For Week3 against Week4, the ANOVA's pairwise comparison (Tukey's honestly significant difference) gives p < .001, but Nemenyi's test after the Friedman test gives p = .270. What does each test compare, and why might they disagree?
2. Sphericity failed here: people forgot at very different rates. Does that make the ANOVA wrong, or did its correction handle it? What does the Friedman test give up by using only each person's order?
3. For each study below, argue for one test and say what would make you change your mind:
   - Ten judges each put the same four essays in order from best to worst.
   - Forty people's reaction times are measured under three lighting conditions, in a random order; the times are close to normal and sphericity holds.
   - Eight people rate three snacks from 1 to 7.
   - Thirty students' quiz scores at three points in a term, where two students scored zero once because they were absent.

## Wrap up

The Friedman test compares three or more measurements of the same people by ranking each person's measurements against each other. It doesn't need sphericity, but it uses only each person's order. When is that trade worth making?

Next: [Correlation: Pearson's r](../Correlation/Correlate.md).

## References

1. Friedman, M. (1937). [The use of ranks to avoid the assumption of normality implicit in the analysis of variance](https://doi.org/10.1080/01621459.1937.10503522). *Journal of the American Statistical Association, 32*(200), 675–701.
2. Kendall, M. G., & Babington Smith, B. (1939). [The problem of m rankings](https://doi.org/10.1214/aoms/1177732186). *The Annals of Mathematical Statistics, 10*(3), 275–287.
3. Zimmerman, D. W., & Zumbo, B. D. (1993). [Relative power of the Wilcoxon test, the Friedman test, and repeated-measures ANOVA on ranks](https://doi.org/10.1080/00220973.1993.9943832). *The Journal of Experimental Education, 62*(1), 75–86.
4. Nemenyi, P. B. (1963). *Distribution-free multiple comparisons* [Doctoral dissertation, Princeton University].

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Ranks/CompareSeveralRelatedRankedMeansExample.quorum`, data `StudentChoices/Data/RecallOverWeeks.csv` (long form: `person, week, recall`, four rows per person). The page's code is that example's `Run` action without its class, with `return test:Run()` written as `TestResult result = test:Run()` and the output line.
- **Output:**
  - The quoted Friedman sentence is copied from the StudentChoices log [25/79]. It matches R (`References/Ranks/CompareSeveralRelatedRankedMeansExample.txt`: chi-squared = 35.8178, df = 3, p = 8.18e-08, Kendall's W = 0.47757). Hand calculation: 35.8178 / 75 = 0.47757.
  - Engage's ANOVA paragraph is copied from [11/79]. Its Tukey p for Week3–Week4 (p < .001) is from [11/79]; the Nemenyi p (.270) is from [25/79]'s formal summary and [61/79].
  - The data README says sphericity fails on this data set (Mauchly p < 0.001), matching [11/79].
- **Checked, not a problem:** [25/79]'s key numbers match its formal summary and [61/79]. Numbers once noted here (Week2–Week4: statistic 4.979, adjusted p 2.63e-4) are from the StudentChoices log line 1010, which is [56/79], the pairwise paired t-tests (checked 2026-11-30).
- **Library check:**
  - `ModelDesign:SetSubjectIdentifier` at `Statistics/Decisions/ModelDesign.quorum:1169`, `AddRepeatedInput` at `:541`, `AddNumericalOutput` at `:238`, `GetPreparedTest(DataFrame)` at `:1540`.
  - `PreparedTest:Nonparametric` at `Statistics/Decisions/PreparedTest.quorum:415`, `Run` at `:441`.
  - `TestResult:GetFormalSummary` at `Results/TestResult.quorum:336`.
  - The result class is `CompareSeveralRelatedRankedMeansResult` (`Results/Ranks/CompareSeveralRelatedRankedMeansResult.quorum:49`); `GetKendallsW` at `:66`. The pairs follow it (`TestRunner.quorum:848–851`) as `CompareRelatedRankedMeansPairwiseResult`.
- **Pairs always run:** `PreparedTest.quorum:86` says the pairwise comparisons run whether or not the comparison is significant, so the page says "After the test".
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): [1]–[3] resolve and the authors, year, title, journal, volume, issue and pages match. [4] is a dissertation with no DOI or stable link; Princeton is from memory.
- **To verify (from memory):** Milton Friedman being the economist (he is, as far as I know); Kendall's and Babington Smith's first names (Maurice, Bernard); W being "closely tied" to Friedman's statistic (W = χ²/(n(k − 1)), as the log's numbers confirm). Zimmerman and Zumbo are cited only for what their title says, with no claim about their findings.
- **Engage kind:** choose between two tests. **Answers:**
  1. Tukey compares mean differences in recall points (4.07 points, with a standard error from the whole model); Nemenyi compares mean ranks within people, so a Week3–Week4 drop that is large in points for a few fast forgetters but not consistent in order across people counts for less.
  2. The Greenhouse-Geisser correction handles it for the overall test (the F stays significant); the pairwise tests rest on the same model. The Friedman test gives up the size of each change.
  3. Essays: Friedman (the data are already orders). Reaction times: the ANOVA, with more power when its assumptions hold. Snacks: Friedman, since 1–7 ratings are ranked with many ties, though either is often used. Quiz scores with zeros for absences: neither as-is; the zeros are missing data, not scores, so the design needs a decision about them first.
- **Second pass (2026-12-01):** updated the stale `path:line` citations in the review notes (ModelDesign, PreparedTest, TestChooser's sequence); the page text is unchanged.
- **Data table (2026-12-01):** the page now shows RecallOverWeeks.csv (100 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
