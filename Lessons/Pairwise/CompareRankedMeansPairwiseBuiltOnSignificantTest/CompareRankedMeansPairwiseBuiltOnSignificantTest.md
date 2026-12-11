# Comparing Ranked Means Pairwise, Building on a Significant Test: The Conover-Iman Test

## Overview

The **Conover-Iman test** compares every pair of groups by their mean ranks, like Nemenyi's test, but measures each difference against the spread of the ranks found in the data, using the t distribution. Quorum then applies a Bonferroni correction for the number of pairs. It runs when a design has a ranked output and a categorical input with three or more groups, and the pairwise test is set to correct for chosen pairs and to build on a significant overall test (`CorrectForChosenPairs(true)` with `BuildOnSignificantTest(true)`; `CorrectForChosenPairs(true)` alone gives Dunn's test instead). It is meant to follow a significant Kruskal-Wallis test.

### Goals

- Name the test both ways: comparing ranked means pairwise, building on a significant overall test, and the Conover-Iman test with a Bonferroni correction.
- Read the t statistic as a difference in mean ranks measured in units of its standard error.
- Set a pairwise test's options in code, and predict which test they select.
- Compare how three ranked pairwise tests judge the same data.

## Warm up

Two referees grade the same three gymnasts. One is strict and one is lenient. If both agree that the first gymnast beat the second, does it matter which referee you trust? When would it?

### Vocabulary

```csv
Term,Definition
Mean rank,"The average of one group's ranks, when all the values are ranked together."
Bonferroni correction,"Multiplying each p-value by the number of comparisons, up to 1."
Correcting for chosen pairs,"Correcting p-values with Bonferroni's method, which suits any set of pairs chosen in advance."
Building on a significant test,"Measuring each pair's error from the ranks the overall test left unexplained, which is meant for after a significant overall test."
t statistic,"A difference divided by its standard error, judged against the t distribution."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
GetPairwiseTest,PreparedTest test = design:GetPairwiseTest(frame),"Asks for the test that compares each pair of groups."
CorrectForChosenPairs,test:CorrectForChosenPairs(true),"Compares the pairs with a Bonferroni correction, which suits any chosen set of pairs."
BuildOnSignificantTest,test:BuildOnSignificantTest(true),"Measures each pair's error from what the overall test left unexplained, for after a significant overall test."
Run,TestResult result = test:Run(),"Runs the pairwise test and returns the result."
```

## Explore

### What the Test Is

The test compares ranked means pairwise, building on a significant overall test. Its technical name is the **Conover-Iman test**. W. J. Conover and Ronald Iman described it in a 1979 Los Alamos technical report [1], as a follow-up to the Kruskal-Wallis test [2]. It grew from their idea, developed further in 1981, that many rank tests are ordinary tests run on ranks instead of raw values [3]. Quorum multiplies each pair's p-value by the number of pairs, the correction Olive Jean Dunn set out in 1961 [4], now named after Carlo Bonferroni, whose inequality it uses. Quorum runs it when `CorrectForChosenPairs(true)` and `BuildOnSignificantTest(true)` are both set; with `CorrectForChosenPairs(true)` alone it runs Dunn's test. Neither test assumes or corrects for unequal spreads, so `AssumeEqualVariances` doesn't apply here, and the result's notes say it was ignored if it is set. Because the Conover-Iman test borrows what the Kruskal-Wallis test left unexplained, it is meant to follow a significant Kruskal-Wallis test, not to stand in for one.

### The Equations

For mean ranks R̄ᵢ and R̄ⱼ, group sizes nᵢ and nⱼ, N values in all, k groups, the Kruskal-Wallis statistic H, and S², the variance of all the ranks:

<math display="block">
  <mi>t</mi><mo>=</mo>
  <mfrac>
    <mrow><msub><mover><mi>R</mi><mo>¯</mo></mover><mi>i</mi></msub><mo>−</mo><msub><mover><mi>R</mi><mo>¯</mo></mover><mi>j</mi></msub></mrow>
    <msqrt>
      <msup><mi>S</mi><mn>2</mn></msup>
      <mo>·</mo>
      <mfrac><mrow><mi>N</mi><mo>−</mo><mn>1</mn><mo>−</mo><mi>H</mi></mrow><mrow><mi>N</mi><mo>−</mo><mi>k</mi></mrow></mfrac>
      <mo>·</mo>
      <mrow><mo>(</mo><mfrac><mn>1</mn><msub><mi>n</mi><mi>i</mi></msub></mfrac><mo>+</mo><mfrac><mn>1</mn><msub><mi>n</mi><mi>j</mi></msub></mfrac><mo>)</mo></mrow>
    </msqrt>
  </mfrac>
</math>

The degrees of freedom are N − k. The more the groups differ overall (a larger H), the smaller the standard error, so the Conover-Iman test usually finds more differences than Nemenyi's or Dunn's test on the same data.

### Running It

The data set SatisfactionRatings is imaginary: 30 patients at each of three clinics (North, East and West) rate their visit from 1 to 5.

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

The output reports each pair:

> Pairwise comparisons with the Conover-Iman test with a Bonferroni correction showed that North and East differed significantly (difference = 22.07, t(87) = 3.61, p = .002); North and West differed significantly (difference = 16.73, t(87) = 2.74, p = .023); and East and West did not differ significantly (difference = -5.33, t(87) = -0.87, p = 1.000).

The difference is in mean ranks, t(87) is the t statistic with 90 − 3 = 87 degrees of freedom, and each p-value has already been multiplied by 3. A p-value of 1.000 means the multiplied value passed 1 and was capped there.

## Engage

The goal of this activity is to predict how a pairwise test's options change the result. Work in pairs, in the block editor.

1. Remove the line `test:BuildOnSignificantTest(true)`. Before running it, predict: which test will Quorum choose, and will the p-values be larger or smaller? Run it and record the formal summary.
2. Now remove the line `test:CorrectForChosenPairs(true)` as well, so no option is set. Predict, run and record again.
3. Make a table of the three p-values for North and West from your three runs. Which test is most willing to call a difference significant? Use the equations to explain why.
4. The output's "Choice" text, from `result:GetChoice():ToText()`, is the same for all three runs: "pairwise ranked comparisons (Nemenyi, Dunn or Conover)". What decides which of the three Quorum runs?
5. A researcher runs all three tests and reports the one with the smallest p-values. What is wrong with that? When should the choice be made, and why does the Conover-Iman test belong after a significant Kruskal-Wallis test?

## Wrap up

The Conover-Iman test compares mean ranks with the t distribution, using the spread of the ranks and the overall result, then corrects each p-value with Bonferroni's method. Why might two reasonable tests disagree about the same pair, and what should a reader be told about which test was chosen?

Next: [Comparing Chosen Pairs of Ranked Means: Dunn's Test](../Pairwise/CompareRankedMeansForChosenPairs.md).

## References

1. Conover, W. J., & Iman, R. L. (1979). [Multiple-comparisons procedures: Informal report](https://doi.org/10.2172/6057803) (Report LA-7677-MS). Los Alamos Scientific Laboratory.
2. Kruskal, W. H., & Wallis, W. A. (1952). [Use of ranks in one-criterion variance analysis](https://doi.org/10.1080/01621459.1952.10483441). *Journal of the American Statistical Association, 47*(260), 583–621.
3. Conover, W. J., & Iman, R. L. (1981). [Rank transformations as a bridge between parametric and nonparametric statistics](https://doi.org/10.1080/00031305.1981.10479327). *The American Statistician, 35*(3), 124–129.
4. Dunn, O. J. (1961). [Multiple comparisons among means](https://doi.org/10.1080/01621459.1961.10482090). *Journal of the American Statistical Association, 56*(293), 52–64.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Pairwise/CompareRankedMeansPairwiseBuiltOnSignificantTestExample.quorum`, data `StudentChoices/Data/SatisfactionRatings.csv`. The page's code is the example's `Run` action without its class.
- **Output:** the quoted sentence is copied from the StudentChoices log ([59/79]). It matches R (`References/Pairwise/CompareRankedMeansPairwiseBuiltOnSignificantTestExample.txt`, PMCMRplus `kwAllPairsConoverTest`, Bonferroni): p = 0.00154, 0.0226, 1.000. The Choice text quoted in Engage 4 is from the same Log block (identical in [57/79]–[60/79]).
- **Hand calculation** (not on the page), from the CSV: S² = 637.58, H = 12.475 (Log [24/79] gives H(2) = 12.48), standard error √(637.58 · 76.525/87 · 2/30) = 6.115, t = 22.067 / 6.115 = 3.609 (the Log's key numbers give 3.60889).
- **Library check:**
  - `ModelDesign:AddCategoricalInput` `ModelDesign.quorum:428`, `AddRankedOutput` `:764`, `GetPairwiseTest` `:1645`.
  - `PreparedTest:CorrectForChosenPairs` `PreparedTest.quorum:197`, `BuildOnSignificantTest` `:226`, `Run` `:441`.
  - `TestResult:GetFormalSummary` `Results/TestResult.quorum:336`, `GetChoice` `:267`; `TestChoice:ToText` `TestChoice.quorum:100`. Engage 4 uses `GetChoice():ToText()` in an `output` statement, as the library's own example comments do; it doesn't start a statement with a cast.
  - Result class `CompareRankedMeansPairwiseBuiltOnSignificantTestResult` (`Results/Pairwise/CompareRankedMeansPairwiseBuiltOnSignificantTestResult.quorum:54`, symbol "t" at `:58`, name "the Conover-Iman test" at `:63`).
- **References:** [2], [3], [4] checked with `Tools/checkdoi.py` (Crossref, 2026-11-30); all fields match. [1], the technical report, has the DOI 10.2172/6057803, which resolves (Crossref: Conover, Iman, 1979, "Multiple-comparisons procedures. Informal report").
- **To verify (from memory):** the 1979 report's number (LA-7677-MS), title and publisher; that Dunn's 1961 paper is what named the correction after Bonferroni; the claim that Conover-Iman usually finds more differences than Nemenyi or Dunn (true here, and follows from the (N − 1 − H)/(N − k) factor being below 1 when H is large, but stated generally).
- **Engage answers:**
  1. Dunn's test with Bonferroni (Log [58/79], the example with `CorrectForChosenPairs(true)` alone): p = .002, .031, 1.000; larger than Conover-Iman's for North and West.
  2. Nemenyi's test (Log [57/79]): p = .003, .037, .716.
  3. North and West: Conover-Iman .023, Dunn .031, Nemenyi .037. Conover-Iman is most willing: its standard error shrinks with H. Nemenyi judges against χ²(2), which is wider than Bonferroni over 3 pairs here.
  4. The options: no options give Nemenyi (the default, correcting for every pair); `CorrectForChosenPairs` alone gives Dunn; `CorrectForChosenPairs` with `BuildOnSignificantTest` gives Conover-Iman.
  5. Choosing after seeing the results inflates false alarms (it is another hidden multiple comparison). The test should be chosen, and ideally recorded, before the data are analyzed. The Conover-Iman error term shrinks as H grows, so it is meant for after a significant Kruskal-Wallis test (here H(2) = 12.48, Log [24/79]).
- **Second pass (2026-12-01):** the Bonferroni sentence no longer reads as if Dunn named it; the 1981 paper is now "developed further", not the origin; the stale note about [1] having no DOI is corrected. Updated stale line numbers.
- **Data table (2026-12-01):** the page now shows SatisfactionRatings.csv (90 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
- **Options renamed (2026-12-01):** the old strict fitted option and `AssumeEqualVariances(true)` were replaced by `CorrectForChosenPairs(true)` with `BuildOnSignificantTest(true)`, which now selects the Conover-Iman test (`AssumeEqualVariances` no longer chooses between it and Dunn's test and is ignored here, with a note); the code, code table, vocabulary, text, Engage steps 1, 2 and 5 and their answers follow, and the old `OptionNotes` problem note is removed because the notes now read what the steps used.
