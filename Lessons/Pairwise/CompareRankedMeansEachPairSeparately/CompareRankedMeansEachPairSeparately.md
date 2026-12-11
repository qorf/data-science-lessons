# Comparing Each Pair of Ranked Means Separately: Pairwise Mann-Whitney U Tests

## Overview

The simplest way to compare every pair of groups by ranks is to run a separate **Mann-Whitney U test** on each pair, as if the other groups weren't there, and then correct the p-values for the number of pairs. Quorum calls this testing each pair separately. It runs when a design has a ranked output and a categorical input with three or more groups, and the pairwise test is set to `TestEachPairSeparately(true)`.

### Goals

- Name the test both ways: comparing each pair of ranked means separately, and pairwise Mann-Whitney U tests with a Bonferroni correction.
- Explain the difference between testing each pair separately and a fitted pairwise comparison.
- Run the test with its option, and read its formal summary.
- Choose between pairwise Mann-Whitney tests and Dunn's test for a described study.

## Warm up

Three runners race. You could rank all three in one race, or hold three separate two-person races. Could the two ways give different answers about who is faster? Which way uses more information?

### Vocabulary

```csv
Term,Definition
U statistic,"For two groups, how many times a value from one group comes before a value from the other."
Testing each pair separately,"Testing each pair on its own, using only that pair's data."
Fitted comparison,"Comparing pairs using information from all the groups together, as Dunn's and Nemenyi's tests do."
Bonferroni correction,"Multiplying each p-value by the number of comparisons, up to 1."
Normal approximation,"Using the normal distribution to estimate a p-value instead of counting every possible ordering."
Rosenthal's r,"An effect size for a rank test: z divided by the square root of the number of values."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
GetPairwiseTest,PreparedTest test = design:GetPairwiseTest(frame),"Asks for the test that compares each pair of groups."
TestEachPairSeparately,test:TestEachPairSeparately(true),"Tests each pair on its own, then applies a Bonferroni correction."
Run,TestResult result = test:Run(),"Runs the pairwise test and returns the result."
GetFormalSummary,output result:GetFormalSummary(),"Gives the result as a write-up in the style of the American Psychological Association (APA)."
```

## Explore

### What the Test Is

The test compares each pair of ranked means separately. Its technical name is **pairwise Mann-Whitney U tests with a Bonferroni correction**. Frank Wilcoxon introduced the rank-sum test for two groups in 1945 [1], and Henry Mann and Donald Whitney extended it in 1947 [2]; it is often called the Wilcoxon-Mann-Whitney test. The correction, dividing the 5% level among the comparisons, is the one Olive Jean Dunn described in 1961 [3]. Running separate tests has a cost: each pair is re-ranked on its own, so the pairs no longer share the ranks the Kruskal-Wallis test used, which is the reason Dinno gives for preferring Dunn's test after a Kruskal-Wallis test [4].

### The Equations

For a pair of groups with sizes n₁ and n₂, rank the two groups' values together, and let R₁ be the sum of the first group's ranks:

<math display="block">
  <msub><mi>U</mi><mn>1</mn></msub><mo>=</mo>
  <msub><mi>R</mi><mn>1</mn></msub><mo>−</mo>
  <mfrac><mrow><msub><mi>n</mi><mn>1</mn></msub><mo>(</mo><msub><mi>n</mi><mn>1</mn></msub><mo>+</mo><mn>1</mn><mo>)</mo></mrow><mn>2</mn></mfrac>
</math>

If the groups didn't differ, U would be near n₁n₂ / 2. Quorum turns U into a z value with the normal approximation, a correction for ties and a continuity correction, then multiplies each p-value by the number of pairs, up to 1.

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
test:TestEachPairSeparately(true)
TestResult result = test:Run()
output result:GetFormalSummary()
```

The output reports each pair:

> Pairwise comparisons with Mann-Whitney U tests with a Bonferroni correction showed that North and East differed significantly (U = 223.50, p = .002, r = .45); North and West differed significantly (U = 288.50, p = .041, r = .32); and East and West did not differ significantly (U = 402.50, p = 1.000, r = .09).

Each p-value has already been multiplied by 3, the number of pairs; a value of 1.000 was capped there. U is the smaller of the pair's two U values, and r is Rosenthal's r for the pair. For North and East, U = 223.5 is far below the 450 (30 × 30 / 2) expected if the clinics didn't differ. By hand: the adjusted p before rounding is .0016, so the unadjusted p is about .0016 / 3 ≈ .0005, which goes with z ≈ 3.46, so r ≈ 3.46 / √60 ≈ .45.

Quorum uses the normal approximation for every pair, even when the groups are tiny. With very small groups, an exact p-value would be more accurate.

## Engage

The goal of this activity is to choose between two ways of comparing pairs. Work in pairs, on paper or with index cards. On the same data, Dunn's test with a Bonferroni correction gives p = .002, .031 and 1.000. Pairwise Mann-Whitney tests give p = .002, .041 and 1.000.

For each study below, argue for pairwise Mann-Whitney tests or for Dunn's test, and give your reason:

1. A Kruskal-Wallis test across four clinics was significant, and the team now wants to know which clinics differ.
2. Before collecting any data, a team planned to compare only two of the four clinics, the two that changed their booking system.
3. Three classes rate a lesson; one class has only 6 students.
4. A reviewer asks for each pair to be tested exactly as a reader could check it with a two-group test.

Then discuss:
- Why do the two methods give different p-values for North and West, when both use ranks and both use Bonferroni's correction?
- In study 2, is a correction for multiple comparisons still needed if only one comparison was planned?

## Wrap up

Pairwise Mann-Whitney tests compare each pair on its own and then correct for the number of pairs. They are easy to check, but they set aside the shared ranking that the fitted tests use. When does that simplicity matter more than consistency with the overall test?

Next: [Comparing Related Ranked Means Pairwise: Nemenyi's Test](../Pairwise/CompareRelatedRankedMeansPairwise.md).

## References

1. Wilcoxon, F. (1945). [Individual comparisons by ranking methods](https://doi.org/10.2307/3001968). *Biometrics Bulletin, 1*(6), 80–83.
2. Mann, H. B., & Whitney, D. R. (1947). [On a test of whether one of two random variables is stochastically larger than the other](https://doi.org/10.1214/aoms/1177730491). *The Annals of Mathematical Statistics, 18*(1), 50–60.
3. Dunn, O. J. (1961). [Multiple comparisons among means](https://doi.org/10.1080/01621459.1961.10482090). *Journal of the American Statistical Association, 56*(293), 52–64.
4. Dinno, A. (2015). [Nonparametric pairwise multiple comparisons in independent groups using Dunn's test](https://doi.org/10.1177/1536867X1501500117). *The Stata Journal, 15*(1), 292–300.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Pairwise/CompareRankedMeansEachPairSeparatelyExample.quorum`, data `StudentChoices/Data/SatisfactionRatings.csv`. The page's code is the example's `Run` action without its class.
- **Output:** the quoted sentence is copied from the StudentChoices log ([60/79]), re-checked against the log regenerated 2026-11-30 20:39: each pair now prints U and r (fixed 2026-11-30), and the page explains both. The p-values are unchanged. It matches R (`References/Pairwise/CompareRankedMeansEachPairSeparatelyExample.txt`, `pairwise.wilcox.test(exact = FALSE)`, normal approximation with continuity correction, Bonferroni): p = 0.00161, 0.0412, 1.000. Dunn's p-values in Engage are from Log [58/79].
- **U = 223.5:** from the Log's key numbers (statistic = 223.5). I checked it from the CSV: within North and East, R(North) = 1141.5, U(North) = 676.5, U(East) = 223.5; the library reports the smaller U for each pair (also 288.5 and 402.5). The formal summary used to leave U out; fixed 2026-11-30. R's reference has no U or r: r = .45, .32, .09 match my hand check from R's unadjusted p (z = qnorm(1 − p/2): .001610/3 gives z = 3.46, r = .447; .04119/3 gives z = 2.46, r = .318) and, for East–West, from U (z ≈ (450 − 402.5 − 0.5) / 67.6 ≈ 0.70 without the tie correction, r ≈ .09).
- **Known limit stated on the page:** Mann-Whitney uses the normal approximation even for tiny samples.
- **Library check:**
  - `ModelDesign:AddCategoricalInput` `ModelDesign.quorum:428`, `AddRankedOutput` `:764`, `GetPairwiseTest` `:1645`.
  - `PreparedTest:TestEachPairSeparately` `PreparedTest.quorum:209`, `Run` `:441`.
  - `TestResult:GetFormalSummary` `Results/TestResult.quorum:336`.
  - Result class `CompareRankedMeansEachPairSeparatelyResult` (`Results/Pairwise/CompareRankedMeansEachPairSeparatelyResult.quorum:51`, name "Mann-Whitney U tests" at `:55`).
- **References:** all four checked with `Tools/checkdoi.py` (Crossref, 2026-11-30); fields match. Crossref gives only the first page (80) for [1]; the last page, 83, is from memory.
- **To verify (from memory):** Mann and Whitney "extended" Wilcoxon's test (to unequal group sizes and a different statistic); Dinno's argument as summarized.
- **Engage answers (sample):**
  1. Dunn's test: it follows the Kruskal-Wallis test and keeps its ranks.
  2. A single Mann-Whitney test on the planned pair; with one planned comparison, many would not correct. (Quorum's pairwise test would test all pairs; the planned test is `CompareTwoRankedMeans` on the two clinics.)
  3. Either has trouble; pairwise Mann-Whitney in Quorum uses the normal approximation even at 6, so an exact test would be better. Worth noting the limit.
  4. Pairwise Mann-Whitney: each pair can be re-run by a reader as a two-group test.
  - Discussion: the pairwise test re-ranks only the two groups, and estimates the spread from them alone; Dunn's uses all 90 ranks.
- **Second pass (2026-12-01):** the hand calculation divided the rounded .002 by 3 (≈ .00067, which gives z ≈ 3.40); it now uses the unrounded adjusted p, .0016098 (Log [60/79] key numbers). Updated stale line numbers.
- **Data table (2026-12-01):** the page now shows SatisfactionRatings.csv (90 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
- **Options renamed (2026-12-01):** `UseStrictUnfittedApproach` became `TestEachPairSeparately`; the overview, goals, vocabulary ("Testing each pair separately" and "Fitted comparison" replace the two "approach" terms), code and code table follow. Dunn's p-values in Engage are still from [58/79], which is now the `CorrectForChosenPairs(true)` example.
