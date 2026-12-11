# Comparing Related Categories Pairwise: Pairwise McNemar Tests

## Overview

When the same people are classified several times, such as pass or fail at three checkpoints, Cochran's Q test can say that the pass rate changes, but not between which checkpoints. **Pairwise McNemar tests** answer that: they compare the checkpoints two at a time, using only the people whose result changed, and correct the p-values for the number of pairs. Quorum runs them when a design has a categorical output, a repeated input with three or more levels and a subject identifier, and the program asks for the pairwise test.

### Goals

- Name the test both ways: comparing related categories pairwise, and pairwise McNemar tests with a Bonferroni correction.
- Explain why McNemar's test uses only the people who changed.
- Run the test with a subject identifier and a repeated input, and read its formal summary.
- Design a study whose data fit this test.

## Warm up

Thirty people take a skills check three times. At the first check, 13 pass; at the third, 22 pass. Did 9 people improve? What else could have happened between the two checks?

### Vocabulary

```csv
Term,Definition
Repeated measures,"Measuring the same people more than once, so each person's results are linked."
Subject identifier,"The column that says which rows belong to the same person."
Discordant pair,"A person whose category changed between two measurements, such as from Fail to Pass."
McNemar's test,"A test of whether changes in one direction outnumber changes in the other."
Bonferroni correction,"Multiplying each p-value by the number of comparisons, up to 1."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
SetSubjectIdentifier,"design:SetSubjectIdentifier(""person"")","Names the column that links each person's rows together."
AddRepeatedInput,"design:AddRepeatedInput(""checkpoint"")","Names the column that says which measurement each row is."
AddCategoricalOutput,"design:AddCategoricalOutput(""result"")","Names the column whose categories are counted."
GetPairwiseTest,PreparedTest test = design:GetPairwiseTest(frame),"Asks for the test that compares each pair of measurements."
```

## Explore

### What the Test Is

The test compares related categories pairwise. Its technical name is **pairwise McNemar tests with a Bonferroni correction**. Quinn McNemar published his test for two related proportions in 1947 [1]; Allen Edwards proposed a continuity correction for it a year later [2]. William Cochran extended the comparison to three or more related measurements in 1950 with his Q test [3], which these pairwise tests usually follow. Quorum multiplies each p-value by the number of pairs, the correction Olive Jean Dunn described in 1961 [4].

### The Equations

For each pair of checkpoints, count the people whose result changed. Let b be the number who went from Fail to Pass, and c the number who went from Pass to Fail:

<math display="block">
  <msup><mi>χ</mi><mn>2</mn></msup><mo>=</mo>
  <mfrac>
    <msup><mrow><mo>(</mo><mi>b</mi><mo>−</mo><mi>c</mi><mo>)</mo></mrow><mn>2</mn></msup>
    <mrow><mi>b</mi><mo>+</mo><mi>c</mi></mrow>
  </mfrac>
</math>

People who passed both times, or failed both times, don't enter the equation. The statistic has 1 degree of freedom. Quorum uses this form, without Edwards's continuity correction.

### Running It

The data set PassFailCheckpoints is imaginary: 30 people, each with a Pass or Fail result at a First, Second and Third checkpoint, one row per person per checkpoint.

<details>
<summary>The data: PassFailCheckpoints.csv, 90 rows, columns person, checkpoint and result</summary>
<div role="region" aria-label="PassFailCheckpoints data table" tabindex="0" style="max-height: 20em; overflow: auto;">
<table>
<caption>PassFailCheckpoints.csv (imaginary): 90 rows</caption>
<thead><tr><th scope="col">person</th><th scope="col">checkpoint</th><th scope="col">result</th></tr></thead>
<tbody>
<tr><td>P01</td><td>First</td><td>Pass</td></tr>
<tr><td>P01</td><td>Second</td><td>Pass</td></tr>
<tr><td>P01</td><td>Third</td><td>Pass</td></tr>
<tr><td>P02</td><td>First</td><td>Fail</td></tr>
<tr><td>P02</td><td>Second</td><td>Pass</td></tr>
<tr><td>P02</td><td>Third</td><td>Pass</td></tr>
<tr><td>P03</td><td>First</td><td>Fail</td></tr>
<tr><td>P03</td><td>Second</td><td>Fail</td></tr>
<tr><td>P03</td><td>Third</td><td>Fail</td></tr>
<tr><td>P04</td><td>First</td><td>Pass</td></tr>
<tr><td>P04</td><td>Second</td><td>Pass</td></tr>
<tr><td>P04</td><td>Third</td><td>Pass</td></tr>
<tr><td>P05</td><td>First</td><td>Pass</td></tr>
<tr><td>P05</td><td>Second</td><td>Pass</td></tr>
<tr><td>P05</td><td>Third</td><td>Pass</td></tr>
<tr><td>P06</td><td>First</td><td>Fail</td></tr>
<tr><td>P06</td><td>Second</td><td>Fail</td></tr>
<tr><td>P06</td><td>Third</td><td>Pass</td></tr>
<tr><td>P07</td><td>First</td><td>Fail</td></tr>
<tr><td>P07</td><td>Second</td><td>Fail</td></tr>
<tr><td>P07</td><td>Third</td><td>Fail</td></tr>
<tr><td>P08</td><td>First</td><td>Fail</td></tr>
<tr><td>P08</td><td>Second</td><td>Fail</td></tr>
<tr><td>P08</td><td>Third</td><td>Fail</td></tr>
<tr><td>P09</td><td>First</td><td>Fail</td></tr>
<tr><td>P09</td><td>Second</td><td>Fail</td></tr>
<tr><td>P09</td><td>Third</td><td>Fail</td></tr>
<tr><td>P10</td><td>First</td><td>Fail</td></tr>
<tr><td>P10</td><td>Second</td><td>Pass</td></tr>
<tr><td>P10</td><td>Third</td><td>Pass</td></tr>
<tr><td>P11</td><td>First</td><td>Fail</td></tr>
<tr><td>P11</td><td>Second</td><td>Fail</td></tr>
<tr><td>P11</td><td>Third</td><td>Fail</td></tr>
<tr><td>P12</td><td>First</td><td>Pass</td></tr>
<tr><td>P12</td><td>Second</td><td>Pass</td></tr>
<tr><td>P12</td><td>Third</td><td>Pass</td></tr>
<tr><td>P13</td><td>First</td><td>Pass</td></tr>
<tr><td>P13</td><td>Second</td><td>Pass</td></tr>
<tr><td>P13</td><td>Third</td><td>Pass</td></tr>
<tr><td>P14</td><td>First</td><td>Fail</td></tr>
<tr><td>P14</td><td>Second</td><td>Pass</td></tr>
<tr><td>P14</td><td>Third</td><td>Pass</td></tr>
<tr><td>P15</td><td>First</td><td>Fail</td></tr>
<tr><td>P15</td><td>Second</td><td>Fail</td></tr>
<tr><td>P15</td><td>Third</td><td>Pass</td></tr>
<tr><td>P16</td><td>First</td><td>Fail</td></tr>
<tr><td>P16</td><td>Second</td><td>Fail</td></tr>
<tr><td>P16</td><td>Third</td><td>Fail</td></tr>
<tr><td>P17</td><td>First</td><td>Pass</td></tr>
<tr><td>P17</td><td>Second</td><td>Pass</td></tr>
<tr><td>P17</td><td>Third</td><td>Pass</td></tr>
<tr><td>P18</td><td>First</td><td>Pass</td></tr>
<tr><td>P18</td><td>Second</td><td>Pass</td></tr>
<tr><td>P18</td><td>Third</td><td>Pass</td></tr>
<tr><td>P19</td><td>First</td><td>Pass</td></tr>
<tr><td>P19</td><td>Second</td><td>Pass</td></tr>
<tr><td>P19</td><td>Third</td><td>Pass</td></tr>
<tr><td>P20</td><td>First</td><td>Fail</td></tr>
<tr><td>P20</td><td>Second</td><td>Fail</td></tr>
<tr><td>P20</td><td>Third</td><td>Pass</td></tr>
<tr><td>P21</td><td>First</td><td>Pass</td></tr>
<tr><td>P21</td><td>Second</td><td>Pass</td></tr>
<tr><td>P21</td><td>Third</td><td>Pass</td></tr>
<tr><td>P22</td><td>First</td><td>Pass</td></tr>
<tr><td>P22</td><td>Second</td><td>Pass</td></tr>
<tr><td>P22</td><td>Third</td><td>Pass</td></tr>
<tr><td>P23</td><td>First</td><td>Pass</td></tr>
<tr><td>P23</td><td>Second</td><td>Pass</td></tr>
<tr><td>P23</td><td>Third</td><td>Pass</td></tr>
<tr><td>P24</td><td>First</td><td>Fail</td></tr>
<tr><td>P24</td><td>Second</td><td>Fail</td></tr>
<tr><td>P24</td><td>Third</td><td>Fail</td></tr>
<tr><td>P25</td><td>First</td><td>Fail</td></tr>
<tr><td>P25</td><td>Second</td><td>Fail</td></tr>
<tr><td>P25</td><td>Third</td><td>Fail</td></tr>
<tr><td>P26</td><td>First</td><td>Fail</td></tr>
<tr><td>P26</td><td>Second</td><td>Fail</td></tr>
<tr><td>P26</td><td>Third</td><td>Pass</td></tr>
<tr><td>P27</td><td>First</td><td>Pass</td></tr>
<tr><td>P27</td><td>Second</td><td>Pass</td></tr>
<tr><td>P27</td><td>Third</td><td>Pass</td></tr>
<tr><td>P28</td><td>First</td><td>Fail</td></tr>
<tr><td>P28</td><td>Second</td><td>Fail</td></tr>
<tr><td>P28</td><td>Third</td><td>Pass</td></tr>
<tr><td>P29</td><td>First</td><td>Fail</td></tr>
<tr><td>P29</td><td>Second</td><td>Fail</td></tr>
<tr><td>P29</td><td>Third</td><td>Pass</td></tr>
<tr><td>P30</td><td>First</td><td>Pass</td></tr>
<tr><td>P30</td><td>Second</td><td>Pass</td></tr>
<tr><td>P30</td><td>Third</td><td>Pass</td></tr>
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
frame:Load("PassFailCheckpoints.csv")
ModelDesign design
design:SetSubjectIdentifier("person")
design:AddRepeatedInput("checkpoint")
design:AddCategoricalOutput("result")
PreparedTest test = design:GetPairwiseTest(frame)
TestResult result = test:Run()
output result:GetFormalSummary()
```

The output reports each pair:

> Pairwise comparisons with McNemar's tests with a Bonferroni correction showed that First and Second did not differ significantly (χ²(1) = 3.00, p = .250); First and Third differed significantly (χ²(1) = 9.00, p = .008); and Second and Third differed significantly (χ²(1) = 6.00, p = .043).

Here χ²(1) is McNemar's statistic with 1 degree of freedom, and each p-value has been multiplied by 3. By hand, for First and Third: 9 people went from Fail to Pass and none from Pass to Fail, so χ² = (9 − 0)² / (9 + 0) = 9.00.

## Engage

The goal of this activity is to design a study whose data fit this test. Work in pairs, on paper or with index cards. A school wants to know whether a new practice routine changes how many students pass a reading check, at the start, middle and end of a term.

1. Write down what you will record for each student, and how you will make sure each row can be linked to the right student. Which column becomes the subject identifier?
2. Some students will miss the middle check. What happens to a student with a missing checkpoint in a pairwise McNemar test? How could many missing results bias the answer?
3. The same reading check is given all three times. Could students pass more often at the end just from practicing that check? How would you change the design to tell practice with the check apart from the routine's effect?
4. Without a group that doesn't use the routine, can a change in pass rate show that the routine caused it? Sketch a design with such a group, and name the test it would need.
5. How many students would you want? Remember that only students whose result changes enter McNemar's test; if few change, the test has little to work with.

## Wrap up

Pairwise McNemar tests compare each pair of measurements on the same people, using only the people whose category changed, and correct for the number of pairs. What can a change in pass rate over time tell you, and what can it not tell you about why the change happened?

Next: [Comparing Means with a Control: Analysis of Covariance (ANCOVA)](../Models/CompareMeansWithControl.md).

## References

1. McNemar, Q. (1947). [Note on the sampling error of the difference between correlated proportions or percentages](https://doi.org/10.1007/BF02295996). *Psychometrika, 12*(2), 153–157.
2. Edwards, A. L. (1948). [Note on the "correction for continuity" in testing the significance of the difference between correlated proportions](https://doi.org/10.1007/BF02289261). *Psychometrika, 13*(3), 185–187.
3. Cochran, W. G. (1950). [The comparison of percentages in matched samples](https://doi.org/10.1093/biomet/37.3-4.256). *Biometrika, 37*(3–4), 256–266.
4. Dunn, O. J. (1961). [Multiple comparisons among means](https://doi.org/10.1080/01621459.1961.10482090). *Journal of the American Statistical Association, 56*(293), 52–64.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Pairwise/CompareRelatedCategoriesPairwiseExample.quorum`, data `StudentChoices/Data/PassFailCheckpoints.csv` (90 rows: 30 people × 3 checkpoints; README: Cochran's Q p < 0.001). The page's code is the example's `Run` action without its class.
- **Output:** the quoted sentence is copied from the StudentChoices log ([66/79]; the same sentence is in the sequence at [40/79]). It matches R's **uncorrected** McNemar tests (`References/Pairwise/CompareRelatedCategoriesPairwiseExample.txt`): χ² = 3, 9, 6; Bonferroni p = 0.2498, 0.0081, 0.0429. R's continuity-corrected versions differ (p = 0.745, 0.023, 0.124), and with them Second and Third would not be significant. The page says Quorum uses the uncorrected form.
- **Counts** from the CSV: First–Second b = 3, c = 0; First–Third b = 9, c = 0; Second–Third b = 6, c = 0. Passes: 13, 16, 22 (also in Log [40/79]). The Warm up's 13 and 22 come from these.
- **Library check:**
  - `ModelDesign:SetSubjectIdentifier` `ModelDesign.quorum:1169`, `AddRepeatedInput` `:541`, `AddCategoricalOutput` `:479`, `GetPairwiseTest` `:1645`.
  - `PreparedTest:Run` `PreparedTest.quorum:441`.
  - `TestResult:GetFormalSummary` `Results/TestResult.quorum:336`.
  - Result class `CompareRelatedCategoriesPairwiseResult` (`Results/Pairwise/CompareRelatedCategoriesPairwiseResult.quorum:49`, symbol "χ²" at `:53`, name "McNemar's tests" at `:58`); built in `TestRunner.quorum:1643–1672` with the standard library's `CompareCountsPairwise`. The class comment now says only "with Bonferroni's correction" (it used to say "under the strict approach"); the default run (no options) is Bonferroni-corrected (Log [66/79]; the standard library's `CompareCountsPairwise.quorum` line 22 says Bonferroni is currently the only correction).
- **Missing data (Engage 2):** I did not check how `CompareCountsPairwise` handles a person missing one checkpoint (whole person dropped, or only the pairs involving that checkpoint). The Engage answer below is the general statistical point; **check the library before publishing.**
- **References:** all four checked with `Tools/checkdoi.py` (Crossref, 2026-11-30); fields match.
- **To verify (from memory):** that the Q test is usually followed by pairwise McNemar tests (common practice, stated generally).
- **Engage answers (sample):**
  1. A student ID, the checkpoint (start, middle, end) and Pass or Fail; the ID column is the subject identifier; one row per student per checkpoint.
  2. A McNemar test can only use students with both checkpoints of that pair. If the students who miss are those struggling, the pass rates are biased upward.
  3. Yes, practice with the same check. Use equivalent alternate forms, or add a comparison group.
  4. No. Add a group without the routine, randomly assigned; this mixes a between-subjects group with repeated categorical measures, which needs a model beyond McNemar's test (for example, a logistic mixed model). I did not check whether Quorum's design system can run such a design; treat it as a discussion point, not a code task.
  5. Enough that a useful number of students change category; with few changes, b + c is small and the test has little power.
- **Second pass (2026-12-01):** updated stale line numbers.
- **Data table (2026-12-01):** the page now shows PassFailCheckpoints.csv (90 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
- **Options renamed (2026-12-01):** the page's code sets no option, so only the review notes changed: the note about the class comment's old "strict approach" wording is updated, and `Run`'s line number is current.
