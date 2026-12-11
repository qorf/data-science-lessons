# Comparing Chosen Pairs of Related Ranked Means: Dunn's Test

## Overview

After a **Friedman test** finds that related measurements differ by rank, pairwise comparisons ask which pairs differ. **Dunn's test** compares each pair's mean ranks with a z statistic from the normal distribution, and Quorum then applies **Bonferroni's correction** for making several comparisons. Quorum runs it when told to correct for chosen pairs.

### Goals

- Name the test both ways: comparing chosen pairs of related ranked means, and Dunn's test for related samples with Bonferroni's correction.
- Read each pair's z as a difference in mean ranks measured against its standard error.
- Set the options that lead Quorum to this test, run it, and read its formal summary.
- Read the output critically: what it reports, what it leaves out, and what a reader would still need.

## Warm up

A report says only: "Weeks 1 and 3 differed significantly, p = .001." List everything you would want to know before trusting that sentence.

### Vocabulary

```csv
Term,Definition
Mean rank,"The average of the ranks a time point received across all the people."
z statistic,"A difference divided by its standard error, compared against the normal distribution."
Bonferroni's correction,"Multiplying each p-value by the number of comparisons, stopping at 1."
Familywise error,"The chance of at least one false alarm among all the comparisons made together."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
GetPairwiseTest,PreparedTest test = design:GetPairwiseTest(frame),"Asks for the test that compares each pair of groups, ready to set options and run."
Nonparametric,test:Nonparametric(true),"Ranks a numerical output and compares the ranks instead of the values."
CorrectForChosenPairs,test:CorrectForChosenPairs(true),"Compares the pairs with Bonferroni's correction, which suits any chosen set of pairs; with ranks, this is Dunn's test."
```

## Explore

### What the Test Is

The test compares related ranked means pairwise, correcting for chosen pairs. Its technical name is **Dunn's test for related samples**, here with Bonferroni's correction, sometimes called the Bonferroni-Dunn test. It follows the Friedman test [1]. Olive Jean Dunn published her rank-sum comparisons in 1964, for independent groups after a Kruskal-Wallis test [2]; the version for related samples applies the same idea to the Friedman test's mean ranks. Janez Demšar's methods paper describes this version, and recommends it mainly for comparing every group with one control group rather than for all pairs [3]. Dunn's 1961 paper is also the standard reference for Bonferroni's correction in comparisons [4].

Quorum runs Dunn's test when `CorrectForChosenPairs(true)` is set; adding `BuildOnSignificantTest(true)` runs the Conover-Iman test instead. Dunn's test neither assumes nor corrects for unequal spreads, so `AssumeEqualVariances` doesn't apply here, and the result's notes say it was ignored if it is set.

### The Equations

Each person's measurements are ranked from 1 to k. For the mean ranks R̄ᵢ and R̄ⱼ of two times, with n people:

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

This is the same z as Nemenyi's test. The difference is the p-value: the two-sided p-value from the normal distribution is multiplied by the number of pairs m = k(k − 1) / 2, and capped at 1:

<math display="block">
  <msub><mi>p</mi><mtext>adjusted</mtext></msub><mo>=</mo>
  <mo>min</mo><mo>(</mo><mn>1</mn><mo>,</mo><mspace width="0.2em"/><mi>m</mi><mo>·</mo><mi>p</mi><mo>)</mo>
</math>

### Running It

The data set RecallOverWeeks is imaginary: 25 people, each with a `recall` score in each of four weeks. The code below asks for the pairwise test, sets it to compare ranks, and sets the option that leads to Dunn's test.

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
test:CorrectForChosenPairs(true)
TestResult result = test:Run()
output result:GetFormalSummary()
```

Its output is one paragraph, one clause for each pair. It begins:

> Pairwise comparisons with Dunn's test with a Bonferroni correction showed that Week1 and Week2 did not differ significantly (difference = 0.50, z = 1.37, p = 1.000); Week1 and Week3 differed significantly (difference = 1.34, z = 3.67, p = .001);

Here each difference is a difference in mean ranks, and each p is already multiplied by six. z is compared with the normal distribution, so it has no degrees of freedom. A p of 1.000 means the multiplied p-value reached the cap of 1. By hand: for Week1 and Week3, z ≈ 1.34 / 0.365 ≈ 3.67, the two-sided p-value is about .00024, and 6 × .00024 ≈ .0015.

## Engage

The goal of this activity is to read the output critically. Work in pairs, on paper or with index cards. Run the program, copy the full formal summary, and answer:

1. **What ran?** Did any check, or a Friedman test, run before the comparisons? How can you tell from the output alone?
2. **What do the numbers mean?** What would a mean-rank difference of 2.00 between Week1 and Week4 mean for a single person? Does it say how many items people forgot?
3. **What is odd?** Find two things in the output a careful reader might question (for example, p = 1.000, or a difference given in mean ranks rather than in items recalled).
4. **What is missing?** List what a reader needs that the p-values don't give: for example, each week's median, an effect size, or how many people were measured.
5. **What would make it untrustworthy?** Choose one: people with missing weeks, people measured in different orders, or the analyst trying several pairwise tests and reporting the one with the most significant pairs. Explain why.

Then discuss: Bonferroni's correction is simple and makes few assumptions, and it is often described as conservative. What does that mean for a pair whose p-value lands just above .05, a cut-off that is itself a convention?

## Wrap up

Dunn's test compares related measurements by mean ranks with the same z statistic as Nemenyi's test, and Quorum applies Bonferroni's correction to its p-values. The formal summary gives each pair's difference, z and adjusted p-value. What else would you add before showing it to anyone?

Next: [Comparing Each Pair of Related Ranked Means Separately: Wilcoxon Signed-Rank Tests](../Pairwise/CompareRelatedRankedMeansEachPairSeparately.md).

## References

1. Friedman, M. (1937). [The use of ranks to avoid the assumption of normality implicit in the analysis of variance](https://doi.org/10.1080/01621459.1937.10503522). *Journal of the American Statistical Association, 32*(200), 675–701.
2. Dunn, O. J. (1964). [Multiple comparisons using rank sums](https://doi.org/10.1080/00401706.1964.10490181). *Technometrics, 6*(3), 241–252.
3. Demšar, J. (2006). [Statistical comparisons of classifiers over multiple data sets](https://www.jmlr.org/papers/v7/demsar06a.html). *Journal of Machine Learning Research, 7*, 1–30.
4. Dunn, O. J. (1961). [Multiple comparisons among means](https://doi.org/10.1080/01621459.1961.10482090). *Journal of the American Statistical Association, 56*(293), 52–64.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Pairwise/CompareRelatedRankedMeansForChosenPairsExample.quorum`, data `StudentChoices/Data/RecallOverWeeks.csv` (imaginary). The page's code is that example's `Run` action without its class, with `return test:Run()` split into `TestResult result = test:Run()` and `output result:GetFormalSummary()`.
- **Output:** the quoted sentence is the start of the formal summary in the StudentChoices log ([62/79]), copied exactly, re-checked against the log regenerated 2026-11-30 20:39: z no longer has "(0)" (fixed 2026-11-30); the page's explanation and Engage item 3 were changed to match. It matches R (`References/Pairwise/CompareRelatedRankedMeansForChosenPairsExample.txt`, by formula): statistics 1.3693, 3.6697, 5.4772, 2.3004, 4.1079, 1.8075 and Bonferroni p 1, 0.001457, 2.59e-07, 0.1285, 0.000240, 0.4241, all matching the log. The hand calculation uses R's unadjusted p for Week1 - Week3 (0.000243).
- **"z(0)":** fixed 2026-11-30; the summary prints "z = 3.67".
- **Library check:**
  - `ModelDesign:SetSubjectIdentifier` at `Statistics/Decisions/ModelDesign.quorum:1169`, `AddRepeatedInput` at `:541`, `AddNumericalOutput` at `:238`, `GetPairwiseTest` at `:1645`.
  - `PreparedTest:Nonparametric` at `Statistics/Decisions/PreparedTest.quorum:415`, `CorrectForChosenPairs` at `:197`, `BuildOnSignificantTest` at `:226` (named in the text), `AssumeEqualVariances` at `:394` (named in the text), `Run` at `:441`.
  - `TestResult:GetFormalSummary` at `Results/TestResult.quorum:336`.
  - The result class is `Results/Pairwise/CompareRelatedRankedMeansForChosenPairsResult.quorum`; its comment says `CorrectForChosenPairs(true)` gives Dunn's test after a Friedman test with Bonferroni's correction; `GetStatisticSymbol` returns "z".
  - The equation follows `quorum-language/.../Statistics/Tests/CompareMeansPairwise.quorum:746–763` (same error term as Nemenyi, two-sided normal p, multiplied by the number of tests, capped at 1).
- **Option naming:** "UnequalVariances" remains in the result class and page file name, but `AssumeEqualVariances` no longer chooses Dunn over Conover-Iman (`BuildOnSignificantTest` does) and is ignored here; the page says so. Renaming the class is a decision for the user.
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): [1], [2] and [4] match on authors, year, title, journal, volume, issue and pages. [3] has no DOI; title, author, volume and pages checked on its jmlr.org page.
- **To verify (written from memory):** that Demšar recommends Bonferroni-Dunn mainly for comparisons with a control and Nemenyi for all pairs; "Bonferroni-Dunn" as a common name.
- **Engage answers:**
  1. Only the pairwise comparisons ran; the output has no check or Friedman sentence (compare the Friedman page's output, the StudentChoices log [25/79], where the Friedman result comes first).
  2. Week1's mean rank is 2.00 higher than Week4's on a 1 to 4 scale; for a typical person, Week1 ranked near the top and Week4 near the bottom. It says nothing about the number of items.
  3. p = 1.000 for Week1 and Week2 (the cap after multiplying by six, not certainty of no difference), and differences in mean ranks, which don't say how much recall changed. Others are fine, such as no Friedman sentence.
  4. Medians per week, an effect size, n = 25 people, which correction and why, the Friedman result.
  5. Missing weeks: the Friedman ranks need every person at every week. Order: practice or fatigue effects can be mixed in with time. Trying several tests: the correction no longer controls the false-alarm rate once the test is chosen by its results.
  - Conservative: the correction can make a real difference come out not significant; a p just above .05 is weak evidence either way.
- **Second pass (2026-12-01):** updated stale line numbers.
- **Data table (2026-12-01):** the page now shows RecallOverWeeks.csv (100 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
- **Options renamed (2026-12-01):** the old strict fitted option and `AssumeEqualVariances(false)` were replaced by `CorrectForChosenPairs(true)` alone, which now selects Dunn's test; the overview, code, code table and text follow, and the old `OptionNotes` problem note is removed because the notes now read what the steps used.
