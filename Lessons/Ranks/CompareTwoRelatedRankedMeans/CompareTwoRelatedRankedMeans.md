# Comparing Two Related Ranked Means: the Wilcoxon Signed-Rank Test

## Overview

A **Wilcoxon signed-rank test** for paired data asks whether the same people tend to score higher at one measurement than at another, using the ranks of their changes. Quorum runs it when each person is measured twice on a ranked output, or on a numerical output when the test is set to compare ranks. It is the rank version of the paired t-test.

### Goals

- Name the test both ways: comparing two related ranked means, and the Wilcoxon signed-rank test for paired data.
- Read z as how far the ranked changes lean up or down, in units of their own uncertainty.
- Run the test on repeated measurements of the same people, and read its formal summary.
- Rewrite a formal summary for a general reader without losing accuracy.

## Warm up

Thirty people rate their stress before a workshop and again after it. You could compare the group's two medians, or you could examine each person's own change. Why might each person's change tell you more than the two group summaries?

### Vocabulary

```csv
Term,Definition
Related measurements,"Measurements of the same people, so each value has a partner from the same person."
Difference score,"One person's second measurement minus their first."
Signed rank,"The rank of a difference's size, marked plus if the difference is positive and minus if negative."
Subject identifier,"The column that says which person each row belongs to."
Rosenthal's r,"An effect size for a rank test: z divided by the square root of the number of pairs used."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
SetSubjectIdentifier,"design:SetSubjectIdentifier(""person"")","Names the column that says which person each row belongs to."
AddRepeatedInput,"design:AddRepeatedInput(""time"")","Names the column that says which measurement each row is, such as Before or After."
Nonparametric,test:Nonparametric(true),"Ranks a numerical output and compares the ranks instead of the means."
```

## Explore

### What the Test Is

The test compares two related measurements by ranks. Its technical name is the **Wilcoxon signed-rank test** for paired data, also called the paired or matched-pairs signed-rank test. Frank Wilcoxon introduced it in 1945, for experiments where each treated unit has a matched partner [1]. The test takes each person's difference, ranks the sizes of the differences, and gives each rank the sign of its difference. A person whose two measurements are equal has a difference of zero and is left out; John Pratt examined in 1959 how zeros and ties affect the test [2]. Donald Zimmerman and Bruno Zumbo compared its power with the Friedman test and with an analysis of variance (ANOVA) on ranks [3].

### The Equations

For n people whose difference isn't zero, add the ranks of the positive differences to get W⁺:

<math display="block">
  <mi>z</mi><mo>=</mo>
  <mfrac>
    <mrow><msup><mi>W</mi><mo>+</mo></msup><mo>−</mo><mfrac><mrow><mi>n</mi><mo>(</mo><mi>n</mi><mo>+</mo><mn>1</mn><mo>)</mo></mrow><mn>4</mn></mfrac></mrow>
    <msqrt>
      <mfrac><mrow><mi>n</mi><mo>(</mo><mi>n</mi><mo>+</mo><mn>1</mn><mo>)</mo><mo>(</mo><mn>2</mn><mi>n</mi><mo>+</mo><mn>1</mn><mo>)</mo></mrow><mn>24</mn></mfrac>
    </msqrt>
  </mfrac>
</math>

Here n(n + 1)/4 is half the total of all the ranks, what W⁺ would be near if rises and falls were equally likely, and the bottom is how much W⁺ would vary by chance. Quorum also corrects for tied ranks and by one half for continuity. The effect size is Rosenthal's r, |z| / √n.

### Running It

The data set PrePostStress is imaginary: 30 people rate their stress before and after a workshop. Each person has two rows, one for each `time`, so the code names the person column and the repeated input.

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
use Libraries.Compute.Statistics.Decisions.PreparedTest
use Libraries.Compute.Statistics.Decisions.Results.TestResult

DataFrame frame
frame:Load("PrePostStress.csv")
ModelDesign design
design:SetSubjectIdentifier("person")
design:AddRepeatedInput("time")
design:AddNumericalOutput("stress")
PreparedTest test = design:GetPreparedTest(frame)
test:Nonparametric(true)
TestResult result = test:Run()
output result:GetFormalSummary()
```

Its output reports the median (Mdn) and interquartile range of each measurement, then the test:

> Stress was significantly higher for Before (Mdn = 24.10) than for After (Mdn = 22.80), z = 3.13, p = .002, r = .57.

Here z is the statistic above and r is Rosenthal's r. By hand: with 30 people and no zeros, n(n + 1)/4 = 232.5 and the bottom of z is √(30 × 31 × 61 / 24) ≈ 48.6. The rank total of the rises is 80, so z ≈ (232.5 − 80 − 0.5) / 48.6 ≈ 3.13.

## Engage

The goal of this activity is to report the result for a general reader, such as a school newsletter, without losing accuracy. Work in pairs, on paper or with index cards.

1. Write the quoted sentence in plain words, in two or three sentences. Your version must say:
   - that each person was compared with themselves, before and after, rather than two different groups being compared;
   - how large the change was, using the medians;
   - what "significant" means here, without the symbols, and that p < .05 is a convention for calling a result significant, not a law of nature;
   - that the data are imaginary.
2. Trade versions with another pair. Check theirs against the formal sentence: did anything become wrong, or stronger than the data show?
3. The study had no comparison group: everyone took the workshop. Should your version say the workshop caused the change? What could also explain it?
4. The value r = .57 is often called a large effect. Who would care about the effect size more than the p-value: a person deciding whether to attend, or a researcher? Why?

## Wrap up

The Wilcoxon signed-rank test for paired data compares two measurements of the same people by ranking each person's change. What does the test say about one person's change, and what does it say about the group?

Next: [Comparing Several Ranked Means: the Kruskal-Wallis Test](../Ranks/CompareSeveralRankedMeans.md).

## References

1. Wilcoxon, F. (1945). [Individual comparisons by ranking methods](https://doi.org/10.2307/3001968). *Biometrics Bulletin, 1*(6), 80–83.
2. Pratt, J. W. (1959). [Remarks on zeros and ties in the Wilcoxon signed rank procedures](https://doi.org/10.1080/01621459.1959.10501526). *Journal of the American Statistical Association, 54*(287), 655–667.
3. Zimmerman, D. W., & Zumbo, B. D. (1993). [Relative power of the Wilcoxon test, the Friedman test, and repeated-measures ANOVA on ranks](https://doi.org/10.1080/00220973.1993.9943832). *The Journal of Experimental Education, 62*(1), 75–86.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Ranks/CompareTwoRelatedRankedMeansExample.quorum`, data `StudentChoices/Data/PrePostStress.csv` (long form: `person, time, stress`, two rows per person). The page's code is that example's `Run` action without its class, with `return test:Run()` written as `TestResult result = test:Run()` and the output line.
- **Output:**
  - The quoted sentence is copied from the StudentChoices log [23/79], re-checked against the log regenerated 2026-11-30 20:39: it now gives the direction, "significantly higher for Before … than for After" (fixed 2026-11-30), and Engage item 1's first requirement was changed from adding the direction to saying the comparison is within each person. R agrees on the direction (V = 80 for After minus Before, below its expected 232.5). It matches R (`References/Ranks/CompareTwoRelatedRankedMeansExample.txt`: After minus Before, V = 80, |z| = 3.1266, p = 0.00177 with continuity correction; no zeros, n used = 30).
  - The hand calculation uses R's V = 80, which Quorum doesn't print. It ignores ties and gives z = 3.126, matching the log (Z = 3.12664); r = 3.1266 / √30 = 0.5708 matches the log's Rosenthal's r.
  - The formal summary's descriptive sentence lists After before Before (alphabetical); the test sentence names Before first.
- **Library check:**
  - `ModelDesign:SetSubjectIdentifier` at `Statistics/Decisions/ModelDesign.quorum:1169`, `AddRepeatedInput` at `:541`, `AddNumericalOutput` at `:238`, `GetPreparedTest(DataFrame)` at `:1540`.
  - `PreparedTest:Nonparametric` at `Statistics/Decisions/PreparedTest.quorum:415`, `Run` at `:441`.
  - `TestResult:GetFormalSummary` at `Results/TestResult.quorum:336`.
  - The result class is `CompareTwoRelatedRankedMeansResult` (`Results/Ranks/CompareTwoRelatedRankedMeansResult.quorum:45`, a `CompareSignedRanksResult`); its comment says z is "continuity and tie corrected". The sentence comes from `CompareSignedRanksResult:ReportTest` (`Results/Ranks/CompareSignedRanksResult.quorum:152`), which now states the direction from the rank sums (it said only "differed significantly between" before 2026-11-30).
- **Direction in the paired sentence:** fixed 2026-11-30; it now matches the Mann-Whitney style.
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): all three DOIs resolve and the authors, year, title, journal, volume and issue match. Crossref gives only the first page for [1]; its last page (83) is from memory.
- **To verify (from memory):** Wilcoxon's paired experiments with matched units (his 1945 examples); Pratt's paper is cited only for what its title says; Zimmerman and Zumbo are cited only for what their title says, with no claim about their findings. "r = .57 is often called a large effect" rests on the common .1/.3/.5 benchmarks for r (Cohen), not cited here.
- **Engage kind:** report it. **Answers:**
  1. A sample: "In this imaginary study, the 30 people's stress ratings were usually lower after the workshop than before it (middle rating 24.1 before, 22.8 after). A change this consistent would rarely happen by chance alone (p = .002), well under the usual .05 cut-off, which researchers use by convention."
  2. Common errors: saying stress "dropped by 1.3 points for everyone", or "proved" the workshop works.
  3. No: without a comparison group, time passing, the end of a busy week or simply being asked twice could explain it.
  4. The person attending cares more about the size of the change; a researcher planning the next study needs the effect size too, for example for sample size.
- **Second pass (2026-12-01):** updated the stale `path:line` citations in the library check (ModelDesign, PreparedTest, `CompareSignedRanksResult:ReportTest`); the page text is unchanged.
- **Data table (2026-12-01):** the page now shows PrePostStress.csv (60 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
