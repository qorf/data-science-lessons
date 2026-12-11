# Comparing Several Related Categories: Cochran's Q Test

## Overview

**Cochran's Q test** asks whether a yes-or-no result changes across three or more measurements of the same people by more than chance would explain. Quorum runs it when a design has one categorical output with two categories, measured more than twice on each person. After it, Quorum compares each pair of measurements with McNemar's test.

### Goals

- Name the test both ways: comparing several related categories, and Cochran's Q test.
- Read Q as a comparison of how many people passed at each measurement, allowing for each person's own total.
- Run the test with a model design, read its formal summary, and use a listener to pick out numbers from each step.
- Decide when the pairwise comparisons after the test matter.

## Warm up

Thirty people take a pass-or-fail check at three checkpoints. Thirteen pass the first, 16 the second and 22 the third. The same people are checked each time. Why might a person who passes all three tell you less about change than a person who fails the first and passes the third?

### Vocabulary

```csv
Term,Definition
Checkpoint,"One of the times each person is measured: here First, Second and Third."
Proportion,"The share of people in a category, such as 22 of 30 passing."
Omnibus test,"One overall test of whether anything differs, before asking which measurements differ."
Bonferroni correction,"Multiplying each pairwise p-value by the number of pairs, so that running several tests doesn't make a chance result easier to find."
Listener,"An object whose Visit actions receive each step's result as the program walks through them."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
AddRepeatedInput,"design:AddRepeatedInput(""checkpoint"")","Names the column that says which measurement each row is."
TestResultListener,class CheckpointReporter is TestResultListener,"A class whose Visit actions receive each step's result, with its own actions."
GetPairs,Array<PairwiseComparison> pairs = result:GetPairs(),"Returns one comparison for each pair of measurements."
VisitSequence,result:VisitSequence(reporter),"Sends every step that ran, in order, to the listener."
```

## Explore

### What the Test Is

The test compares several related measurements of a two-category result. Its technical name is **Cochran's Q test**. William Cochran published it in 1950 to compare percentages in matched samples, such as the same people tested under several conditions [1]. With only two measurements it gives the same answer as McNemar's 1947 test without a continuity correction [2]. Because Q says only that the measurements differ somewhere, Quorum then runs McNemar's test on each pair and multiplies each p-value by the number of pairs, the Bonferroni correction [3].

### The Equations

For k measurements, let Cⱼ be the number of people who passed measurement j, Rᵢ the number of measurements person i passed, and N the total number of passes:

<math display="block">
  <mi>Q</mi><mo>=</mo>
  <mfrac>
    <mrow><mo>(</mo><mi>k</mi><mo>−</mo><mn>1</mn><mo>)</mo>
      <mrow><mo>[</mo><mi>k</mi><munderover><mo>∑</mo><mrow><mi>j</mi><mo>=</mo><mn>1</mn></mrow><mi>k</mi></munderover><msubsup><mi>C</mi><mi>j</mi><mn>2</mn></msubsup><mo>−</mo><msup><mi>N</mi><mn>2</mn></msup><mo>]</mo></mrow>
    </mrow>
    <mrow><mi>k</mi><mi>N</mi><mo>−</mo><munder><mo>∑</mo><mi>i</mi></munder><msubsup><mi>R</mi><mi>i</mi><mn>2</mn></msubsup></mrow>
  </mfrac>
</math>

Q is compared with a chi-squared distribution with k − 1 degrees of freedom. A person who passed every time, or failed every time, leaves both the top and the bottom of the fraction unchanged, so they don't affect Q.

### Running It

The data set PassFailCheckpoints is imaginary: 30 people, each checked at a `First`, `Second` and `Third` checkpoint, in long form, with a `result` of Pass or Fail.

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
use Libraries.Compute.Statistics.Decisions.Results.TestResult

DataFrame frame
frame:Load("PassFailCheckpoints.csv")
ModelDesign design
design:SetSubjectIdentifier("person")
design:AddRepeatedInput("checkpoint")
design:AddCategoricalOutput("result")
TestResult result = design:Run(frame)
output result:GetFormalSummary()
```

Its output explains that each person was measured more than twice with two categories, gives the counts at each checkpoint, then reports the test and the pairs:

> The categories of result changed significantly across the measurements, Q(2) = 14.00, p < .001.

> Pairwise comparisons with McNemar's tests with a Bonferroni correction showed that First and Second did not differ significantly (χ²(1) = 3.00, p = .250); First and Third differed significantly (χ²(1) = 9.00, p = .008); and Second and Third differed significantly (χ²(1) = 6.00, p = .043).

Here Q is Cochran's Q and χ² is chi-squared, each with its degrees of freedom in parentheses. The pairs' p-values are already multiplied by 3. By hand: k = 3, the pass counts are 13, 16 and 22, so N = 51; the people's totals squared add to 135. Then Q = 2 × (3 × 909 − 2601) / (153 − 135) = 2 × 126 / 18 = 14.

**The listener.** To pick out a few numbers from each step, a program can use a listener: a class that is `TestResultListener` and overrides the Visit action for each step it wants. Because the listener is a class, the program puts its steps in a `Main` class and the listener in a second file:

A Quorum file holds one class, so this program has two files: `Main.quorum` and `CheckpointReporter.quorum`.

> **Block editor:** starting program, `Main.quorum`:

```quorum
use Libraries.Compute.Statistics.DataFrame
use Libraries.Compute.Statistics.Decisions.ModelDesign
use Libraries.Compute.Statistics.Decisions.Results.TestResult

class Main
    action Main
        DataFrame frame
        frame:Load("PassFailCheckpoints.csv")
        ModelDesign design
        design:SetSubjectIdentifier("person")
        design:AddRepeatedInput("checkpoint")
        design:AddCategoricalOutput("result")
        TestResult result = design:Run(frame)
        CheckpointReporter reporter
        result:VisitSequence(reporter)
    end
end
```

> **Block editor:** a second file in the same program, `CheckpointReporter.quorum`:

```quorum
use Libraries.Compute.Statistics.Decisions.TestResultListener
use Libraries.Compute.Statistics.Decisions.Results.Categories.CompareSeveralRelatedCategoriesResult
use Libraries.Compute.Statistics.Decisions.Results.Pairwise.CompareRelatedCategoriesPairwiseResult
use Libraries.Compute.Statistics.Decisions.Results.Parts.PairwiseComparison
use Libraries.Containers.Array

class CheckpointReporter is TestResultListener
    action VisitCompareSeveralRelatedCategories(CompareSeveralRelatedCategoriesResult result)
        output "Q = " + result:GetStatistic() + " with " + result:GetDegreesOfFreedom() + " degrees of freedom"
    end

    action VisitCompareRelatedCategoriesPairwise(CompareRelatedCategoriesPairwiseResult result)
        Array<PairwiseComparison> pairs = result:GetPairs()
        integer i = 0
        repeat while i < pairs:GetSize()
            PairwiseComparison pair = pairs:Get(i)
            output pair:GetFirst() + " and " + pair:GetSecond() + ": chi-squared = " + pair:GetStatistic()
            i = i + 1
        end
    end
end
```

`VisitSequence` sends Cochran's Q to `VisitCompareSeveralRelatedCategories`, then the pairwise McNemar tests to `VisitCompareRelatedCategoriesPairwise`.

## Engage

The goal of this activity is to change the listener so it reports the numbers needed to decide whether the pairwise comparisons matter. Work in pairs, in the block editor.

1. In `VisitCompareSeveralRelatedCategories`, add the overall test's p-value, with the action `GetModelSignificance`.
2. In `VisitCompareRelatedCategoriesPairwise`, add each pair's corrected p-value, with the action `GetAdjustedProbability`. Use the corrected one: for these pairs, the uncorrected p-value (`GetProbability`) isn't filled in and gives "not a number".
3. Run the program. Write the overall p-value and the three corrected p-values on paper.
4. Add a line to the listener that outputs a warning when a pair's corrected p-value is below .05 but the overall p-value isn't. Steps: store the overall p-value in the listener when Cochran's Q arrives, then compare with it when the pairs arrive.

Then discuss:
- Quorum runs the pairwise comparisons whether or not Q is significant. When should a reader pay attention to them, and when should they be set aside?
- The Bonferroni correction multiplies each p-value by 3. Second and Third has a corrected p-value of .043, just under the .05 convention. How would you report that pair honestly?
- Which numbers from your listener would you put in a short report, and which would you leave to the formal summary?

## Wrap up

Cochran's Q test asks whether a yes-or-no result changes across three or more measurements of the same people, and Quorum follows it with corrected McNemar tests for each pair. A listener lets a program pick out the numbers it needs from each step. Why does an overall test come before the pairs, and what does the correction protect against?

Next: [Checking Normality: the Shapiro-Wilk Test](../Checks/CheckNormality.md).

## References

1. Cochran, W. G. (1950). [The comparison of percentages in matched samples](https://doi.org/10.1093/biomet/37.3-4.256). *Biometrika, 37*(3–4), 256–266.
2. McNemar, Q. (1947). [Note on the sampling error of the difference between correlated proportions or percentages](https://doi.org/10.1007/BF02295996). *Psychometrika, 12*(2), 153–157.
3. Dunn, O. J. (1961). [Multiple comparisons among means](https://doi.org/10.1080/01621459.1961.10482090). *Journal of the American Statistical Association, 56*(293), 52–64.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Categories/CompareSeveralRelatedCategoriesExample.quorum`, data `StudentChoices/Data/PassFailCheckpoints.csv`. The page's code is that example's `Run` action without its class, as a top-level program, with the path changed to `PassFailCheckpoints.csv`.
- **Output:** both quoted paragraphs are copied from the StudentChoices log ([40/79]). They match R's reference (`References/Categories/CompareSeveralRelatedCategoriesExample.txt`): Q = 14, df = 2, p = 0.00091, pass counts 13, 16, 22; the pairs match R's **uncorrected** McNemar tests with Bonferroni (3, 9, 6; p 0.2498, 0.0081, 0.0429). R's corrected McNemar pairs (1.33, 7.11, 4.17) would make Second and Third non-significant (Bonferroni p = .124); the page doesn't raise this, but it's worth knowing for the ".043" discussion. I recomputed Q from the CSV: column totals 13, 16, 22; N = 51; ΣRᵢ² = 135; Q = 14.0.
- **Listener output:** not shown on the page; the StudentChoices log has no listener run.
- **Library check:**
  - `ModelDesign:SetSubjectIdentifier` `:1169`, `AddRepeatedInput` `:541`, `AddCategoricalOutput` `:479`, `Run(DataFrame)` `:1741` (`Statistics/Decisions/ModelDesign.quorum`).
  - `TestResult:GetFormalSummary` `Results/TestResult.quorum:336`, `VisitSequence` `:124`, `GetModelSignificance` `:576`, `GetStatistic` `:586`, `GetDegreesOfFreedom` `:591`.
  - `TestResultListener:VisitCompareSeveralRelatedCategories` `TestResultListener.quorum:201`; `VisitCompareRelatedCategoriesPairwise` `:301`.
  - `CompareSeveralRelatedCategoriesResult` (`Results/Categories/CompareSeveralRelatedCategoriesResult.quorum:46`, `Visit` `:68`); `CompareRelatedCategoriesPairwiseResult` (`Results/Pairwise/CompareRelatedCategoriesPairwiseResult.quorum:49`, `Visit` `:61`) inherits `GetPairs` from `ComparePairwiseResult` (`Results/Pairwise/ComparePairwiseResult.quorum:27`).
  - `PairwiseComparison:GetFirst` `:93`, `GetSecond` `:98`, `GetStatistic` `:113`, `GetProbability` `:123`, `GetAdjustedProbability` `:128` (`Results/Parts/PairwiseComparison.quorum`).
  - The pairwise step follows Cochran's Q by default (`TestRunner.quorum:147–152`; `PreparedTest:IncludePairwise` `PreparedTest.quorum:354`).
- **Library surprises:**
  - For these pairs, the unadjusted p-value is NaN: the Log's key numbers show "p = NaN, adjusted p = ..." for every pair. A student calling `GetProbability` would get "not a number", so Engage step 2 says so.
  - Cochran's Q effect size: fixed 2026-11-30. The 2026-11-30 20:39 log gives "chance-corrected R = 0.0548" (was 1.0). R's reference file doesn't have it; I recomputed it in base R from the CSV with the plan's formula (δ = Σ onesⱼ·zerosⱼ / (k·C(n, 2)), μδ from each person's pass share), giving 0.05479. Not in the formal summary or on the page. The page's quotes were re-checked against that log (unchanged).
- **Listener layout:** one program, with `class Main` holding the starting program and the listener as a second class in the same program (the user's choice, 2026-11-30). Not compiled.
- **Engage kind:** Change the listener.
- **Engage answers:**
  1–3. Overall p = 0.00091 (prints in full, about 9.1E-4); corrected pairs 0.250, 0.0081, 0.0429 (from the Log's key numbers).
  4. A field such as `number overall = 1` set in the first Visit action and compared in the second; here no warning prints, since Q is significant.
  - Pairs matter when the overall test is significant and the question asks which checkpoints differ; when Q isn't significant, significant pairs are more likely chance findings and should be reported as exploratory, if at all.
  - Second and Third: report the statistic and the corrected p, and say it is close to the conventional cut-off; it is not strong evidence alone, and a corrected McNemar version would not cross it.
  - A short report: Q, its degrees of freedom and p, and the pairs' corrected p-values; the counts at each checkpoint are needed too.
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): every DOI resolves, and the authors, year, title, journal, volume, issue and pages match.
- **To verify (written from memory):**
  - That Cochran's Q with two measurements equals McNemar's test without the continuity correction.
  - Dunn (1961) as the standard citation for the Bonferroni correction (no single inventor).
- **Second pass (2026-12-01):** stale line numbers updated (ModelDesign, PairwiseComparison).
- **Data table (2026-12-01):** the page now shows PassFailCheckpoints.csv (90 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
