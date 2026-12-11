# Comparing Two Related Means: the Paired t-test

## Overview

A **paired t-test** asks whether the same people's two measurements differ on average by more than chance would explain. Quorum runs it when a design names each person with `SetSubjectIdentifier` and has one repeated input with exactly two levels, such as before and after.

### Goals

- Name the test both ways: comparing two related means, and the paired t-test.
- Explain why the test works on each person's difference rather than on the two groups.
- Run the test on a repeated input, and read its formal summary.
- Design a before-and-after study whose result can be trusted.

## Warm up

Thirty people rate their stress before a workshop and again after it. The average drops by about 2.5 points. Some people were very stressed and some barely at all. Why might comparing each person with themselves give a clearer answer than comparing two separate groups of people?

### Vocabulary

```csv
Term,Definition
Repeated measure,"A measurement taken more than once on the same person, such as before and after."
Subject identifier,"A column that names each person, so the system knows which measurements belong together."
Difference score,"One person's second measurement minus their first."
Paired t statistic,"The mean of the difference scores divided by its standard error."
Effect size,"How large a difference is, in units that don't depend on the sample size, such as Cohen's d."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
SetSubjectIdentifier,"design:SetSubjectIdentifier(""person"")","Names the column that says which person each row belongs to."
AddRepeatedInput,"design:AddRepeatedInput(""time"")","Names the column whose levels are measured on every person."
AddNumericalOutput,"design:AddNumericalOutput(""stress"")","Names the column being measured."
GetFormalSummary,output result:GetFormalSummary(),"Gives the result as a write-up in the style of the American Psychological Association (APA)."
```

## Explore

### What the Test Is

The test compares two related means. Its technical name is the **paired t-test**, also called the dependent-samples or paired-samples t-test. It is a one-sample t-test on each person's difference, compared with 0. William Sealy Gosset, publishing as "Student", worked through paired data in his 1908 paper: the extra sleep the same patients got from two different drugs [1]. Because each person serves as their own comparison, the effect size is usually reported on the differences; Daniël Lakens explains why this d differs from the d for two independent groups, and when each should be reported [2].

### The Equations

For the mean of the differences d̄, their standard deviation s_d, and the number of people n:

<math display="block">
  <mi>t</mi><mo>=</mo>
  <mfrac>
    <mover><mi>d</mi><mo>¯</mo></mover>
    <mrow><msub><mi>s</mi><mi>d</mi></msub><mo>/</mo><msqrt><mi>n</mi></msqrt></mrow>
  </mfrac>
  <mo>,</mo><mspace width="1em"/>
  <mi>df</mi><mo>=</mo><mi>n</mi><mo>−</mo><mn>1</mn>
</math>

The spread between people drops out: only how much each person changed matters.

### Running It

The data set PrePostStress is imaginary: 30 people, each with a `stress` score `Before` and `After` a workshop, in the column `time`. The column `person` ties each pair of rows together.

<details>
<summary>The data: PrePostStress.csv, 60 rows, columns person, time and stress</summary>
<div role="region" aria-label="PrePostStress data table" tabindex="0" style="max-height: 20em; overflow: auto;">
<table>
<caption>PrePostStress.csv (imaginary): 60 rows</caption>
<thead><tr><th scope="col">person</th><th scope="col">time</th><th scope="col">stress</th></tr></thead>
<tbody>
<tr><td>P01</td><td>Before</td><td>19.5</td></tr>
<tr><td>P01</td><td>After</td><td>12.7</td></tr>
<tr><td>P02</td><td>Before</td><td>22.8</td></tr>
<tr><td>P02</td><td>After</td><td>23.3</td></tr>
<tr><td>P03</td><td>Before</td><td>24.7</td></tr>
<tr><td>P03</td><td>After</td><td>19.3</td></tr>
<tr><td>P04</td><td>Before</td><td>28.7</td></tr>
<tr><td>P04</td><td>After</td><td>24.4</td></tr>
<tr><td>P05</td><td>Before</td><td>29.5</td></tr>
<tr><td>P05</td><td>After</td><td>25.4</td></tr>
<tr><td>P06</td><td>Before</td><td>32.5</td></tr>
<tr><td>P06</td><td>After</td><td>42.5</td></tr>
<tr><td>P07</td><td>Before</td><td>35.7</td></tr>
<tr><td>P07</td><td>After</td><td>37.2</td></tr>
<tr><td>P08</td><td>Before</td><td>24.4</td></tr>
<tr><td>P08</td><td>After</td><td>28</td></tr>
<tr><td>P09</td><td>Before</td><td>23.8</td></tr>
<tr><td>P09</td><td>After</td><td>21.1</td></tr>
<tr><td>P10</td><td>Before</td><td>18.3</td></tr>
<tr><td>P10</td><td>After</td><td>13.7</td></tr>
<tr><td>P11</td><td>Before</td><td>17.2</td></tr>
<tr><td>P11</td><td>After</td><td>16.5</td></tr>
<tr><td>P12</td><td>Before</td><td>23.8</td></tr>
<tr><td>P12</td><td>After</td><td>20.1</td></tr>
<tr><td>P13</td><td>Before</td><td>28.4</td></tr>
<tr><td>P13</td><td>After</td><td>23.5</td></tr>
<tr><td>P14</td><td>Before</td><td>32.9</td></tr>
<tr><td>P14</td><td>After</td><td>32</td></tr>
<tr><td>P15</td><td>Before</td><td>34.4</td></tr>
<tr><td>P15</td><td>After</td><td>32.2</td></tr>
<tr><td>P16</td><td>Before</td><td>28.7</td></tr>
<tr><td>P16</td><td>After</td><td>27.5</td></tr>
<tr><td>P17</td><td>Before</td><td>27</td></tr>
<tr><td>P17</td><td>After</td><td>25.7</td></tr>
<tr><td>P18</td><td>Before</td><td>21.4</td></tr>
<tr><td>P18</td><td>After</td><td>22.3</td></tr>
<tr><td>P19</td><td>Before</td><td>19</td></tr>
<tr><td>P19</td><td>After</td><td>12.2</td></tr>
<tr><td>P20</td><td>Before</td><td>16.2</td></tr>
<tr><td>P20</td><td>After</td><td>12.1</td></tr>
<tr><td>P21</td><td>Before</td><td>23.7</td></tr>
<tr><td>P21</td><td>After</td><td>19.4</td></tr>
<tr><td>P22</td><td>Before</td><td>23</td></tr>
<tr><td>P22</td><td>After</td><td>19</td></tr>
<tr><td>P23</td><td>Before</td><td>26</td></tr>
<tr><td>P23</td><td>After</td><td>18.7</td></tr>
<tr><td>P24</td><td>Before</td><td>22.6</td></tr>
<tr><td>P24</td><td>After</td><td>11.9</td></tr>
<tr><td>P25</td><td>Before</td><td>17.2</td></tr>
<tr><td>P25</td><td>After</td><td>10</td></tr>
<tr><td>P26</td><td>Before</td><td>29.7</td></tr>
<tr><td>P26</td><td>After</td><td>26.4</td></tr>
<tr><td>P27</td><td>Before</td><td>22.6</td></tr>
<tr><td>P27</td><td>After</td><td>28.2</td></tr>
<tr><td>P28</td><td>Before</td><td>17.4</td></tr>
<tr><td>P28</td><td>After</td><td>13.1</td></tr>
<tr><td>P29</td><td>Before</td><td>32.6</td></tr>
<tr><td>P29</td><td>After</td><td>32.4</td></tr>
<tr><td>P30</td><td>Before</td><td>28.7</td></tr>
<tr><td>P30</td><td>After</td><td>24.7</td></tr>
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
frame:Load("PrePostStress.csv")
ModelDesign design
design:SetSubjectIdentifier("person")
design:AddRepeatedInput("time")
design:AddNumericalOutput("stress")
TestResult result = design:Run(frame)
output result:GetFormalSummary()
```

Its output reports:

> The mean of stress was significantly higher for Before (M = 25.08) than for After (M = 22.52), t(29) = 3.38, p = .002, mean difference = 2.56, 95% CI [1.01, 4.11], d = 0.62, 95% CI [0.22, 1.00].

Here M is a mean, CI is a confidence interval, and d is Cohen's d of the differences. By hand: the differences have a standard deviation of 4.15, so the standard error is 4.15 / √30 ≈ 0.757, and t ≈ 2.56 / 0.757 ≈ 3.38.

One thing to notice: before the test, Quorum checks whether the scores are roughly normal at each time, Before and After. The paired t-test's assumption is about the differences, which Quorum doesn't check yet. For these data, a check of the differences in R gives W = .93, p = .060, close to the conventional .05 cut-off.

## Engage

The goal of this activity is to design a before-and-after study whose answer can be trusted. Work in pairs, on paper or with index cards.

The workshop study found that stress dropped. Plan a better version of it:

1. Stress might drop by the next week even without the workshop, for example after exams end. What could you add to the study to rule that out? Write down who would be in each group and how they would be chosen.
2. People who sign up for a stress workshop may be the most stressed. Why might their scores drop on a second measurement even if the workshop did nothing?
3. Suppose instead you compare two relaxation exercises, and everyone tries both. What could go wrong if everyone tries exercise A first? How would you fix it?
4. The two time points had standard deviations of 8.02 and 5.53, but the differences had a standard deviation of only 4.15. If you had measured 30 different people after the workshop instead of the same 30, would you expect a larger or smaller t? Why?

Then discuss:
- Which of your changes make the paired t-test the wrong test? For item 1, a later page on mixed designs covers a group measured before and after alongside a comparison group: [Comparing Mixed Means](../Means/CompareMixedMeans.md).
- The p-value says the drop is unlikely to be chance. What can it not say about why stress dropped?

## Wrap up

A paired t-test compares two measurements of the same people by testing their differences against 0. It removes differences between people, but it can't tell you what caused a change. What would a study need before you'd credit the workshop?

Next: [Comparing Several Means: One-Way Analysis of Variance](../Means/CompareSeveralMeans.md).

## References

1. Student [W. S. Gosset]. (1908). [The probable error of a mean](https://doi.org/10.2307/2331554). *Biometrika, 6*(1), 1–25.
2. Lakens, D. (2013). [Calculating and reporting effect sizes to facilitate cumulative science: A practical primer for t-tests and ANOVAs](https://doi.org/10.3389/fpsyg.2013.00863). *Frontiers in Psychology, 4*, Article 863.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Means/CompareTwoRelatedMeansExample.quorum`, data `StudentChoices/Data/PrePostStress.csv`. The page's code is its `Run` action without its class, as a top-level program.
- **Output:** the quoted sentence is copied from the StudentChoices log ([6/79]). It matches R's reference (`References/Means/CompareTwoRelatedMeansExample.txt`: t = −3.384 for After minus Before, df = 29, p = 0.00207, mean difference −2.563, d of the differences −0.618); Quorum reports Before minus After, so the signs flip. Hand calculation from the CSV: SD of the differences 4.149, standard error 0.7575, t = 3.384.
- **Known library limit, on the page:** the normality check tests each time point (Log [6/79]: After W = .96, p = .392; Before W = .96, p = .329), not the differences. R's check of the differences (in the reference file): W = 0.933, p = 0.0605.
- **Library check:**
  - `ModelDesign:SetSubjectIdentifier` at `Statistics/Decisions/ModelDesign.quorum:1169`, `AddRepeatedInput` at `:541`, `AddNumericalOutput` at `:238`, `Run(DataFrame)` at `:1741`.
  - `TestResult:GetFormalSummary` at `Results/TestResult.quorum:336`.
  - The result class is `CompareTwoRelatedMeansResult` (`Results/Means/CompareTwoRelatedMeansResult.quorum:47`).
  - The sequence: `TestRunner.quorum:835–837` adds the normality check, and no variance check when there is a repeated input.
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): both DOIs resolve, and authors, year, title, journal and volume match. [1]'s last page (25) is from memory. [2] has no issue or pages in Crossref; "Article 863" is from the DOI's suffix and memory.
- **To verify (from memory):** that Gosset's 1908 paper used the Cushny and Peebles sleep data (two drugs on the same patients) as a worked example; that [2] discusses d for the differences (d_z) versus d for independent groups.
- **Engage answers:**
  1. A comparison group measured at the same two times (a waitlist), with people randomly assigned to the workshop or the waitlist. That makes it a mixed design.
  2. Regression to the mean: people chosen when their scores are extreme tend to score closer to average next time.
  3. Order effects (practice, fatigue, carryover). Counterbalance: half try A first, half B first, assigned at random.
  4. Smaller: the independent standard error would be about √(8.02²/30 + 5.53²/30) ≈ 1.78 rather than 0.757, so t ≈ 1.44 rather than 3.38. Pairing removes the differences between people.
  - Discussion: items 1 and 3 change the design (mixed ANOVA; a counterbalanced paired test, with order as a factor if analyzed). The p-value can't separate the workshop from time, expectation, or regression to the mean.
- **Second pass (2026-12-01):** updated stale line numbers.
- **Data table (2026-12-01):** the page now shows PrePostStress.csv (60 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
