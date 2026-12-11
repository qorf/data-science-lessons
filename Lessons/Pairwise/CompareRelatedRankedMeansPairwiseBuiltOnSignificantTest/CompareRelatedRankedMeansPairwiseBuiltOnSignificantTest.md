# Comparing Related Ranked Means Pairwise, Building on a Significant Test: The Conover-Iman Test

## Overview

After a **Friedman test** finds that related measurements differ by rank, pairwise comparisons ask which pairs differ. The **Conover-Iman test** is one way to compare them. Quorum runs it when told to correct for chosen pairs and to build on a significant overall test. It is meant to follow a significant Friedman test. It treats each pair's difference in ranks with a t statistic and then applies **Bonferroni's correction** for making several comparisons.

### Goals

- Name the test both ways: comparing related ranked means pairwise, building on a significant overall test, and the Conover-Iman test for related samples with Bonferroni's correction.
- Read each pair's t as a difference in rank sums measured against its standard error.
- Set the options that lead Quorum to this test, run it, and read its formal summary.
- Report the result accurately for a reader who has never met a rank test.

## Warm up

Two pairwise tests on the same data disagree: one says Week2 and Week3 differ, the other says they don't. Before learning anything about either test, what reasons can you think of for two honest tests to disagree?

### Vocabulary

```csv
Term,Definition
Rank sum,"The total of the ranks a time point received across all the people."
Building on a significant test,"Measuring each pair's error from the ranks the overall test left unexplained, which is meant for after a significant overall test."
Bonferroni's correction,"Multiplying each p-value by the number of comparisons, stopping at 1."
t statistic,"A difference divided by its standard error, compared against the t distribution."
Degrees of freedom,"A count, based on the sample size, that sets the shape of the t distribution."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
GetPairwiseTest,PreparedTest test = design:GetPairwiseTest(frame),"Asks for the test that compares each pair of groups, ready to set options and run."
Nonparametric,test:Nonparametric(true),"Ranks a numerical output and compares the ranks instead of the values."
CorrectForChosenPairs,test:CorrectForChosenPairs(true),"Compares the pairs with Bonferroni's correction, which suits any chosen set of pairs."
BuildOnSignificantTest,test:BuildOnSignificantTest(true),"With ranked pairwise comparisons, picks the Conover-Iman test, for after a significant overall test."
```

## Explore

### What the Test Is

The test compares related ranked means pairwise, building on a significant overall test. Its technical name is the **Conover-Iman test for related samples**, here with Bonferroni's correction. It follows the Friedman test [1]. William Jay Conover and Ronald Iman described it in a 1979 report from the Los Alamos Scientific Laboratory [2]. The idea behind it, which they developed further in 1981, is that many rank tests are ordinary tests such as the t-test applied to ranks instead of values [3]. Because their comparisons don't control the chance of a false alarm across all pairs on their own, Quorum multiplies each p-value by the number of pairs, Bonferroni's correction; Olive Jean Dunn's 1961 paper is the standard reference for using it with comparisons of means [4].

The test uses a t distribution, and its standard error is smaller than Nemenyi's when the Friedman test finds a strong effect, so it tends to find more pairs significant. That is why it is meant to follow a significant Friedman test. Quorum runs it when `CorrectForChosenPairs(true)` and `BuildOnSignificantTest(true)` are both set; with `CorrectForChosenPairs(true)` alone it runs Dunn's test. Neither test assumes or corrects for unequal spreads, so `AssumeEqualVariances` doesn't apply here, and the result's notes say it was ignored if it is set.

### The Equations

Each person's measurements are ranked from 1 to k. For the rank sums Rᵢ and Rⱼ of two times, with n people, A the sum of every squared rank, and Rₘ each time's rank sum:

<math display="block">
  <mi>t</mi><mo>=</mo>
  <mfrac>
    <mrow><msub><mi>R</mi><mi>i</mi></msub><mo>−</mo><msub><mi>R</mi><mi>j</mi></msub></mrow>
    <msqrt>
      <mfrac>
        <mrow><mn>2</mn><mo>(</mo><mi>n</mi><mi>A</mi><mo>−</mo><mo>∑</mo><msubsup><mi>R</mi><mi>m</mi><mn>2</mn></msubsup><mo>)</mo></mrow>
        <mrow><mo>(</mo><mi>n</mi><mo>−</mo><mn>1</mn><mo>)</mo><mo>(</mo><mi>k</mi><mo>−</mo><mn>1</mn><mo>)</mo></mrow>
      </mfrac>
    </msqrt>
  </mfrac>
</math>

The degrees of freedom are (n − 1)(k − 1). Each p-value from the t distribution is then multiplied by the number of pairs, k(k − 1) / 2, and capped at 1.

### Running It

The data set RecallOverWeeks is imaginary: 25 people, each with a `recall` score in each of four weeks. The code below asks for the pairwise test, sets it to compare ranks, and sets the two options that lead to the Conover-Iman test.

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
test:BuildOnSignificantTest(true)
TestResult result = test:Run()
output result:GetFormalSummary()
```

Its output is one paragraph, one clause for each pair. It begins:

> Pairwise comparisons with the Conover-Iman test with a Bonferroni correction showed that Week1 and Week2 did not differ significantly (difference = 12.50, t(72) = 1.87, p = .395); Week1 and Week3 differed significantly (difference = 33.50, t(72) = 5.00, p < .001);

Here each difference is a difference in rank sums, t(72) is the t statistic with 72 degrees of freedom, and each p is already multiplied by six. By hand: the degrees of freedom are (25 − 1)(4 − 1) = 72, and a rank sum is 25 times a mean rank, so the Week1 and Week2 difference of 12.50 is 25 × 0.50.

## Engage

The goal of this activity is to report the result for a general reader without losing accuracy. Work in pairs, on paper or with index cards.

1. Run the program and copy the full formal summary.
2. Write a short paragraph, no more than five sentences, for a school newsletter. It must not use the words "rank sum", "t", "Bonferroni" or "p", but it must stay true to the formal summary.
3. Trade paragraphs with another pair and check each other's against the formal summary:
   - Does it say the data are imaginary?
   - Does it say what was compared: the order of each person's scores across weeks, not the scores themselves?
   - Does it say that six comparisons were made, and that the test allowed for that?
   - Does it claim more than the test shows, such as how much recall dropped, or why?

Then discuss:
- Week2 and Week3 differ here (p = .015) but not with Nemenyi's test (p = .098). How would you mention that, or should a general reader not learn about the second test at all?
- "Significant" here means p < .05, a convention. What word would you use instead for a general reader, and what is lost?

## Wrap up

The Conover-Iman test compares every pair of related measurements by their rank sums with a t statistic, and Quorum applies Bonferroni's correction to it. It tends to find more differences than Nemenyi's test. When a report names only "significant" pairs, what does a reader need to know about which test, and which correction, produced them?

Next: [Comparing Chosen Pairs of Related Ranked Means: Dunn's Test](../Pairwise/CompareRelatedRankedMeansForChosenPairs.md).

## References

1. Friedman, M. (1937). [The use of ranks to avoid the assumption of normality implicit in the analysis of variance](https://doi.org/10.1080/01621459.1937.10503522). *Journal of the American Statistical Association, 32*(200), 675–701.
2. Conover, W. J., & Iman, R. L. (1979). [Multiple-comparisons procedures: Informal report](https://doi.org/10.2172/6057803) (Report LA-7677-MS). Los Alamos Scientific Laboratory.
3. Conover, W. J., & Iman, R. L. (1981). [Rank transformations as a bridge between parametric and nonparametric statistics](https://doi.org/10.1080/00031305.1981.10479327). *The American Statistician, 35*(3), 124–129.
4. Dunn, O. J. (1961). [Multiple comparisons among means](https://doi.org/10.1080/01621459.1961.10482090). *Journal of the American Statistical Association, 56*(293), 52–64.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Pairwise/CompareRelatedRankedMeansPairwiseBuiltOnSignificantTestExample.quorum`, data `StudentChoices/Data/RecallOverWeeks.csv` (imaginary). The page's code is that example's `Run` action without its class, with `return test:Run()` split into `TestResult result = test:Run()` and `output result:GetFormalSummary()`.
- **Output:** the quoted sentence is the start of the formal summary in the StudentChoices log ([63/79]), copied exactly. It matches R (`References/Pairwise/CompareRelatedRankedMeansPairwiseBuiltOnSignificantTestExample.txt`, by formula after Conover 1999): statistics 1.8674, 5.0047, 7.4697, 3.1373, 5.6023, 2.4650 and Bonferroni p 0.3955, 2.30e-05, 8.95e-10, 0.01482, 2.19e-06, 0.09652, all matching the log. The R file also runs PMCMRplus's `frdAllPairsConoverTest`; its note says the library's comments claim PMCMRplus differs, but in that file its p-values agree with the formula's.
- **Library check:**
  - `ModelDesign:SetSubjectIdentifier` at `Statistics/Decisions/ModelDesign.quorum:1169`, `AddRepeatedInput` at `:541`, `AddNumericalOutput` at `:238`, `GetPairwiseTest` at `:1645`.
  - `PreparedTest:Nonparametric` at `Statistics/Decisions/PreparedTest.quorum:415`, `CorrectForChosenPairs` at `:197`, `BuildOnSignificantTest` at `:226`, `AssumeEqualVariances` at `:394` (named in the text), `Run` at `:441`.
  - `TestResult:GetFormalSummary` at `Results/TestResult.quorum:336`.
  - The result class is `Results/Pairwise/CompareRelatedRankedMeansPairwiseBuiltOnSignificantTestResult.quorum`; its comment says `CorrectForChosenPairs(true)` with `BuildOnSignificantTest(true)` gives the Conover-Iman test after a Friedman test with Bonferroni's correction; `GetStatisticSymbol` returns "t".
  - The equation: the standard library computes it as `quorum-language/.../Statistics/Tests/CompareMeansPairwise.quorum:714–741`, with s² = nk(k + 1)/12 and a factor (1 − F/(n(k − 1))) using the Friedman statistic F. That is algebraically the same as the page's textbook form 2(nA − ΣRₘ²)/((n − 1)(k − 1)) when there are no ties within a person; I checked the algebra by hand. These data do have within-person ties (P10 Week1 = Week2, P24 Week2 = Week3, P25 Week3 = Week4), yet the formal name has no "with tie correction", so the library used the untied s² here; the output still matches PMCMRplus `frdAllPairsConoverTest`.
- **Statement "smaller standard error when the Friedman test finds a strong effect":** follows from the factor (1 − F/(n(k − 1))) in the library's formula. In this data every Conover p-value is smaller than Nemenyi's for the same pair, and Week2 and Week3 is significant only here.
- **Option naming:** `BuildOnSignificantTest`, with `CorrectForChosenPairs`, picks Conover-Iman over Dunn; `AssumeEqualVariances` is ignored for ranked pairwise tests, and the page says so. The Friedman test on these data is significant (χ²(3) = 35.82, p < .001, Log [25/79]), so building on it fits here.
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): [1], [3] and [4] match on authors, year, title, journal, volume, issue and pages. [2]'s DOI (10.2172/6057803) resolves at Crossref with authors, year and title "Multiple-comparisons procedures. Informal report"; the report number LA-7677-MS and "Los Alamos Scientific Lab." are from its OSTI page (osti.gov/biblio/6057803).
- **To verify (written from memory):** Conover's full first names "William Jay"; that the 1979 report is where the related-samples version was first described (the library comment cites page 12 of it for this formula).
- **Engage answers (a model paragraph):** "In an imaginary study, 25 people tried to recall a list once a week for four weeks. For each person, the weeks were put in order from best to worst recall, and each pair of weeks was compared, six comparisons in all, with an allowance for making that many. Week 1 differed clearly from Weeks 3 and 4, and Week 2 from Weeks 3 and 4. Weeks 1 and 2, and Weeks 3 and 4, did not differ by the usual standard. The test shows which weeks tend to rank higher, not how many items people forgot or why." Checks: imaginary named; ordering within person; six comparisons; no claim of size or cause. On Week2 and Week3: a careful report names the test chosen in advance, and if another test is mentioned, says it disagrees.
- **Second pass (2026-12-01):** corrected the equation note's "no ties within a person" premise. Updated stale line numbers.
- **Data table (2026-12-01):** the page now shows RecallOverWeeks.csv (100 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
- **Options renamed (2026-12-01):** the old strict fitted option and `AssumeEqualVariances(true)` were replaced by `CorrectForChosenPairs(true)` with `BuildOnSignificantTest(true)`, which now selects the Conover-Iman test; the overview, goal, vocabulary, code, code table and text follow (it is now described as meant for after a significant Friedman test), and the old `OptionNotes` problem note is removed because the notes now read what the steps used.
