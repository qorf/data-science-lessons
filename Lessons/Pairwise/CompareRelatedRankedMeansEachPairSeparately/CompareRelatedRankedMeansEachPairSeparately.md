# Comparing Each Pair of Related Ranked Means Separately: Wilcoxon Signed-Rank Tests

## Overview

When the same people are measured three or more times and compared by ranks, pairwise comparisons ask which times differ. One way is to forget the other times and test each pair on its own with a **Wilcoxon signed-rank test**, the rank test for two related measurements. Running six tests raises the chance of a false alarm, so Quorum applies **Bonferroni's correction**. Quorum runs this when told to test each pair separately.

### Goals

- Name the test both ways: comparing each pair of related ranked means separately, and pairwise Wilcoxon signed-rank tests with Bonferroni's correction.
- Explain how a signed-rank test uses the sizes of each person's differences, not just their order.
- Set the option that leads Quorum to this test, run it, and read its formal summary.
- Argue for this method or for Nemenyi's test in a described study.

## Warm up

One person's recall drops by 10 points from Week1 to Week2, and another's rises by 1 point. If you only know, for each person, which week was higher, you lose something. What do you lose, and could it matter?

### Vocabulary

```csv
Term,Definition
Paired difference,"One person's measurement at one time minus the same person's measurement at another time."
Signed rank,"The rank of a difference's size, given the sign (+ or −) of the difference."
Testing each pair separately,"A pairwise comparison that uses only the two groups being compared, as if the others weren't there."
Bonferroni's correction,"Multiplying each p-value by the number of comparisons, stopping at 1."
Normal approximation,"Using the normal distribution to find a p-value, which works well for larger samples."
Rosenthal's r,"An effect size for a rank test: z divided by the square root of the number of values used."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
GetPairwiseTest,PreparedTest test = design:GetPairwiseTest(frame),"Asks for the test that compares each pair of groups, ready to set options and run."
Nonparametric,test:Nonparametric(true),"Ranks a numerical output and compares the ranks instead of the values."
TestEachPairSeparately,test:TestEachPairSeparately(true),"Tests each pair on its own as a two-sample test, with Bonferroni's correction."
```

## Explore

### What the Test Is

The test compares each pair of related ranked means separately. Its technical name is **pairwise Wilcoxon signed-rank tests with Bonferroni's correction**. Frank Wilcoxon, a chemist, published the signed-rank test in 1945 as a quick way to compare paired measurements without assuming normal data [1]. Running it for every pair and multiplying each p-value by the number of pairs is Bonferroni's correction; Olive Jean Dunn's 1961 paper is the standard reference for it in comparisons [2]. No one person invented the combination.

Unlike Nemenyi's, Conover's and Dunn's tests, this method doesn't use the Friedman test's ranks across all the weeks. Alessio Benavoli and colleagues argued for testing each pair on its own for this reason, since tests built on mean ranks can change a pair's answer when other groups are added or removed [3]. Others have compared how often these tests detect real differences; Donald Zimmerman and Bruno Zumbo compared the Wilcoxon test, the Friedman test and an analysis of variance (ANOVA) on ranks in simulations [4]. Which approach is better depends on the study, and researchers disagree.

### The Equations

For one pair of times, take each person's difference, drop any zeros, rank the sizes of the differences from 1 to n, and add the ranks of the positive differences to get W. With n differences, Quorum uses the normal approximation, with a correction of ½ for continuity:

<math display="block">
  <mi>z</mi><mo>=</mo>
  <mfrac>
    <mrow><mo>|</mo><mi>W</mi><mo>−</mo><mfrac><mrow><mi>n</mi><mo>(</mo><mi>n</mi><mo>+</mo><mn>1</mn><mo>)</mo></mrow><mn>4</mn></mfrac><mo>|</mo><mo>−</mo><mfrac><mn>1</mn><mn>2</mn></mfrac></mrow>
    <msqrt>
      <mfrac>
        <mrow><mi>n</mi><mo>(</mo><mi>n</mi><mo>+</mo><mn>1</mn><mo>)</mo><mo>(</mo><mn>2</mn><mi>n</mi><mo>+</mo><mn>1</mn><mo>)</mo></mrow>
        <mn>24</mn>
      </mfrac>
    </msqrt>
  </mfrac>
</math>

If no week mattered, W would be about n(n + 1) / 4. Each pair's two-sided p-value is then multiplied by the number of pairs and capped at 1. Quorum uses this approximation even for small samples, where an exact p-value would be more accurate.

### Running It

The data set RecallOverWeeks is imaginary: 25 people, each with a `recall` score in each of four weeks. The code below asks for the pairwise test, sets it to compare ranks, and sets the option that tests each pair on its own.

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
test:Nonparametric(true)
test:TestEachPairSeparately(true)
TestResult result = test:Run()
output result:GetFormalSummary()
```

Its output is one paragraph, one clause for each pair. It begins:

> Pairwise comparisons with Wilcoxon signed-rank tests with a Bonferroni correction showed that Week1 and Week2 differed significantly (z = 3.06, p = .013, r = .62); Week1 and Week3 differed significantly (z = 3.90, p < .001, r = .78);

Each z is the equation above for that pair, each p is already multiplied by six, and r is Rosenthal's r, z divided by the square root of n. By hand: one person had the same recall in Week1 and Week2, so n = 24 and r ≈ 3.06 / √24 ≈ .62; for Week1 and Week3 no one did, so r ≈ 3.90 / √25 ≈ .78. Week1 and Week2's p before the correction was about .013 / 6 ≈ .002. In this data all six pairs differ significantly, while Nemenyi's test, on the same data, found three.

## Engage

The goal of this activity is to choose between testing each pair on its own and Nemenyi's test, which uses the Friedman ranks of all the groups. Work in pairs, on paper or with index cards. For each study, argue for one method, and give one reason the other side might give:

1. The recall study on this page, where some people's recall drops by a lot and others' by a little.
2. Twenty judges each put five essays in order from 1 to 5, and nothing else is recorded.
3. Ten versions of an app are each rated by the same 30 people: 45 pairs.
4. Before collecting data, the researchers say they care only about Week1 against Week4.
5. A study first reports Nemenyi's test, finds three significant pairs, then switches to pairwise Wilcoxon tests and reports six.

Then discuss:
- On this page's data the two methods disagree on three pairs. Which numbers in the data would you examine to understand why?
- The p < .05 cut-off is a convention. Does disagreement between two reasonable tests change how firmly you would state any one result?

## Wrap up

Pairwise Wilcoxon signed-rank tests compare each pair of related measurements on its own, using the sizes of each person's differences, and Quorum applies Bonferroni's correction to the p-values. They can find differences that tests built on the Friedman ranks miss, and the reverse. Why must the choice between them be made before the data are examined?

Next: [Comparing Categories Pairwise: Pairwise Chi-Squared Tests](../Pairwise/CompareCategoriesPairwise.md).

## References

1. Wilcoxon, F. (1945). [Individual comparisons by ranking methods](https://doi.org/10.2307/3001968). *Biometrics Bulletin, 1*(6), 80–83.
2. Dunn, O. J. (1961). [Multiple comparisons among means](https://doi.org/10.1080/01621459.1961.10482090). *Journal of the American Statistical Association, 56*(293), 52–64.
3. Benavoli, A., Corani, G., & Mangili, F. (2016). [Should we really use post-hoc tests based on mean-ranks?](https://www.jmlr.org/papers/v17/benavoli16a.html) *Journal of Machine Learning Research, 17*(5), 1–10.
4. Zimmerman, D. W., & Zumbo, B. D. (1993). [Relative power of the Wilcoxon test, the Friedman test, and repeated-measures ANOVA on ranks](https://doi.org/10.1080/00220973.1993.9943832). *The Journal of Experimental Education, 62*(1), 75–86.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Pairwise/CompareRelatedRankedMeansEachPairSeparatelyExample.quorum`, data `StudentChoices/Data/RecallOverWeeks.csv` (imaginary). The page's code is that example's `Run` action without its class, with `return test:Run()` split into `TestResult result = test:Run()` and `output result:GetFormalSummary()`.
- **Output:** the quoted sentence is the start of the formal summary in the StudentChoices log ([64/79]), copied exactly, re-checked against the log regenerated 2026-11-30 20:39: each pair now prints z and r (fixed 2026-11-30), and the page explains both. p is unchanged. It matches R (`References/Pairwise/CompareRelatedRankedMeansEachPairSeparatelyExample.txt`, pairwise paired Wilcoxon, normal approximation with continuity correction, Bonferroni): 0.01336, 0.000571, 0.000162, 0.002243, 0.000259, 0.000403, all matching the log's adjusted p. R's reference has no z or r. I checked r from the log's z and the CSV: r = z / √n with n the nonzero differences (Week1–Week2, Week2–Week3 and Week3–Week4 each have one zero, so n = 24; the others n = 25), giving .62, .78, .84, .73, .82, .81 as printed. The hand calculation divides the adjusted p by 6; the log prints the unadjusted p as NaN.
- **"Nemenyi found three":** from the StudentChoices log [61/79]: Week1–Week3, Week1–Week4 and Week2–Week4 significant.
- **Library surprises:**
  - The "Choice" text used to name "Nemenyi, Dunn or Conover"; fixed 2026-11-30, it now reads "pairwise Wilcoxon signed-rank tests (Bonferroni)". The page doesn't quote it.
  - z and r per pair: fixed 2026-11-30.
  - The signed-rank test always uses the normal approximation with continuity correction, never an exact p-value (`quorum-language/.../Statistics/Tests/CompareMeans.quorum:1984–2002`), like the Mann-Whitney limit in the brief. The page says so in the equations section. With n = 25 the approximation is reasonable; R's reference was run with the approximation forced to match.
- **Library check:**
  - `ModelDesign:SetSubjectIdentifier` at `Statistics/Decisions/ModelDesign.quorum:1169`, `AddRepeatedInput` at `:541`, `AddNumericalOutput` at `:238`, `GetPairwiseTest` at `:1645`.
  - `PreparedTest:Nonparametric` at `Statistics/Decisions/PreparedTest.quorum:415`, `TestEachPairSeparately` at `:209`, `Run` at `:441`.
  - `TestResult:GetFormalSummary` at `Results/TestResult.quorum:336`.
  - The result class is `Results/Pairwise/CompareRelatedRankedMeansEachPairSeparatelyResult.quorum`; its comment says `TestEachPairSeparately(true)` gives the paired Wilcoxon signed-rank test for each pair with Bonferroni's correction; `GetReportName` returns "Wilcoxon signed-rank tests".
  - The equation follows `CompareMeans.quorum:1988–1999` (mean n(n + 1)/4, variance n(n + 1)(2n + 1)/24 less a tie term, continuity correction 0.5). The page omits the tie term.
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): [2] and [4] match on authors, year, title, journal, volume, issue and pages. [1] matches, but Crossref gives only the first page; the last page (83) is from memory. [3] has no DOI; title, authors, volume, issue and pages checked on its jmlr.org page.
- **To verify (written from memory):** Wilcoxon described as a chemist; the summary of Benavoli and colleagues' argument. The page states only the topic of [4], not its findings.
- **Engage answers (arguments, not single right answers):**
  1. Pairwise Wilcoxon uses the sizes of the drops, which matter here; Nemenyi's side: one planned family of comparisons after the Friedman test, and less sensitivity to a few large changes.
  2. Nemenyi (or Friedman-based): only orders exist, so the sizes Wilcoxon would rank are differences of ranks, with many ties.
  3. 45 Bonferroni-corrected tests multiply each p by 45, which is harsh; Nemenyi's studentized range correction is less severe. The other side: Benavoli and colleagues' concern grows with more groups.
  4. Neither: one planned Wilcoxon signed-rank test, with no correction for other pairs.
  5. Choosing the test after seeing the results; the corrected p-values no longer mean what they claim.
  - Why they disagree: examine each person's differences for Week1–Week2 (consistent small drops would favor Wilcoxon) and how each person's four weeks rank.
- **Second pass (2026-12-01):** updated stale line numbers.
- **Data table (2026-12-01):** the page now shows RecallOverWeeks.csv (100 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
- **Options renamed (2026-12-01):** `UseStrictUnfittedApproach` became `TestEachPairSeparately`; the overview, goal, vocabulary term, code and code table follow, and the page says "method" rather than "approach" for the choice between this test and Nemenyi's.
