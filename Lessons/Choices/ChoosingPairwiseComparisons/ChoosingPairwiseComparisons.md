# Choosing Pairwise Comparisons: Every Pair, Chosen Pairs, or Building on a Significant Test

## Overview

After a test finds that three or more groups differ, **pairwise comparisons** ask which pairs of groups differ. Every pair is its own test, so the more pairs, the greater the chance of a false alarm somewhere, and each method corrects for that in its own way. Quorum lets a program choose how, with a few options on the test: correct for every pair, correct for chosen pairs, test each pair separately, and, for ranks, build on a significant overall test. This page collects them in one table.

### Goals

- Name the three corrections by what they are for, and the tests each one gives for means and for ranks.
- Explain why comparing many pairs needs a correction at all.
- Decide when to build on a significant overall test, and what that does and doesn't add.
- Read Quorum's notes when an option doesn't apply.

## Warm up

A class compares four teaching methods, which makes six pairs. If each pair is tested at the .05 level, and the methods really don't differ, how likely is at least one "significant" pair? What could you do about it?

### Vocabulary

```csv
Term,Definition
Pairwise comparison,"A test of one pair of groups, run after a test of all the groups together."
Family-wise error,"The chance of at least one false alarm across a whole set of comparisons."
Correction,"A way of adjusting the comparisons so the family-wise error stays near .05."
Bonferroni's correction,"Multiplying each pair's p-value by the number of pairs, which works for any set of comparisons."
Mean rank,"The average position of a group's values when every value in the study is put in order."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
CorrectForEveryPair,test:CorrectForEveryPair(true),"Uses a correction built for comparing every pair. This is the default for means and ranks."
CorrectForChosenPairs,test:CorrectForChosenPairs(true),"Uses Bonferroni's correction, which suits any chosen set of pairs. Quorum still compares every pair."
TestEachPairSeparately,test:TestEachPairSeparately(true),"Runs a separate two-group test for each pair, then Bonferroni's correction."
BuildOnSignificantTest,test:BuildOnSignificantTest(true),"For ranks, with CorrectForChosenPairs: measures each pair against the ranks the overall test left unexplained. Meant to follow a significant overall test."
```

## Explore

### What the Options Are

There are two decisions, and each option answers one question.

**The correction: "Am I comparing every pair, or a few chosen pairs?"** John Tukey built a correction for comparing every pair, Tukey's honestly significant difference (HSD), judging each difference against the studentized range, the spread of the largest difference among several groups [1]. It controls false alarms across all the pairs without overcorrecting. Olive Jean Dunn showed in 1961 that dividing the .05 level among the comparisons, now called Bonferroni's correction, controls false alarms for any set of tests [2]. It is simple and general, but stricter than it needs to be when every pair is compared. Quorum compares every pair either way and corrects for all of them; "chosen pairs" names what Bonferroni's correction is suited to, not a way to pick the pairs. A third way runs each pair as its own two-group test and then applies Bonferroni's correction.

**For ranks, the error: "Did the overall test already find a difference?"** After a Kruskal-Wallis test, Dunn's test compares two groups' mean ranks against the spread ranks would have if the groups didn't differ [3]. W. J. Conover and Ronald Iman measured that spread from the data instead, leaving out what the overall test explained [4]. When the overall test is significant, that error is smaller, so their test finds differences more readily. It answers the same question as Dunn's test, with the same correction, and is meant to follow a significant overall test. Neither test assumes or corrects for unequal spreads. Alexis Dinno compares these follow-ups and explains why Dunn's test is the common choice [5].

Together:

```csv
Options,Numerical output,Ranked output (after Kruskal-Wallis),"Ranked output, related (after Friedman)"
"none, or CorrectForEveryPair",Tukey's HSD,Nemenyi's test,"Nemenyi's test, related"
"CorrectForEveryPair, AssumeEqualVariances(false)",Games-Howell,"Nemenyi's test, with a note that AssumeEqualVariances was ignored","Nemenyi's test, related, with the same note"
CorrectForChosenPairs,"estimated marginal means, Bonferroni","Dunn's test, Bonferroni","Dunn's test, related, Bonferroni"
"CorrectForChosenPairs, BuildOnSignificantTest","estimated marginal means, with a note that BuildOnSignificantTest was ignored","the Conover-Iman test, Bonferroni","the Conover-Iman test, related, Bonferroni"
TestEachPairSeparately,"t-tests with a pooled standard deviation, Bonferroni","Mann-Whitney U tests, Bonferroni","Wilcoxon signed-rank tests, Bonferroni"
"TestEachPairSeparately, AssumeEqualVariances(false)","Welch's t-tests, Bonferroni","Mann-Whitney U tests, with a note that AssumeEqualVariances was ignored","Wilcoxon signed-rank tests, with the same note"
```

When an option changes nothing about the tests that run, the result's notes say it was ignored. An option counts as used if the test or any step after it used it, so `CorrectForChosenPairs` set on a Kruskal-Wallis test reaches the pairwise comparisons that follow it.

### The Equations

Bonferroni's correction multiplies each pair's p-value by the number of pairs m, capped at 1:

<math display="block">
  <msub><mi>p</mi><mtext>adjusted</mtext></msub><mo>=</mo>
  <mo>min</mo><mo>(</mo><mn>1</mn><mo>,</mo><mi>m</mi><mo>×</mo><mi>p</mi><mo>)</mo>
</math>

For ranks, Dunn's test and the Conover-Iman test both divide the difference between two groups' mean ranks, R̄ᵢ − R̄ⱼ, by an error. With S² the variance of all N ranks (which accounts for ties), and nᵢ and nⱼ the group sizes, Dunn's error is:

<math display="block">
  <msqrt>
    <msup><mi>S</mi><mn>2</mn></msup>
    <mo>(</mo><mfrac><mn>1</mn><msub><mi>n</mi><mi>i</mi></msub></mfrac><mo>+</mo><mfrac><mn>1</mn><msub><mi>n</mi><mi>j</mi></msub></mfrac><mo>)</mo>
  </msqrt>
</math>

The Conover-Iman test multiplies S² by a factor that uses H, the Kruskal-Wallis statistic, and k, the number of groups:

<math display="block">
  <msqrt>
    <msup><mi>S</mi><mn>2</mn></msup>
    <mo>×</mo>
    <mfrac><mrow><mi>N</mi><mo>−</mo><mn>1</mn><mo>−</mo><mi>H</mi></mrow><mrow><mi>N</mi><mo>−</mo><mi>k</mi></mrow></mfrac>
    <mo>(</mo><mfrac><mn>1</mn><msub><mi>n</mi><mi>i</mi></msub></mfrac><mo>+</mo><mfrac><mn>1</mn><msub><mi>n</mi><mi>j</mi></msub></mfrac><mo>)</mo>
  </msqrt>
</math>

The larger H is, the smaller the factor, and the smaller the error. That is what building on a significant test means. Dunn's test compares its ratio with the normal distribution (z), and the Conover-Iman test with the t distribution on N − k degrees of freedom.

### Running It

The data set SatisfactionRatings is imaginary: 90 patients, 30 at each of three clinics, each rating their visit from 1 to 5. The program below compares the clinics pair by pair, correcting for chosen pairs and building on the Kruskal-Wallis test.

<details>
<summary>The data: SatisfactionRatings.csv, 90 rows, columns patient, clinic, rating and returns</summary>
<div role="region" aria-label="SatisfactionRatings data table" tabindex="0" style="max-height: 20em; overflow: auto;">
<table>
<caption>SatisfactionRatings.csv (imaginary): 90 rows</caption>
<thead><tr><th scope="col">patient</th><th scope="col">clinic</th><th scope="col">rating</th><th scope="col">returns</th></tr></thead>
<tbody>
<tr><td>C01</td><td>North</td><td>5</td><td>3</td></tr>
<tr><td>C02</td><td>North</td><td>3</td><td>4</td></tr>
<tr><td>C03</td><td>North</td><td>4</td><td>2</td></tr>
<tr><td>C04</td><td>North</td><td>5</td><td>4</td></tr>
<tr><td>C05</td><td>North</td><td>4</td><td>4</td></tr>
<tr><td>C06</td><td>North</td><td>4</td><td>6</td></tr>
<tr><td>C07</td><td>North</td><td>4</td><td>5</td></tr>
<tr><td>C08</td><td>North</td><td>3</td><td>2</td></tr>
<tr><td>C09</td><td>North</td><td>4</td><td>5</td></tr>
<tr><td>C10</td><td>North</td><td>4</td><td>3</td></tr>
<tr><td>C11</td><td>North</td><td>3</td><td>2</td></tr>
<tr><td>C12</td><td>North</td><td>2</td><td>1</td></tr>
<tr><td>C13</td><td>North</td><td>4</td><td>5</td></tr>
<tr><td>C14</td><td>North</td><td>2</td><td>2</td></tr>
<tr><td>C15</td><td>North</td><td>4</td><td>5</td></tr>
<tr><td>C16</td><td>North</td><td>3</td><td>3</td></tr>
<tr><td>C17</td><td>North</td><td>5</td><td>3</td></tr>
<tr><td>C18</td><td>North</td><td>3</td><td>1</td></tr>
<tr><td>C19</td><td>North</td><td>5</td><td>4</td></tr>
<tr><td>C20</td><td>North</td><td>5</td><td>6</td></tr>
<tr><td>C21</td><td>North</td><td>2</td><td>3</td></tr>
<tr><td>C22</td><td>North</td><td>5</td><td>5</td></tr>
<tr><td>C23</td><td>North</td><td>4</td><td>4</td></tr>
<tr><td>C24</td><td>North</td><td>5</td><td>5</td></tr>
<tr><td>C25</td><td>North</td><td>3</td><td>3</td></tr>
<tr><td>C26</td><td>North</td><td>3</td><td>1</td></tr>
<tr><td>C27</td><td>North</td><td>3</td><td>4</td></tr>
<tr><td>C28</td><td>North</td><td>3</td><td>1</td></tr>
<tr><td>C29</td><td>North</td><td>4</td><td>2</td></tr>
<tr><td>C30</td><td>North</td><td>3</td><td>2</td></tr>
<tr><td>C31</td><td>East</td><td>1</td><td>0</td></tr>
<tr><td>C32</td><td>East</td><td>1</td><td>0</td></tr>
<tr><td>C33</td><td>East</td><td>2</td><td>3</td></tr>
<tr><td>C34</td><td>East</td><td>3</td><td>4</td></tr>
<tr><td>C35</td><td>East</td><td>2</td><td>2</td></tr>
<tr><td>C36</td><td>East</td><td>2</td><td>1</td></tr>
<tr><td>C37</td><td>East</td><td>2</td><td>2</td></tr>
<tr><td>C38</td><td>East</td><td>2</td><td>3</td></tr>
<tr><td>C39</td><td>East</td><td>1</td><td>0</td></tr>
<tr><td>C40</td><td>East</td><td>4</td><td>2</td></tr>
<tr><td>C41</td><td>East</td><td>5</td><td>1</td></tr>
<tr><td>C42</td><td>East</td><td>3</td><td>1</td></tr>
<tr><td>C43</td><td>East</td><td>5</td><td>4</td></tr>
<tr><td>C44</td><td>East</td><td>2</td><td>0</td></tr>
<tr><td>C45</td><td>East</td><td>3</td><td>1</td></tr>
<tr><td>C46</td><td>East</td><td>3</td><td>3</td></tr>
<tr><td>C47</td><td>East</td><td>1</td><td>0</td></tr>
<tr><td>C48</td><td>East</td><td>4</td><td>4</td></tr>
<tr><td>C49</td><td>East</td><td>3</td><td>3</td></tr>
<tr><td>C50</td><td>East</td><td>3</td><td>2</td></tr>
<tr><td>C51</td><td>East</td><td>3</td><td>5</td></tr>
<tr><td>C52</td><td>East</td><td>3</td><td>1</td></tr>
<tr><td>C53</td><td>East</td><td>5</td><td>4</td></tr>
<tr><td>C54</td><td>East</td><td>3</td><td>4</td></tr>
<tr><td>C55</td><td>East</td><td>1</td><td>2</td></tr>
<tr><td>C56</td><td>East</td><td>3</td><td>3</td></tr>
<tr><td>C57</td><td>East</td><td>3</td><td>2</td></tr>
<tr><td>C58</td><td>East</td><td>3</td><td>1</td></tr>
<tr><td>C59</td><td>East</td><td>2</td><td>1</td></tr>
<tr><td>C60</td><td>East</td><td>2</td><td>2</td></tr>
<tr><td>C61</td><td>West</td><td>1</td><td>2</td></tr>
<tr><td>C62</td><td>West</td><td>1</td><td>2</td></tr>
<tr><td>C63</td><td>West</td><td>3</td><td>1</td></tr>
<tr><td>C64</td><td>West</td><td>3</td><td>1</td></tr>
<tr><td>C65</td><td>West</td><td>4</td><td>3</td></tr>
<tr><td>C66</td><td>West</td><td>5</td><td>4</td></tr>
<tr><td>C67</td><td>West</td><td>2</td><td>2</td></tr>
<tr><td>C68</td><td>West</td><td>2</td><td>2</td></tr>
<tr><td>C69</td><td>West</td><td>3</td><td>4</td></tr>
<tr><td>C70</td><td>West</td><td>5</td><td>5</td></tr>
<tr><td>C71</td><td>West</td><td>3</td><td>1</td></tr>
<tr><td>C72</td><td>West</td><td>3</td><td>2</td></tr>
<tr><td>C73</td><td>West</td><td>4</td><td>2</td></tr>
<tr><td>C74</td><td>West</td><td>4</td><td>4</td></tr>
<tr><td>C75</td><td>West</td><td>1</td><td>1</td></tr>
<tr><td>C76</td><td>West</td><td>3</td><td>3</td></tr>
<tr><td>C77</td><td>West</td><td>3</td><td>2</td></tr>
<tr><td>C78</td><td>West</td><td>3</td><td>1</td></tr>
<tr><td>C79</td><td>West</td><td>1</td><td>1</td></tr>
<tr><td>C80</td><td>West</td><td>2</td><td>0</td></tr>
<tr><td>C81</td><td>West</td><td>5</td><td>5</td></tr>
<tr><td>C82</td><td>West</td><td>5</td><td>6</td></tr>
<tr><td>C83</td><td>West</td><td>3</td><td>2</td></tr>
<tr><td>C84</td><td>West</td><td>1</td><td>0</td></tr>
<tr><td>C85</td><td>West</td><td>1</td><td>0</td></tr>
<tr><td>C86</td><td>West</td><td>3</td><td>4</td></tr>
<tr><td>C87</td><td>West</td><td>1</td><td>0</td></tr>
<tr><td>C88</td><td>West</td><td>3</td><td>3</td></tr>
<tr><td>C89</td><td>West</td><td>4</td><td>5</td></tr>
<tr><td>C90</td><td>West</td><td>4</td><td>2</td></tr>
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
frame:Load("SatisfactionRatings.csv")
ModelDesign design
design:AddCategoricalInput("clinic")
design:AddRankedOutput("rating")
PreparedTest test = design:GetPairwiseTest(frame)
test:CorrectForChosenPairs(true)
test:BuildOnSignificantTest(true)
TestResult result = test:Run()
output result:GetFormalSummary()
```

Its output reports the test:

> Pairwise comparisons with the Conover-Iman test with a Bonferroni correction showed that North and East differed significantly (difference = 22.07, t(87) = 3.61, p = .002); North and West differed significantly (difference = 16.73, t(87) = 2.74, p = .023); and East and West did not differ significantly (difference = -5.33, t(87) = -0.87, p = 1.000).

Here each difference is between two clinics' mean ranks, t(87) is the t statistic on 90 − 3 = 87 degrees of freedom, and each p-value has already been multiplied by 3, the number of pairs.

By hand: the Kruskal-Wallis test gave H = 12.48, so the factor is (90 − 1 − 12.48) / 87 ≈ 0.88. The variance of the ranks is S² ≈ 637.6. Dunn's error for two clinics of 30 is √(637.6 × 2/30) ≈ 6.52, and the Conover-Iman error is √(637.6 × 0.88 × 2/30) ≈ 6.12. For North and East, 22.07 / 6.52 ≈ 3.38 is Dunn's z, and 22.07 / 6.12 ≈ 3.61 is the Conover-Iman t.

The three corrections for ranks, on the same data, for North and West:

```csv
Code,Test,Adjusted p
test:CorrectForEveryPair(true),Nemenyi's test,.037
test:CorrectForChosenPairs(true),Dunn's test,.031
"test:CorrectForChosenPairs(true) and test:BuildOnSignificantTest(true)",the Conover-Iman test,.023
```

All three find the same pairs significant here. They differ in how confidently, and a pair near the .05 line is where the choice can matter.

## Engage

The goal of this activity is to choose the pairwise comparisons that fit a study and to defend the choice. Work in pairs, on paper or with index cards. For each imaginary study, write the option lines you would add after `GetPairwiseTest` or `GetPreparedTest`, and one sentence of reasons:

1. A school compares four reading programs on a test score and wants to know which programs differ from which.
2. The same school planned, before collecting data, to compare only the new program with each of the three old ones.
3. Patients at five clinics rate their visits from 1 to 5. The Kruskal-Wallis test is significant, H(4) = 21.3, and the team wants the most sensitive follow-up the design allows.
4. The same ratings, but the Kruskal-Wallis test isn't significant, p = .21. A colleague suggests `BuildOnSignificantTest(true)` "to find something".
5. A researcher adds `AssumeEqualVariances(false)` to a comparison of ranks because the clinics' ratings are spread differently, and expects a different test.

Then discuss:
- Corrections trade false alarms against missed differences. Which mistake would be worse in study 1, and in study 3?
- Every option here reports the same mean-rank differences for ranks. What does changing the option change, and what does it leave alone?

## Wrap up

Pairwise comparisons need a correction because every pair is its own chance of a false alarm. Correct for every pair when all pairs are compared, correct for chosen pairs when you want one simple rule or planned only a few, and test each pair separately when you want ordinary two-group tests. For ranks, building on a significant overall test finds differences more readily, but only makes sense after that test. When a study's question changes from "which pairs?" to "which planned pairs?", which option changes with it?

Next: [All statistics lessons](../README.md).

## References

1. Tukey, J. W. (1994). The problem of multiple comparisons. In H. I. Braun (Ed.), *The collected works of John W. Tukey: Vol. 8. Multiple comparisons, 1948–1983*. Chapman & Hall. (Manuscript written 1953.)
2. Dunn, O. J. (1961). [Multiple comparisons among means](https://doi.org/10.1080/01621459.1961.10482090). *Journal of the American Statistical Association, 56*(293), 52–64.
3. Dunn, O. J. (1964). [Multiple comparisons using rank sums](https://doi.org/10.1080/00401706.1964.10490181). *Technometrics, 6*(3), 241–252.
4. Conover, W. J., & Iman, R. L. (1979). [*Multiple-comparisons procedures* (Informal report LA-7677-MS)](https://doi.org/10.2172/6057803). Los Alamos Scientific Laboratory.
5. Dinno, A. (2015). [Nonparametric pairwise multiple comparisons in independent groups using Dunn's test](https://doi.org/10.1177/1536867X1501500117). *The Stata Journal, 15*(1), 292–300.

---

## Review notes (not part of the page)

- **Why this page exists:** written 2026-12-01 at the user's request, after the pairwise options were renamed by what they are for: `UseLenientFittedApproach` became `CorrectForEveryPair`, `UseStrictFittedApproach` became `CorrectForChosenPairs`, `UseStrictUnfittedApproach` became `TestEachPairSeparately`, and `BuildOnSignificantTest` was added. Before, `AssumeEqualVariances` chose between Dunn's test and the Conover-Iman test, though neither is about variances. The last page of the lessons, after the two Choices pages.
- **Source examples:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Pairwise/CompareRankedMeansPairwiseBuiltOnSignificantTestExample.quorum` (the page's program: `CorrectForChosenPairs` and `BuildOnSignificantTest`), with `CompareRankedMeansPairwiseExample`, `CompareRankedMeansForChosenPairsExample`, `CompareMeansPairwiseExample` and `CompareMeansForChosenPairsExample` for the other numbers. Data `StudentChoices/Data/SatisfactionRatings.csv`.
- **Output:** the quoted sentence is copied from the StudentChoices log [59/79]. The log predates the rename (it ran with `AssumeEqualVariances(true)`), but the test and the output are the same. It matches R (`References/Pairwise/CompareRankedMeansPairwiseBuiltOnSignificantTestExample.txt`). The three-row table's p-values are from [57/79], [58/79] and [59/79]. Regenerate the log to confirm after the code compiles.
- **Hand calculation:** computed from the CSV by script: mean ranks North 58.43, East 36.37, West 41.70; S² = 637.58 (the tie-corrected rank variance, so Dunn's error equals the library's tie-corrected one); H = 12.475 (Log [24/79]: H(2) = 12.48); Dunn's error 6.520, z = 3.385; the Conover-Iman error 6.115, t = 3.609. Both match the log's 3.38 and 3.61.
- **The equations** are the textbook forms; Dunn's error written with S² is the tie-corrected form N(N + 1)/12 − Σ(t³ − t)/(12(N − 1)), which equals S². The Conover-Iman factor (N − 1 − H)/(N − k) is from Conover and Iman [4] (as used by the standard library, `CompareMeansPairwise.quorum` around the "Conover-Iman" branch, and in PMCMRplus's `kwAllPairsConoverTest`), from memory for the source pages.
- **The table** follows `OptionNotesTest.quorum` and the code (`PreparedTest.quorum` options; `TestChooser.quorum` `RunStep` and `OptionNotes`). Two rows were not run through ModelDesign: `CorrectForChosenPairs` for means with `AssumeEqualVariances(false)` is left out of the table on purpose (not traced), and the related rows follow the library's repeated-measures branches.
- **Library check:** `PreparedTest:CorrectForEveryPair` `Statistics/Decisions/PreparedTest.quorum:185`, `CorrectForChosenPairs` `:197`, `TestEachPairSeparately` `:209`, `BuildOnSignificantTest` `:226`, `AssumeEqualVariances` `:394`, `Run` `:441`. `ModelDesign:GetPairwiseTest` `ModelDesign.quorum:1645`, `GetPreparedTest` `:1540`. Line numbers as of 2026-12-01; the code hasn't been compiled since the change.
- **The standard library:** today Compute gets the Conover-Iman test by setting the library's variance flag itself (`TestChooser.quorum`, the ranked pairwise branch of `RunStep`). A library patch that gives `CompareMeansPairwise` its own `BuildOnSignificantTest` is in `plans/Plans/DataScience/PairwiseOptions/` for the user to apply or not; the page doesn't depend on it.
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-12-01): [2], [3], [4] and [5] resolve, and authors, year, title, journal, volume, issue and pages match. [1] is a book with no link, as on the Tukey page. Crossref gives no pages for [4].
- **To verify (from memory):** that Conover and Iman recommend their test only after a significant overall test; Dinno's summary of why Dunn's test is the common choice.
- **Engage kind:** Choose between tests.
- **Engage answers:**
  1. `CorrectForEveryPair(true)` (or nothing): every pair is compared, so Tukey's HSD.
  2. `CorrectForChosenPairs(true)` is the closest fit: Bonferroni's correction is the one built for a planned set. But Quorum compares and corrects for all six pairs, which is stricter than the three planned; correcting over just three (or a comparison with a control group, such as Dunnett's test) isn't in Quorum. A good answer notices the mismatch.
  3. `CorrectForChosenPairs(true)` and `BuildOnSignificantTest(true)`: the overall test is significant, so the Conover-Iman test, with Bonferroni.
  4. No: the overall test isn't significant, so there is nothing to build on; the factor (N − 1 − H)/(N − k) is about 1 or larger, and running it "to find something" is the kind of search the correction exists to prevent. Report the overall result, or use Dunn's test if pairs were planned.
  5. The test doesn't change: Dunn's test and the Conover-Iman test don't assume equal spreads, and the notes say AssumeEqualVariances was ignored. Unequal spreads in ranks need a different method (such as the Brunner-Munzel test), which Quorum doesn't have.
  - Discussion: in study 1 a false alarm could change which program a school buys; in study 3 a missed difference could hide a clinic that needs help. The options change the error and the correction, so the p-values; the differences between mean ranks stay the same.
- **Data table:** SatisfactionRatings in full, generated by script, in the same foldable markup as the other pages (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md` has the WCAG notes).
