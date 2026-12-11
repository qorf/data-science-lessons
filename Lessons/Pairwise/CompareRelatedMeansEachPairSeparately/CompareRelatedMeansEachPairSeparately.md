# Comparing Each Pair of Related Means Separately: Pairwise Paired t-tests

## Overview

When the same people are measured several times, pairwise comparisons ask which times differ. Each pair of times can be tested with a **paired t-test**, which works on each person's change. Quorum runs a paired t-test for every pair of times, then applies **Bonferroni's correction** for making many comparisons at once, when it is told to test each pair separately on a design with a repeated input.

### Goals

- Name the test both ways: comparing each pair of related means separately, and pairwise paired t-tests with Bonferroni's correction.
- Explain why a paired test works on each person's differences.
- Run the test on a repeated design, and read its formal summary.
- Argue for this test or for Tukey's honestly significant difference (HSD) test after a repeated measures analysis of variance (ANOVA).

## Warm up

Twenty-five people try to recall a list once a week for four weeks. Some forget slowly and some quickly. If you compare Week1 with Week2, why might it help to examine each person's own change, rather than the two weeks' averages alone?

### Vocabulary

```csv
Term,Definition
Repeated measures,"Measuring the same people more than once."
Paired t-test,"A t-test on each person's difference between two measurements."
Subject identifier,"The column that says which rows belong to the same person."
Sphericity,"The assumption that the differences between every pair of times are equally spread out."
Bonferroni's correction,"Multiplying each p-value by the number of comparisons, stopping at 1."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
SetSubjectIdentifier,"design:SetSubjectIdentifier(""person"")","Names the column that says which rows are the same person."
AddRepeatedInput,"design:AddRepeatedInput(""week"")","Names the column for the times each person was measured."
TestEachPairSeparately,test:TestEachPairSeparately(true),"Tests each pair of times with its own paired t-test, with Bonferroni's correction."
```

## Explore

### What the Test Is

The test compares pairs of related means. Its technical name is **pairwise paired t-tests with Bonferroni's correction**. The method has no single inventor. Each test is Student's t-test applied to differences; Student's 1908 paper already analysed the same patients measured under two drugs this way [1]. The correction is Bonferroni's, which Olive Jean Dunn showed how to use for comparing means in 1961 [2]: multiply each p-value by the number of comparisons. Scott Maxwell compared ways of testing pairs in repeated measures designs in 1980 [3]. He found that when sphericity fails, methods that pool one error term across all the times can give too many false alarms, and he recommended separate paired tests with Bonferroni's correction [3].

### The Equations

For two times, take each person's difference. With d̄ the mean of the n differences and s_d their standard deviation:

<math display="block">
  <mi>t</mi><mo>=</mo>
  <mfrac>
    <mover><mi>d</mi><mo>¯</mo></mover>
    <mrow>
      <msub><mi>s</mi><mi>d</mi></msub>
      <mo>/</mo>
      <msqrt><mi>n</mi></msqrt>
    </mrow>
  </mfrac>
</math>

The degrees of freedom are n − 1. With m comparisons, each p-value becomes min(1, m × p).

### Running It

The data set RecallOverWeeks is imaginary: 25 people, each tested at four weeks, with a `recall` score each time. People forget at very different rates.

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
PreparedTest test = design:GetPairwiseTest(frame)
test:TestEachPairSeparately(true)
TestResult result = test:Run()
output result:GetFormalSummary()
```

Its output reports each of the six pairs in turn:

> Pairwise comparisons with paired t-tests with a Bonferroni correction showed that Week1 and Week2 differed significantly (difference = 0.88, t(24) = 3.73, p = .006); Week1 and Week3 differed significantly (difference = 3.35, t(24) = 5.43, p < .001); Week1 and Week4 differed significantly (difference = 7.42, t(24) = 5.37, p < .001); Week2 and Week3 differed significantly (difference = 2.47, t(24) = 4.70, p < .001); Week2 and Week4 differed significantly (difference = 6.54, t(24) = 4.98, p < .001); and Week3 and Week4 differed significantly (difference = 4.07, t(24) = 4.62, p < .001).

The 24 is n − 1 for 25 people, and each p is multiplied by 6. Each difference is the first week's mean minus the second's: the means are Week1 30.78, Week2 29.90, Week3 27.43 and Week4 23.36, so every difference and every t is positive because recall falls every week. By hand for Week1 and Week2: the differences have mean 0.884 and standard deviation 1.18, so t ≈ 0.884 / (1.18 / √25) ≈ 3.73.

## Engage

The goal of this activity is to choose between two ways of comparing the weeks. Work in pairs, on paper or with index cards. When Quorum runs a repeated measures ANOVA on the same data, it follows the ANOVA with Tukey's HSD, which uses one error term from the whole analysis. Its output was:

> Pairwise comparisons with Tukey's HSD showed that Week1 and Week2 did not differ significantly (difference = 0.88, t(26.97) = 0.96, p = .775); Week1 and Week3 differed significantly (difference = 3.35, t(26.97) = 3.63, p = .006); Week1 and Week4 differed significantly (difference = 7.42, t(26.97) = 8.03, p < .001); Week2 and Week3 did not differ significantly (difference = 2.47, t(26.97) = 2.67, p = .058); Week2 and Week4 differed significantly (difference = 6.54, t(26.97) = 7.08, p < .001); and Week3 and Week4 differed significantly (difference = 4.07, t(26.97) = 4.40, p < .001).

1. Make a card for each of the six pairs with both answers. Which pairs disagree?
2. For Week1 and Week2, the difference is 0.88 in both. Paired, t is 3.73; with Tukey's HSD, it is 0.96. In the paired test, almost everyone lost a little recall from Week1 to Week2. What does the single error term from the whole analysis include that the Week1–Week2 differences don't?
3. The same ANOVA found that sphericity failed for these data. Using Maxwell's finding, which method would you trust here, and why?
4. Now argue the other side: what do the paired t-tests give up by testing each pair with only 24 degrees of freedom and a correction for six tests?

Then discuss: a reader is told only "recall dropped between Week1 and Week2". Which analysis supports that sentence, and what would you add so the reader can judge how large the drop is?

## Wrap up

Pairwise paired t-tests compare every pair of times using each person's own changes, with Bonferroni's correction for the number of pairs. They don't depend on sphericity, which is why they suit data where people change at different rates. When might Tukey's HSD after the ANOVA be the better choice?

Next: [Comparing Ranked Means Pairwise: Nemenyi's Test](../Pairwise/CompareRankedMeansPairwise.md).

## References

1. Student [W. S. Gosset]. (1908). [The probable error of a mean](https://doi.org/10.2307/2331554). *Biometrika, 6*(1), 1–25.
2. Dunn, O. J. (1961). [Multiple comparisons among means](https://doi.org/10.1080/01621459.1961.10482090). *Journal of the American Statistical Association, 56*(293), 52–64.
3. Maxwell, S. E. (1980). [Pairwise multiple comparisons in repeated measures designs](https://doi.org/10.3102/10769986005003269). *Journal of Educational Statistics, 5*(3), 269–287.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Pairwise/CompareRelatedMeansEachPairSeparatelyExample.quorum`, data `StudentChoices/Data/RecallOverWeeks.csv` (Data README row: 100 rows, 25 people at four weeks; boundary: sphericity fails, Mauchly p < .001). The page's code is that example's `Run` action without its class, with `return test:Run()` split into two lines.
- **Output:** the Running It sentence (all six pairs) is copied from the StudentChoices log ([56/79]), re-checked against the log regenerated 2026-11-30 20:39: each pair now has its difference and every t is positive (both fixed 2026-11-30); the page's text no longer tells students to distrust the sign. The quote used to stop after three pairs with "…"; it is now whole. Its t (now with R's signs) and adjusted p values match R's reference (`References/Pairwise/CompareRelatedMeansEachPairSeparatelyExample.txt`, pairwise paired t-tests): |t| = 3.735, 5.431, 5.371, 4.697, 4.979, 4.622; Bonferroni p = .0062, .00008, .0001, .0005, .0003, .0007.
- **Sign of t and missing differences:** fixed 2026-11-30. Every t is now positive, as in R, and the differences (0.88, 3.35, 7.42, 2.47, 6.54, 4.07) match the CSV means (Week1 30.784, Week2 29.900, Week3 27.432, Week4 23.364).
- **Hand calculation** from the CSV: Week1 − Week2 differences, mean 0.884, SD 1.1835, t = 3.7348 (matches R).
- **The Engage output** (Tukey's HSD) is copied from the StudentChoices log [11/79] (`CompareSeveralRelatedMeansExample`), where it follows the repeated measures ANOVA; the same block reports Mauchly W = .02, p < .001 and Greenhouse-Geisser ε = .37. There is no R reference for that Tukey step in my examples; checking it is the `CompareSeveralRelatedMeans` page's job. Worth a look: Tukey with the ANOVA's pooled error and Greenhouse-Geisser df is the kind of procedure Maxwell (1980) warns about under non-sphericity.
- **Known library limit:** the paired t-test's normality check tests each time point, not the differences. This run reports no checks at all ([56/79] is the pairwise sentence only), so a student won't trip over it here; it is not mentioned on the page.
- **Library check:**
  - `ModelDesign:SetSubjectIdentifier` `Statistics/Decisions/ModelDesign.quorum:1169`, `AddRepeatedInput` `:541`, `AddNumericalOutput` `:238`, `GetPairwiseTest` `:1645`.
  - `PreparedTest:TestEachPairSeparately` `Statistics/Decisions/PreparedTest.quorum:209`, `Run` `:441`.
  - `TestResult:GetFormalSummary` `Results/TestResult.quorum:336`.
  - Result class `Results/Pairwise/CompareRelatedMeansEachPairSeparatelyResult.quorum`: report name "paired t-tests" (`:59`); its comment says a repeated input with `SetSubjectIdentifier` and `TestEachPairSeparately(true)` leads here.
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): all three DOIs resolve, and the authors, year, title, journal, volume and issue match. Crossref gives only the first page for [1]; its last page (25) is from memory.
- **To verify (written from memory):** that Student's 1908 paper analysed paired sleep data (the Cushny and Peebles data) by differences; my summary of Maxwell (1980)'s findings and recommendation.
- **Engage answers:**
  1. Week1–Week2 (paired differed, Tukey .775) and Week2–Week3 (paired p < .001, Tukey .058) disagree; the other four agree.
  2. The single error term includes how differently people change across all four weeks (the person-by-week variation, large because Week4 is very spread out, SD 8.41). The Week1–Week2 differences are small and consistent (SD 1.18), so their own standard error is much smaller.
  3. The paired tests with Bonferroni's correction: sphericity failed (ε = .37), and Maxwell found pooled-error methods unreliable in that case.
  4. Fewer degrees of freedom and a strict correction, so less power when sphericity holds; Tukey's HSD would then be fine and more powerful.
  - Discussion: the paired analysis; add the mean drop (0.88 points) and a confidence interval or effect size for it.
- **Second pass (2026-12-01):** removed the goal's "a sign that needs care", left over from before the sign fix (all t values are positive in [56/79]). Updated stale line numbers.
- **Data table (2026-12-01):** the page now shows RecallOverWeeks.csv (100 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
- **Options renamed (2026-12-01):** `UseStrictUnfittedApproach` became `TestEachPairSeparately`; the overview, code and code table follow, and Engage steps 3 and 4 say "method" or "paired t-tests" rather than "approach".
