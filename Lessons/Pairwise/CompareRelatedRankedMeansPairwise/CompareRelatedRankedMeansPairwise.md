# Comparing Related Ranked Means Pairwise: Nemenyi's Test

## Overview

When the same people are measured three or more times and the measurements are compared by ranks, a **Friedman test** asks whether anything changed. It doesn't say which times differ. **Pairwise comparisons** answer that by comparing each pair of times, with a correction for making several comparisons at once. Unless told otherwise, Quorum compares related ranks pairwise with **Nemenyi's test**, the comparison usually run after a Friedman test.

### Goals

- Name the test both ways: comparing related ranked means pairwise, and Nemenyi's test for related samples.
- Read each pair's result as a difference in mean ranks, measured against its standard error.
- Run the test on a data set with a model design, and read its formal summary.
- Explain why a pairwise test needs a correction, and how an option changes which correction Quorum uses.

## Warm up

Twenty-five people try to recall a list once a week for four weeks. With four weeks there are six pairs of weeks to compare. If each comparison has a 5% chance of a false alarm, is the chance of at least one false alarm among the six still 5%?

### Vocabulary

```csv
Term,Definition
Repeated measures,"Measuring the same people more than once, so the measurements are related."
Rank within a person,"Each person's measurements put in order from lowest (1) to highest, so only their order counts."
Mean rank,"The average of the ranks a time point received across all the people."
Multiple comparisons,"Running several tests at once, which raises the chance that at least one is a false alarm."
Adjusted p-value,"A p-value changed to account for the number of comparisons made."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
SetSubjectIdentifier,"design:SetSubjectIdentifier(""person"")","Names the column that says which person each row belongs to."
AddRepeatedInput,"design:AddRepeatedInput(""week"")","Names the column for the times each person was measured."
GetPairwiseTest,PreparedTest test = design:GetPairwiseTest(frame),"Asks for the test that compares each pair of groups, ready to set options and run."
Nonparametric,test:Nonparametric(true),"Ranks a numerical output and compares the ranks instead of the values."
Run,TestResult result = test:Run(),"Runs the test with its options and returns the result."
```

## Explore

### What the Test Is

The test compares related ranked means pairwise. Its technical name is **Nemenyi's test for related samples**, sometimes called the Nemenyi-Tukey test. It follows the **Friedman test**, which the economist Milton Friedman introduced in 1937 to avoid assuming normal data in an analysis of variance (ANOVA) of repeated measures [1]. Peter Nemenyi described the comparisons in his 1963 doctoral thesis [2]. Janez Demšar later recommended Nemenyi's test after a Friedman test for comparing every pair, in a widely cited methods paper [3]. Not everyone agrees: Alessio Benavoli and colleagues argued that tests built on mean ranks can give a pair a different answer depending on which other groups are in the study, and recommended testing each pair on its own instead [4]. That alternative has its own page.

Quorum runs Nemenyi's test by default, correcting for every pair (`CorrectForEveryPair`). Every pair is judged with the ranks and standard error from all four weeks together, and its correction is built for comparing every pair, so it is less severe than Bonferroni's, which other pages cover.

### The Equations

Each person's measurements are ranked from 1 to k, where k is the number of times. For the mean ranks R̄ᵢ and R̄ⱼ of two times, with n people:

<math display="block">
  <mi>z</mi><mo>=</mo>
  <mfrac>
    <mrow><msub><mover><mi>R</mi><mo>¯</mo></mover><mi>i</mi></msub><mo>−</mo><msub><mover><mi>R</mi><mo>¯</mo></mover><mi>j</mi></msub></mrow>
    <msqrt>
      <mfrac>
        <mrow><mi>k</mi><mo>(</mo><mi>k</mi><mo>+</mo><mn>1</mn><mo>)</mo></mrow>
        <mrow><mn>6</mn><mi>n</mi></mrow>
      </mfrac>
    </msqrt>
  </mfrac>
</math>

Nemenyi's test then turns z into q and compares q against the studentized range distribution for k groups, the distribution Tukey's test uses. That distribution describes the largest difference among k groups, so the correction for making several comparisons is built in:

<math display="block">
  <mi>q</mi><mo>=</mo><msqrt><mn>2</mn></msqrt><mo>·</mo><mo>|</mo><mi>z</mi><mo>|</mo>
</math>

### Running It

The data set RecallOverWeeks is imaginary: 25 people, each with a `recall` score in each of four weeks. People in it forget at very different rates, which is one reason to compare ranks. The code below names each column's role, asks for the pairwise test, and sets it to compare ranks.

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
TestResult result = test:Run()
output result:GetFormalSummary()
```

Its output is one paragraph, one clause for each pair. It begins:

> Pairwise comparisons with Nemenyi's test showed that Week1 and Week2 did not differ significantly (difference = 0.50, p = .519); Week1 and Week3 differed significantly (difference = 1.34, p = .001);

Here each difference is a difference in mean ranks, and each p is already adjusted for the six comparisons. By hand: the standard error is √(4 · 5 / (6 · 25)) ≈ 0.365, so for Week1 and Week2, z ≈ 0.50 / 0.365 ≈ 1.37.

## Engage

The goal of this activity is to notice how an option changes the correction, and what stays the same. Work in pairs in the block editor, with paper for predictions.

1. Add one step to the program, just before `TestResult result = test:Run()`: `test:CorrectForChosenPairs(true)`.
2. Before running it, predict on paper:
   - the name of the test in the new formal summary;
   - whether each pair's difference will change;
   - whether each p-value will go up, go down or stay the same.
3. Run it, and compare the two formal summaries pair by pair.

Then discuss:
- Both runs begin from the same "Choice": "pairwise ranked comparisons (Nemenyi, Dunn or Conover)". What decided which of the three ran?
- Which pairs changed from significant to not significant, or the reverse? The cut-off p < .05 is a convention, so how much weight should a change in a pair near the cut-off carry?
- Which correction would you report in a study, and should that choice be made before or after examining the data?

## Wrap up

Nemenyi's test compares every pair of related measurements by their mean ranks, with a correction for the number of pairs built in. Quorum runs it by default when a design compares ranks across three or more related measurements. What does a significant pair tell you about how much recall changed, and what doesn't it tell you?

Next: [Comparing Related Ranked Means Pairwise, Building on a Significant Test: The Conover-Iman Test](../Pairwise/CompareRelatedRankedMeansPairwiseBuiltOnSignificantTest.md).

## References

1. Friedman, M. (1937). [The use of ranks to avoid the assumption of normality implicit in the analysis of variance](https://doi.org/10.1080/01621459.1937.10503522). *Journal of the American Statistical Association, 32*(200), 675–701.
2. Nemenyi, P. B. (1963). *Distribution-free multiple comparisons* [Doctoral dissertation, Princeton University].
3. Demšar, J. (2006). [Statistical comparisons of classifiers over multiple data sets](https://www.jmlr.org/papers/v7/demsar06a.html). *Journal of Machine Learning Research, 7*, 1–30.
4. Benavoli, A., Corani, G., & Mangili, F. (2016). [Should we really use post-hoc tests based on mean-ranks?](https://www.jmlr.org/papers/v17/benavoli16a.html) *Journal of Machine Learning Research, 17*(5), 1–10.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Pairwise/CompareRelatedRankedMeansPairwiseExample.quorum`, data `StudentChoices/Data/RecallOverWeeks.csv` (imaginary; row in `StudentChoices/Data/README.md`: 25 people at four weeks, boundary example where sphericity fails). The page's code is that example's `Run` action without its class, with `return test:Run()` split into `TestResult result = test:Run()` and `output result:GetFormalSummary()`.
- **Output:** the quoted sentence is the start of the formal summary in the StudentChoices log ([61/79]), copied exactly. The same paragraph appears after the Friedman test in [25/79]. It matches R (`References/Pairwise/CompareRelatedRankedMeansPairwiseExample.txt`, Nemenyi for related samples): p = 0.5187, 0.001387, 2.59e-07, 0.0979, 0.000233, 0.2697 against the log's adjusted p 0.5187, 0.001387, 2.59E-7, 0.0979, 2.33E-4, 0.2697. The hand calculation matches the log's statistic for Week1 - Week2 (1.3693).
- **Library check:**
  - `ModelDesign:SetSubjectIdentifier` at `Statistics/Decisions/ModelDesign.quorum:1169`, `AddRepeatedInput` at `:541`, `AddNumericalOutput` at `:238`, `GetPairwiseTest` at `:1645`.
  - `PreparedTest:Nonparametric` at `Statistics/Decisions/PreparedTest.quorum:415`, `Run` at `:441`; named in the text, `CorrectForEveryPair` at `:185`; for Engage, `CorrectForChosenPairs` at `:197`. The corrections are described at `:36–57`.
  - `TestResult:GetFormalSummary` at `Results/TestResult.quorum:336`.
  - The result class is `Results/Pairwise/CompareRelatedRankedMeansPairwiseResult.quorum`; its comment says the default correction (`CorrectForEveryPair`) gives Nemenyi's test after a Friedman test, and `GetReportName` returns "Nemenyi's test".
  - The equations follow the standard library's code: `quorum-language/.../Statistics/Tests/CompareMeansPairwise.quorum:662–671` (error √(k(k+1)/(6n)), q = √2·|z|, studentized range with k groups and infinite degrees of freedom).
- **References checked:** [1] with `Tools/checkdoi.py` (Crossref, 2026-11-30): authors, year, title, journal, volume, issue and pages match. [3] and [4] have no DOI; I checked the titles, authors, volumes and pages on their jmlr.org pages (7(1):1–30 and 17(5):1–10). [2] has no DOI or stable link that I found; it is cited without a link.
- **To verify (written from memory):** Nemenyi's first initial and middle initial "P. B.", and that the thesis was at Princeton; that Demšar recommended Nemenyi for all pairs (and Bonferroni-Dunn for comparisons with a control); the summary of Benavoli and colleagues' argument; Friedman described as an economist.
- **Not on the page:** the `GetPairwiseTest` path runs no Friedman test first; the formal summary is the pairwise paragraph alone. The Friedman page's sequence runs the same comparisons after its omnibus test.
- **Engage answers** (from the StudentChoices log [62/79], which is exactly this change; the log predates the rename, but the example now sets `CorrectForChosenPairs(true)` and the test and output are the same):
  - The test becomes Dunn's test with a Bonferroni correction.
  - The differences stay the same (0.50, 1.34, 2.00, 0.84, 1.50, 0.66); Dunn's z is the same z as above (1.37, 3.67, 5.48, 2.30, 4.11, 1.81).
  - The p-values go up for every pair: .519 to 1.000, .001 to .001 (0.00139 to 0.00146), .098 to .129, .270 to .424; the two smallest stay below .001. No pair changes from significant to not significant in this data.
  - The "Choice" text is identical; the options (`CorrectForChosenPairs`, and `BuildOnSignificantTest` for Conover-Iman) decide which member of the family runs.
  - The correction should be chosen before examining the data, since choosing the one that gives the wanted answer defeats its purpose.
- **Second pass (2026-12-01):** updated stale line numbers.
- **Data table (2026-12-01):** the page now shows RecallOverWeeks.csv (100 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
- **Options renamed (2026-12-01):** the paragraph calling Nemenyi's test the "lenient fitted" approach now says it is the default, correcting for every pair (`CorrectForEveryPair`); Engage step 1 adds only `CorrectForChosenPairs(true)` (no `AssumeEqualVariances`), which still gives Dunn's test ([62/79]), and the answers name the new options.
