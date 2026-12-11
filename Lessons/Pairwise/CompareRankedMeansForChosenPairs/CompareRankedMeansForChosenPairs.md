# Comparing Chosen Pairs of Ranked Means: Dunn's Test

## Overview

**Dunn's test** compares every pair of groups by their mean ranks, using the normal distribution, and then applies a Bonferroni correction for the number of pairs. It is one of the most widely used follow-ups to a Kruskal-Wallis test. Quorum runs it when a design has a ranked output and a categorical input with three or more groups, and the pairwise test is set to correct for chosen pairs (`CorrectForChosenPairs(true)`).

### Goals

- Name the test both ways: comparing chosen pairs of ranked means, and Dunn's test with a Bonferroni correction.
- Read the z statistic as a difference in mean ranks measured in standard errors.
- Run the test with its options, and read its formal summary.
- Rewrite a formal summary for a general reader without losing accuracy.

## Warm up

A news story says "North Clinic is rated best." The study behind it compared three clinics. What questions would you ask before believing the headline?

### Vocabulary

```csv
Term,Definition
Mean rank,"The average of one group's ranks, when all the values are ranked together."
z statistic,"A difference divided by its standard error, judged against the normal distribution."
Bonferroni correction,"Multiplying each p-value by the number of comparisons, up to 1."
Tie correction,"An adjustment to the standard error when several values share a rank."
Formal summary,"A write-up of a result in the style of the American Psychological Association (APA)."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
GetPairwiseTest,PreparedTest test = design:GetPairwiseTest(frame),"Asks for the test that compares each pair of groups."
CorrectForChosenPairs,test:CorrectForChosenPairs(true),"Compares the pairs with a Bonferroni correction, which suits any chosen set of pairs."
Run,TestResult result = test:Run(),"Runs the pairwise test and returns the result."
```

## Explore

### What the Test Is

The test compares ranked means pairwise. Its technical name is **Dunn's test**. Olive Jean Dunn published it in 1964 [1], as a way to compare pairs of groups after a Kruskal-Wallis test [2]. Three years earlier she had shown how to keep many comparisons honest by dividing the 5% level among them [3], now called the Bonferroni correction; Dunn's test pairs her rank comparisons with that correction. Alexis Dinno explains why Dunn's test is preferred to running a separate rank test on each pair: it keeps the ranks the Kruskal-Wallis test used [4]. Quorum runs Dunn's test when `CorrectForChosenPairs(true)` is set; adding `BuildOnSignificantTest(true)` runs the Conover-Iman test instead. Dunn's test neither assumes nor corrects for unequal spreads, so `AssumeEqualVariances` doesn't apply here, and the result's notes say it was ignored if it is set.

### The Equations

For mean ranks R̄ᵢ and R̄ⱼ, group sizes nᵢ and nⱼ, N values in all, and t values sharing each tied rank:

<math display="block">
  <mi>z</mi><mo>=</mo>
  <mfrac>
    <mrow><msub><mover><mi>R</mi><mo>¯</mo></mover><mi>i</mi></msub><mo>−</mo><msub><mover><mi>R</mi><mo>¯</mo></mover><mi>j</mi></msub></mrow>
    <msqrt>
      <mrow><mo>(</mo>
        <mfrac><mrow><mi>N</mi><mo>(</mo><mi>N</mi><mo>+</mo><mn>1</mn><mo>)</mo></mrow><mn>12</mn></mfrac>
        <mo>−</mo>
        <mfrac><mrow><mo>∑</mo><mo>(</mo><msup><mi>t</mi><mn>3</mn></msup><mo>−</mo><mi>t</mi><mo>)</mo></mrow><mrow><mn>12</mn><mo>(</mo><mi>N</mi><mo>−</mo><mn>1</mn><mo>)</mo></mrow></mfrac>
      <mo>)</mo></mrow>
      <mo>·</mo>
      <mrow><mo>(</mo><mfrac><mn>1</mn><msub><mi>n</mi><mi>i</mi></msub></mfrac><mo>+</mo><mfrac><mn>1</mn><msub><mi>n</mi><mi>j</mi></msub></mfrac><mo>)</mo></mrow>
    </msqrt>
  </mfrac>
</math>

The z value gives a two-sided p-value from the normal distribution. With m pairs, the Bonferroni-adjusted p-value is the smaller of 1 and m times that p-value.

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
TestResult result = test:Run()
output result:GetFormalSummary()
```

The output reports each pair:

> Pairwise comparisons with Dunn's test with a Bonferroni correction showed that North and East differed significantly (difference = 22.07, z = 3.38, p = .002); North and West differed significantly (difference = 16.73, z = 2.57, p = .031); and East and West did not differ significantly (difference = -5.33, z = -0.82, p = 1.000).

The difference is in mean ranks, and z is that difference divided by its standard error, compared with the normal distribution, so it has no degrees of freedom. By hand, for North and East: z = 3.38 gives a two-sided p of about .0007, and 3 × .0007 ≈ .002.

## Engage

The goal of this activity is to report a pairwise result for a general reader. Work in pairs, on paper or with index cards.

1. Rewrite the formal summary above as two or three sentences for a newsletter read by patients. Keep every claim accurate: which clinics differ, which don't, and how sure the test is.
2. Decide what to leave out and what to translate. Should "mean rank" appear? Should z? Should the p-values?
3. The summary says "significantly" when p < .05. That cut-off is a convention. How will you say that East and West "did not differ significantly" without saying they are the same?
4. Trade your version with another pair. Mark any sentence that claims more than the output shows, such as a cause ("North's staff are better") or a size ("much better") the test didn't measure.
5. The data set is imaginary. If it were real, what would a reader need to know about how patients came to each clinic?

## Wrap up

Dunn's test compares mean ranks with the normal distribution and corrects the p-values with Bonferroni's method. When you report it to a general reader, which of its numbers carry the meaning, and which are details for other statisticians?

Next: [Comparing Each Pair of Ranked Means Separately: Pairwise Mann-Whitney U Tests](../Pairwise/CompareRankedMeansEachPairSeparately.md).

## References

1. Dunn, O. J. (1964). [Multiple comparisons using rank sums](https://doi.org/10.1080/00401706.1964.10490181). *Technometrics, 6*(3), 241–252.
2. Kruskal, W. H., & Wallis, W. A. (1952). [Use of ranks in one-criterion variance analysis](https://doi.org/10.1080/01621459.1952.10483441). *Journal of the American Statistical Association, 47*(260), 583–621.
3. Dunn, O. J. (1961). [Multiple comparisons among means](https://doi.org/10.1080/01621459.1961.10482090). *Journal of the American Statistical Association, 56*(293), 52–64.
4. Dinno, A. (2015). [Nonparametric pairwise multiple comparisons in independent groups using Dunn's test](https://doi.org/10.1177/1536867X1501500117). *The Stata Journal, 15*(1), 292–300.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Pairwise/CompareRankedMeansForChosenPairsExample.quorum`, data `StudentChoices/Data/SatisfactionRatings.csv`. The page's code is the example's `Run` action without its class.
- **Output:** the quoted sentence is copied from the StudentChoices log ([58/79]), re-checked against the log regenerated 2026-11-30 20:39: it now prints z without "(0)" (fixed 2026-11-30), and the page no longer explains the "(0)". The p-values are unchanged and still match R. It matches R (`References/Pairwise/CompareRankedMeansForChosenPairsExample.txt`, PMCMRplus `kwAllPairsDunnTest`, Bonferroni): p = 0.00214, 0.0308, 1.000.
- **"z(0)":** fixed 2026-11-30 (Dunn's pairs now have no degrees of freedom), here and on the related-samples Dunn page ([62/79]).
- **Naming:** the result class is still `...UnequalVariancesResult` (and the page keeps that file name), but `AssumeEqualVariances` no longer selects Dunn's test; `CorrectForChosenPairs(true)` does. The page's title doesn't mention variances, and the text says the option doesn't apply. Renaming the class is a decision for the user.
- **Hand calculation:** z = 3.3847 (Log key numbers: statistic = 3.384663); the Dunn and Nemenyi tie-corrected standard errors are algebraically the same (both 6.5196 here), so the z's match the Nemenyi page's; two-sided p = 0.000713, × 3 = 0.00214.
- **Library check:**
  - `ModelDesign:AddCategoricalInput` `ModelDesign.quorum:428`, `AddRankedOutput` `:764`, `GetPairwiseTest` `:1645`.
  - `PreparedTest:CorrectForChosenPairs` `PreparedTest.quorum:197`, `BuildOnSignificantTest` `:226` (named in the text), `AssumeEqualVariances` `:394` (named in the text), `Run` `:441`.
  - `TestResult:GetFormalSummary` `Results/TestResult.quorum:336`.
  - Result class `CompareRankedMeansForChosenPairsResult` (`Results/Pairwise/CompareRankedMeansForChosenPairsResult.quorum:54`, symbol "z" at `:58`, name "Dunn's test" at `:63`).
- **References:** all four checked with `Tools/checkdoi.py` (Crossref, 2026-11-30); all fields match. Crossref gives [4]'s journal as "The Stata Journal: Promoting communications on statistics and Stata"; the page uses the short title.
- **To verify (from memory):** that Dunn's 1961 paper is the origin of the name "Bonferroni correction" in this use; Dinno's argument as summarized (that Dunn's test keeps the pooled Kruskal-Wallis ranks, unlike separate rank-sum tests).
- **Engage answers (sample):**
  1. For example: "Patients rated North Clinic higher than East and West clinics. East and West were not clearly different. These comparisons allow for the fact that three pairs were tested."
  2. Leave out z and probably mean ranks; p-values can go in a note.
  3. "The data did not show a clear difference" rather than "they are the same".
  4. Causes and sizes: the test shows ranks differ, not why, and gives no effect size.
  5. Whether patients chose their clinic, whether the clinics serve different patients, and who answered the survey.
- **Second pass (2026-12-01):** noted that Dunn's test isn't an unequal-variances test. Updated stale line numbers.
- **Data table (2026-12-01):** the page now shows SatisfactionRatings.csv (90 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
- **Options renamed (2026-12-01):** the old strict fitted option and `AssumeEqualVariances(false)` were replaced by `CorrectForChosenPairs(true)` alone, which now selects Dunn's test (`BuildOnSignificantTest(true)` switches to Conover-Iman, and `AssumeEqualVariances` is ignored here, with a note); the overview, goal, code, code table and text follow, and the old `OptionNotes` problem note is removed because the notes now read what the steps used.
