# Comparing Several Related Means: Repeated Measures Analysis of Variance

## Overview

A **repeated measures analysis of variance (ANOVA)** asks whether three or more measurements of the same people differ on average. Quorum runs it when a design names each person with `SetSubjectIdentifier` and has one repeated input with three or more levels. It checks an assumption called sphericity with **Mauchly's test**, corrects the degrees of freedom when that check fails, and then compares each pair of measurements.

### Goals

- Name the test both ways: comparing several related means, and the one-way repeated measures ANOVA.
- Explain sphericity, and what the Greenhouse-Geisser correction does when it fails.
- Run the test, and use a listener to report the sphericity check and the corrected p-value.
- Argue for this test or its rank-based neighbor for a described study.

## Warm up

Twenty-five people learn a word list and are tested once a week for four weeks. Some people barely forget; others forget quickly. Why might that make the change from week 3 to week 4 much more variable than the change from week 1 to week 2? Would that matter for a test that treats all the weeks alike?

### Vocabulary

```csv
Term,Definition
Within-subjects,"Compared within the same people: each person is measured at every level."
Sphericity,"The assumption that the differences between every pair of levels are equally spread out."
Mauchly's test,"A check of whether sphericity holds; a small p-value says it doesn't."
Greenhouse-Geisser correction,"Shrinks the degrees of freedom by a factor epsilon (ε) when sphericity fails, making the test more cautious."
Listener,"A class that receives each step of a test's sequence, so a program can pick out the numbers it needs."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
AddRepeatedInput,"design:AddRepeatedInput(""week"")","Names the column whose levels are measured on every person."
GetRow,"EffectTest row = result:GetRow(""week"")","Gets one effect's row from an ANOVA table, with its F, p-values and sphericity check."
GetGreenhouseGeisserProbability,row:GetGreenhouseGeisserProbability(),"Gives the p-value after the Greenhouse-Geisser correction."
VisitSequence,result:VisitSequence(report),"Sends every step of the sequence, in the order it ran, to the listener."
```

## Explore

### What the Test Is

The test compares several related means. Its technical name is the **one-way repeated measures analysis of variance**, also called the within-subjects ANOVA. It has no single inventor: it applies Fisher's analysis of variance with each person treated as a block. The references here are the standard ones for its assumption. George Box showed in 1954 that the F test becomes too liberal when the differences between levels aren't equally spread, and proposed a correction factor, epsilon [1]. John Mauchly's 1940 test of sphericity is the usual check [2]. Samuel Greenhouse and Seymour Geisser showed how to estimate epsilon from the data [3], and Huynh Huynh and Leonard Feldt proposed a less cautious estimate [4].

### The Equations

The effect is tested against its interaction with the subjects: how inconsistently people change from level to level. For k levels and n people:

<math display="block">
  <mi>F</mi><mo>=</mo>
  <mfrac>
    <msub><mi>MS</mi><mtext>levels</mtext></msub>
    <msub><mi>MS</mi><mrow><mtext>levels</mtext><mo>×</mo><mtext>subjects</mtext></mrow></msub>
  </mfrac>
  <mo>,</mo><mspace width="1em"/>
  <mi>df</mi><mo>=</mo><mi>k</mi><mo>−</mo><mn>1</mn><mo>,</mo><mspace width="0.5em"/><mo>(</mo><mi>k</mi><mo>−</mo><mn>1</mn><mo>)</mo><mo>(</mo><mi>n</mi><mo>−</mo><mn>1</mn><mo>)</mo>
</math>

Here MS is a mean square, a sum of squares divided by its degrees of freedom: MS<sub>levels</sub> measures the differences between the levels, and MS<sub>levels×subjects</sub> measures how inconsistently people change from level to level.

When sphericity fails, both degrees of freedom are multiplied by the Greenhouse-Geisser epsilon, which is between 1/(k − 1) and 1:

<math display="block">
  <msub><mi>df</mi><mtext>corrected</mtext></msub><mo>=</mo>
  <mi>ε</mi><mo>(</mo><mi>k</mi><mo>−</mo><mn>1</mn><mo>)</mo><mo>,</mo><mspace width="0.5em"/>
  <mi>ε</mi><mo>(</mo><mi>k</mi><mo>−</mo><mn>1</mn><mo>)</mo><mo>(</mo><mi>n</mi><mo>−</mo><mn>1</mn><mo>)</mo>
</math>

F stays the same; the smaller degrees of freedom give a larger p-value.

### Running It

The data set RecallOverWeeks is imaginary: 25 people, each with a `recall` score in `Week1` to `Week4`, in the column `week`. The column `person` ties each person's four rows together.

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
use Libraries.Compute.Statistics.Decisions.Results.TestResult

DataFrame frame
frame:Load("RecallOverWeeks.csv")
ModelDesign design
design:SetSubjectIdentifier("person")
design:AddRepeatedInput("week")
design:AddNumericalOutput("recall")
TestResult result = design:Run(frame)
output result:GetFormalSummary()
```

Its output reports the sphericity check and the test together:

> Mauchly's test indicated that sphericity was violated for week, W = .02, p < .001, so its degrees of freedom were corrected with the Greenhouse-Geisser estimate (ε = .37). The effect of week on recall was significant, F(1.12, 26.97) = 25.87, MSE = 10.67, p < .001, ηG² = .20.

Here W is Mauchly's statistic (1 when sphericity holds perfectly), ε is epsilon, MSE is the mean square error, and ηG² is generalized eta squared, the share of all the variation in recall, including the differences between people, that goes with the week. By hand: without the correction the degrees of freedom would be 3 and 72 (3 × 24); with it, 0.3746 × 3 ≈ 1.12 and 0.3746 × 72 ≈ 26.97 (the output rounds ε to .37).

**The listener.** This listener reports the sphericity check from the ANOVA's row, both p-values, and each pair's adjusted p-value from the comparisons after it. A listener is a class, so the program puts its steps in a `Main` class and the listener in a second file:

A Quorum file holds one class, so this program has two files: `Main.quorum` and `SphericityReport.quorum`.

> **Block editor:** starting program, `Main.quorum`:

```quorum
use Libraries.Compute.Statistics.DataFrame
use Libraries.Compute.Statistics.Decisions.ModelDesign
use Libraries.Compute.Statistics.Decisions.Results.TestResult

class Main
    action Main
        DataFrame frame
        frame:Load("RecallOverWeeks.csv")
        ModelDesign design
        design:SetSubjectIdentifier("person")
        design:AddRepeatedInput("week")
        design:AddNumericalOutput("recall")
        TestResult result = design:Run(frame)
        SphericityReport report
        result:VisitSequence(report)
    end
end
```

> **Block editor:** a second file in the same program, `SphericityReport.quorum`:

```quorum
use Libraries.Compute.Statistics.Decisions.TestResultListener
use Libraries.Compute.Statistics.Decisions.Results.Means.CompareSeveralRelatedMeansResult
use Libraries.Compute.Statistics.Decisions.Results.Pairwise.CompareMeansPairwiseResult
use Libraries.Compute.Statistics.Decisions.Results.Parts.EffectTest
use Libraries.Compute.Statistics.Decisions.Results.Parts.PairwiseComparison
use Libraries.Containers.Array

class SphericityReport is TestResultListener
    action VisitCompareSeveralRelatedMeans(CompareSeveralRelatedMeansResult result)
        EffectTest row = result:GetRow("week")
        output "Mauchly's W = " + row:GetMauchlyW() + ", p = " + row:GetSphericityProbability()
        output "Greenhouse-Geisser epsilon = " + row:GetGreenhouseGeisser()
        output "p uncorrected = " + row:GetProbability() + ", corrected = " + row:GetGreenhouseGeisserProbability()
    end

    action VisitCompareMeansPairwise(CompareMeansPairwiseResult result)
        Array<PairwiseComparison> pairs = result:GetPairs()
        integer i = 0
        repeat while i < pairs:GetSize()
            PairwiseComparison pair = pairs:Get(i)
            output pair:GetFirst() + " and " + pair:GetSecond() + ": adjusted p = " + pair:GetAdjustedProbability()
            i = i + 1
        end
    end
end
```

The sequence is the normality check, the ANOVA, then Tukey's comparisons of each pair of weeks. Mauchly's test isn't a separate step here: its numbers are part of the ANOVA's row.

## Engage

The goal of this activity is to choose between this test and its rank-based neighbor, Friedman's test, which compares the ranks of each person's measurements and has its own page. Work in pairs, on paper or with index cards. For each imaginary study, argue for the repeated measures ANOVA (with the Greenhouse-Geisser correction) or Friedman's test, and give one reason:

1. This page's study: recall scores that are roughly normal each week, where sphericity fails badly.
2. Twenty people rate the comfort of three chairs from 1 (awful) to 5 (great).
3. Thirty people's reaction times in three conditions, where a few trials took ten times longer than the rest.
4. Fifteen runners' times over the same course in March, May and July.

Then discuss:
- The Greenhouse-Geisser correction fixes the sphericity problem. Does it fix a normality problem too? Which test would you use if both failed?
- The corrected and uncorrected p-values are both far below .05 here. The cut-off is a convention, but when could the correction change what you'd conclude?

## Wrap up

A repeated measures ANOVA compares several measurements of the same people. When the differences between levels aren't equally spread, the Greenhouse-Geisser correction makes the test more cautious. Which numbers would you report so a reader could tell whether the correction mattered?

Next: [Comparing Related Means Across Factors: Factorial Repeated Measures Analysis of Variance](../Means/CompareRelatedMeansAcrossFactors.md).

## References

1. Box, G. E. P. (1954). [Some theorems on quadratic forms applied in the study of analysis of variance problems, II. Effects of inequality of variance and of correlation between errors in the two-way classification](https://doi.org/10.1214/aoms/1177728717). *The Annals of Mathematical Statistics, 25*(3), 484–498.
2. Mauchly, J. W. (1940). [Significance test for sphericity of a normal n-variate distribution](https://doi.org/10.1214/aoms/1177731915). *The Annals of Mathematical Statistics, 11*(2), 204–209.
3. Greenhouse, S. W., & Geisser, S. (1959). [On methods in the analysis of profile data](https://doi.org/10.1007/BF02289823). *Psychometrika, 24*(2), 95–112.
4. Huynh, H., & Feldt, L. S. (1976). [Estimation of the Box correction for degrees of freedom from sample data in randomized block and split-plot designs](https://doi.org/10.3102/10769986001001069). *Journal of Educational Statistics, 1*(1), 69–82.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Means/CompareSeveralRelatedMeansExample.quorum`, data `StudentChoices/Data/RecallOverWeeks.csv`. The starting program is its `Run` action without its class; the listener is new for this page.
- **Output:** the quoted sentences are copied from the StudentChoices log ([11/79]). They match R (`References/Means/CompareSeveralRelatedMeansExample.txt`, afex: F = 25.868, df 3 and 72; Mauchly W = 0.0174, p = 3.0e-18; Greenhouse-Geisser ε = 0.3746, corrected p = 1.35e-05). The log's Tukey comparisons match R's "since 2026-11-30" numbers (the library's error mean square was fixed that day). R's reference gives partial η² = 0.519, not ηG²; the log's ηG² = .20 (0.2030) isn't in R's reference; checked from the CSV on 2026-12-01 (0.2030, MSE 10.67, F 25.87). Hand calculation: ε = 0.3746 × 3 = 1.124, × 72 = 26.97 (the page uses 0.3746, not the rounded .375). No listener output is shown (none is in the log). Expected from the log and R: W ≈ 0.0174, p ≈ 3e-18; ε ≈ 0.375; p uncorrected 1.84e-11, corrected 1.35e-05; adjusted p for the six pairs .775, .006, 7.3e-08, .058, 7.7e-07, .00082.
- **Library check (listener):**
  - `TestResultListener:VisitCompareSeveralRelatedMeans` at `Statistics/Decisions/TestResultListener.quorum:121`, `VisitCompareMeansPairwise` at `:241`.
  - `CompareMeansTableResult:GetRow(text)` at `Results/Means/CompareMeansTableResult.quorum:49` (row names are the variable names, so `"week"`; the log's key numbers show `row week`).
  - `EffectTest:GetMauchlyW` `Results/Parts/EffectTest.quorum:276`, `GetSphericityProbability` `:281`, `GetGreenhouseGeisser` `:286`, `GetProbability` `:207`, `GetGreenhouseGeisserProbability` `:291`. The row's sphericity is set at `TestRunner.quorum:2110`.
  - The repeated measures Tukey result is `CompareMeansPairwiseResult` (`TestRunner.quorum:2602`: names starting "Tukey").
  - `ComparePairwiseResult:GetPairs` `Results/Pairwise/ComparePairwiseResult.quorum:27`; `PairwiseComparison:GetFirst` `PairwiseComparison.quorum:93`, `GetSecond` `:98`, `GetAdjustedProbability` `:128`.
  - `TestResult:VisitSequence` `Results/TestResult.quorum:124`, `GetFormalSummary` `:336`. `ModelDesign:SetSubjectIdentifier` `ModelDesign.quorum:1169`, `AddRepeatedInput` `:541`, `AddNumericalOutput` `:238`, `Run` `:1741`.
  - The sequence: `TestRunner.quorum:826–867`; no variance step for a repeated input, so Mauchly lives in the row. The result class is `CompareSeveralRelatedMeansResult` (`Results/Means/CompareSeveralRelatedMeansResult.quorum:51`).
- **To verify (not run):** the listener code hasn't been compiled; how the block editor takes a second file.
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): all four DOIs resolve, and authors, year, title, journal, volume, issue and pages match.
- **To verify (from memory):** that [1] proposed the epsilon correction and showed the F test is too liberal without it; that Huynh-Feldt's estimate is less conservative than Greenhouse-Geisser's.
- **Engage answers:**
  1. The repeated measures ANOVA with the correction: the data are roughly normal (all weeks p > .05), and the correction handles sphericity.
  2. Friedman's: a 1–5 rating is ranked, not a measurement with equal steps.
  3. Friedman's (or transform the times): extreme values distort means.
  4. Either; times are numerical. Repeated measures ANOVA if roughly normal; the corrected version if sphericity fails.
  - Discussion: no, the correction is only for sphericity; with both failing, Friedman's. The correction changes conclusions when the uncorrected p is near the cut-off and ε is small.
- **Second pass (2026-12-01):** the hand calculation used ε = 0.375, which gives 27.0, not 26.97; it now uses 0.3746. Defined MS after the equation. Updated stale line numbers.
- **Data table (2026-12-01):** the page now shows RecallOverWeeks.csv (100 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
