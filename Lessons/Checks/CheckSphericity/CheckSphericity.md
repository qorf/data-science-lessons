# Checking Sphericity: Mauchly's Test

## Overview

When the same people are measured several times, a repeated measures analysis of variance (ANOVA) compares the averages across those times. It assumes **sphericity**: that the changes between any two times are equally variable. Quorum checks this with **Mauchly's test**, and when the check fails, it corrects the ANOVA. This check needs a repeated input with at least three levels; with only two, there is just one set of changes, so sphericity always holds.

### Goals

- Name the test both ways: checking sphericity, and Mauchly's test of sphericity.
- Explain sphericity as equal variability in the differences between times.
- Run the check on a data set with a model design, and read its formal summary, including the epsilon corrections.
- Rewrite the check's result for a reader who isn't a statistician.

## Warm up

Twenty-five people try to recall a list of words each week for four weeks. Some people forget slowly and steadily; others forget almost nothing at first and then a lot. If you subtracted each person's week 1 score from their week 4 score, would those differences be alike for everyone? What about week 1 to week 2?

### Vocabulary

```csv
Term,Definition
Repeated measures,"Measuring the same people more than once, such as at several times."
Difference score,"One person's measurement at one time minus their measurement at another."
Sphericity,"The assumption that the difference scores between every pair of times have the same variance."
Epsilon,"A number from about 0 to 1 that says how far the data are from sphericity; 1 means sphericity holds."
Degrees of freedom,"Numbers that set the shape of a test's distribution, usually based on how many groups and values there are."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
SetSubjectIdentifier,"design:SetSubjectIdentifier(""person"")","Names the column saying which person each row belongs to."
AddRepeatedInput,"design:AddRepeatedInput(""week"")","Names the column for the times each person was measured."
GetVarianceCheck,PreparedTest test = design:GetVarianceCheck(frame),"Makes the variance check for the design; with a repeated input, Mauchly's test."
GetFormalSummary,output result:GetFormalSummary(),"Gives the result as a write-up in the style of the American Psychological Association (APA)."
```

## Explore

### What the Test Is

The check asks whether the variances of the differences between a repeated input's levels are equal. Its technical name is **Mauchly's test of sphericity**. John Mauchly published it in 1940 [1]. When sphericity fails, a repeated measures ANOVA's p-value comes out too small. Samuel Greenhouse and Seymour Geisser proposed in 1959 to correct this by shrinking the test's degrees of freedom by a factor, epsilon [2]. Huynh Huynh and Leonard Feldt proposed a less conservative estimate of epsilon in 1976 [3]. Quorum reports both.

### The Equations

The test works on the differences between levels. With k levels, it forms p = k − 1 difference columns and their covariance matrix S. Mauchly's W compares the volume of S with the volume it would have if the differences were equally variable and unrelated:

<math display="block">
  <mi>W</mi><mo>=</mo>
  <mfrac>
    <mrow><mo>|</mo><mi>S</mi><mo>|</mo></mrow>
    <msup><mrow><mo>(</mo><mfrac><mrow><mi>tr</mi><mo>(</mo><mi>S</mi><mo>)</mo></mrow><mi>p</mi></mfrac><mo>)</mo></mrow><mi>p</mi></msup>
  </mfrac>
</math>

Here |S| is the determinant of S and tr(S) is the sum of its diagonal, the variances. W is 1 under perfect sphericity and near 0 far from it. For n people, W is turned into a chi-squared (χ²) statistic:

<math display="block">
  <msup><mi>χ</mi><mn>2</mn></msup><mo>=</mo>
  <mo>−</mo><mrow><mo>(</mo><mi>n</mi><mo>−</mo><mn>1</mn><mo>−</mo><mfrac><mrow><mn>2</mn><msup><mi>p</mi><mn>2</mn></msup><mo>+</mo><mi>p</mi><mo>+</mo><mn>2</mn></mrow><mrow><mn>6</mn><mi>p</mi></mrow></mfrac><mo>)</mo></mrow>
  <mi>ln</mi><mi>W</mi>
  <mo>,</mo><mspace width="1em"/>
  <mi>df</mi><mo>=</mo><mfrac><mrow><mi>p</mi><mo>(</mo><mi>p</mi><mo>+</mo><mn>1</mn><mo>)</mo></mrow><mn>2</mn></mfrac><mo>−</mo><mn>1</mn>
</math>

### Running It

The data set RecallOverWeeks is imaginary: 25 people, each with a `recall` score in four weeks. The code below says who each row belongs to, names the repeated input and the output, and asks for the variance check.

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
PreparedTest test = design:GetVarianceCheck(frame)
TestResult result = test:Run()
output result:GetFormalSummary()
```

The output reports the check:

> Mauchly's test indicated that sphericity was violated for week, W = .02, χ²(5) = 92.08, p < .001; the Greenhouse-Geisser epsilon was .37 and the Huynh-Feldt epsilon .38.

χ²(5) is the chi-squared statistic with 5 degrees of freedom. By hand: with k = 4 weeks, p = 3, so df = 3 × 4 / 2 − 1 = 5, and with n = 25, χ² ≈ −(24 − 23/18) × ln(0.01738) ≈ 22.72 × 4.052 ≈ 92.08. An epsilon of .37 means the ANOVA's degrees of freedom are multiplied by .37: when Quorum runs the full repeated measures ANOVA on these data, its F test uses F(1.12, 26.97) instead of F(3, 72).

## Engage

The goal of this activity is to report a sphericity check accurately to someone who isn't a statistician. Work in pairs, on paper or with index cards.

1. Underline each part of the output sentence above: the test's name, W, χ² and its degrees of freedom, p, and the two epsilons. Beside each, write in plain words what it tells a reader.
2. Write two or three sentences for a newsletter that explain what was checked and what was found, without symbols. Keep every claim the formal summary makes, and add none it doesn't make.
3. Trade with another pair. Check their version against the original: did anything become wrong, stronger or weaker than the output says? For example, does "the data were bad" say the same thing as "sphericity was violated"?
4. Add one sentence saying what Quorum does about the failed check in the ANOVA that follows, using the degrees of freedom above.

Then discuss:
- In these imaginary data, people forget at very different rates. How does that explain the result in everyday terms?
- The p < .05 cut-off is a convention. Here p is far below it, but like any test, Mauchly's test can miss a real violation when there are only a few people. Should a report rely on the test, on the epsilons, or on both?

## Wrap up

Mauchly's test checks whether the differences between repeated measurements are equally variable, as a repeated measures ANOVA assumes. When it fails, an epsilon shrinks the ANOVA's degrees of freedom to correct the p-value; Quorum's repeated measures ANOVA uses the Greenhouse-Geisser epsilon. How would you explain to a reader why a test's degrees of freedom aren't whole numbers?

Next: [Checking Equal Covariances: Box's M Test](../Checks/CheckEqualCovariances.md).

## References

1. Mauchly, J. W. (1940). [Significance test for sphericity of a normal n-variate distribution](https://doi.org/10.1214/aoms/1177731915). *The Annals of Mathematical Statistics, 11*(2), 204–209.
2. Greenhouse, S. W., & Geisser, S. (1959). [On methods in the analysis of profile data](https://doi.org/10.1007/BF02289823). *Psychometrika, 24*(2), 95–112.
3. Huynh, H., & Feldt, L. S. (1976). [Estimation of the Box correction for degrees of freedom from sample data in randomized block and split-plot designs](https://doi.org/10.3102/10769986001001069). *Journal of Educational Statistics, 1*(1), 69–82.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Checks/CheckSphericityExample.quorum`, data `StudentChoices/Data/RecallOverWeeks.csv` (100 rows, 25 people × Week1–Week4). The page's code is the `Run` action without its class, with `return test:Run()` written as `TestResult result = test:Run()`.
- **Output:** the quoted sentence is copied from the StudentChoices log [46/79]. Against R (`References/Checks/CheckSphericityExample.txt`): W = 0.0173792 matches; Greenhouse-Geisser 0.37464 and Huynh-Feldt 0.38028 match. **Small mismatch:** Quorum's p is 3.005E-18, R's 3.019E-18. Both round to p < .001, so the page is unaffected, but the p-value computation differs slightly (possibly the chi-squared correction factor or the tail calculation). χ² = 92.08 is Quorum's; R's file doesn't list χ².
- **Hand calculation:** mine, from the logged W: (2·9 + 3 + 2)/18 = 23/18 ≈ 1.278; 24 − 1.278 = 22.722; −ln(0.0173792) = 4.0524; product 92.08. The corrected degrees of freedom F(1.12, 26.97) are copied from Log [11/79] (`CompareSeveralRelatedMeansExample`, same data): 3 × .3746 = 1.12, 72 × .3746 = 26.97.
- **Library check:**
  - `ModelDesign:SetSubjectIdentifier` at `Statistics/Decisions/ModelDesign.quorum:1169`, `AddRepeatedInput` at `:541`, `AddNumericalOutput` at `:238`, `GetVarianceCheck(DataFrame)` at `:1606` (its comment, lines 1445–1451, says a repeated input gives Mauchly's test).
  - `PreparedTest:Run` at `Statistics/Decisions/PreparedTest.quorum:441`.
  - `TestResult:GetFormalSummary` at `Results/TestResult.quorum:336`.
  - The result class is `CompareSeveralRelatedVariancesResult` (`Results/Checks/CompareSeveralRelatedVariancesResult.quorum:46`), comment lines 7–24; it also has `GetW` (`:79`), `GetChiSquared` (`:88`), `GetGreenhouseGeisser` (`:97`), `GetHuynhFeldt` (`:106`), not used on the page.
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): all three resolve, and authors, year, title, journal, volume, issue and pages match. Crossref's title for [1] writes "$n$" in TeX; I wrote "n".
- **To verify (written from memory):** that an unmet sphericity makes the uncorrected p-value too small (liberal); that Huynh-Feldt is less conservative than Greenhouse-Geisser; The Engage discussion says only that any test can miss a violation with few people (low power), not a stronger claim about Mauchly's test in particular. The sentence "with only two levels sphericity always holds" is a mathematical fact (one difference, one variance).
- **Library limit, not on the page:** the standard library's `CompareVariances.quorum:512` alerts "A multivariate repeated measures CompareVariances test is not supported yet" for Mauchly's test with several outputs.
- **Engage answers (a sample):**
  1. Mauchly's test: the check; W = .02: far from 1, so far from sphericity; χ²(5) = 92.08: the test statistic; p < .001: very unlikely if sphericity held; epsilons .37/.38: how much to correct.
  2. Sample: "We checked whether people's week-to-week changes in recall were equally variable across all pairs of weeks, as our analysis assumes. They were not: some changes varied much more than others. We therefore used a standard correction that makes the analysis more cautious."
  3. "The data were bad" is wrong: the data are fine; one assumption of one analysis fails.
  4. Sample: "Because of this, the analysis used corrected degrees of freedom, about 1.1 and 27 instead of 3 and 72."
- **Second pass (2026-12-01):** the Wrap up now says Quorum's repeated measures ANOVA corrects with the Greenhouse-Geisser epsilon (Log [11/79]; the library computes Huynh-Feldt but doesn't use it for the correction). Stale line numbers updated.
- **Data table (2026-12-01):** the page now shows RecallOverWeeks.csv (100 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
