# Comparing Ranked Means Pairwise: Nemenyi's Test

## Overview

A Kruskal-Wallis test can say that several groups' ranks differ, but not which groups. **Nemenyi's test** answers that: it compares every pair of groups by their mean ranks, and controls the chance of a false alarm across all the pairs at once. Quorum runs it when a design has a ranked output and a categorical input with three or more groups, and the program asks for the pairwise test with no options set.

### Goals

- Name the test both ways: comparing ranked means pairwise, and Nemenyi's test.
- Explain why comparing many pairs needs a correction.
- Run the test with `GetPairwiseTest`, and read its formal summary.
- Decide what the "difference" in the output measures, and what it doesn't.

## Warm up

Patients rate three clinics from 1 to 5. If you compare every pair of clinics, how many comparisons is that? If each one has a 5% chance of a false alarm, is the chance of at least one false alarm still 5%?

### Vocabulary

```csv
Term,Definition
Rank,"A value's place when all the values are put in order, from 1 for the smallest."
Mean rank,"The average of one group's ranks."
Tie,"Two or more values that are equal and so share the same average rank."
Multiple comparisons,"Running several tests at once, which raises the chance that at least one is a false alarm."
Adjusted p-value,"A p-value made larger to account for the number of comparisons."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
AddRankedOutput,"design:AddRankedOutput(""rating"")","Names a column whose values are compared by their order, not their size."
GetPairwiseTest,PreparedTest test = design:GetPairwiseTest(frame),"Asks for the test that compares each pair of groups, instead of the overall test."
Run,TestResult result = test:Run(),"Runs the pairwise test and returns the result."
GetFormalSummary,output result:GetFormalSummary(),"Gives the result as a write-up in the style of the American Psychological Association (APA)."
```

## Explore

### What the Test Is

The test compares ranked means pairwise. Its technical name is **Nemenyi's test**. Peter Nemenyi described it in his 1963 doctoral dissertation at Princeton [1], as a distribution-free follow-up to the Kruskal-Wallis test, which William Kruskal and W. Allen Wallis published in 1952 [2]. It plays the role for ranks that Tukey's honestly significant difference (HSD) test plays for means: it compares every pair while holding the chance of any false alarm, across the whole set of pairs, at 5%. Statisticians disagree about how much to correct for multiple comparisons; Perneger argues that corrections are often overused [3], and Bender and Lange describe when they are needed [4].

### The Equations

Every value in all the groups is ranked together. For mean ranks R̄ᵢ and R̄ⱼ of groups i and j, group sizes nᵢ and nⱼ, and N values in all, Quorum's version when there are ties, as in these ratings, is:

<math display="block">
  <msup><mi>χ</mi><mn>2</mn></msup><mo>=</mo>
  <mfrac>
    <msup><mrow><mo>(</mo><msub><mover><mi>R</mi><mo>¯</mo></mover><mi>i</mi></msub><mo>−</mo><msub><mover><mi>R</mi><mo>¯</mo></mover><mi>j</mi></msub><mo>)</mo></mrow><mn>2</mn></msup>
    <mrow>
      <mfrac><mrow><mi>N</mi><mo>(</mo><mi>N</mi><mo>+</mo><mn>1</mn><mo>)</mo></mrow><mn>12</mn></mfrac>
      <mo>·</mo>
      <mrow><mo>(</mo><mfrac><mn>1</mn><msub><mi>n</mi><mi>i</mi></msub></mfrac><mo>+</mo><mfrac><mn>1</mn><msub><mi>n</mi><mi>j</mi></msub></mfrac><mo>)</mo></mrow>
      <mo>·</mo><mi>C</mi>
    </mrow>
  </mfrac>
</math>

Here C is a correction for ties: 1 minus the sum of t³ − t over each set of t tied values, divided by N³ − N. The statistic is compared with a chi-squared distribution with k − 1 degrees of freedom, where k is the number of groups. Because every pair is judged against that same, wider distribution, no separate correction is needed. When there are no ties, Quorum instead compares q = √2·|z| with the studentized range for k groups, the form Tukey's HSD uses.

### Running It

The data set SatisfactionRatings is imaginary: 30 patients at each of three clinics (North, East and West) rate their visit from 1 to 5. With only five possible ratings, there are many ties.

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
TestResult result = test:Run()
output result:GetFormalSummary()
```

The output reports each pair:

> Pairwise comparisons with Nemenyi's test showed that North and East differed significantly (difference = 22.07, p = .003); North and West differed significantly (difference = 16.73, p = .037); and East and West did not differ significantly (difference = -5.33, p = .716).

Here "difference" is the difference between the two groups' mean ranks, out of 90 ranks, not a difference in ratings. By hand, for North and East: the standard error is √(90 · 91 / 12 · 0.934 · (1/30 + 1/30)) ≈ 6.52, so 22.07 / 6.52 ≈ 3.38, and χ² ≈ 3.38² ≈ 11.46. With 2 degrees of freedom, p = e^(−11.46/2) ≈ .003.

## Engage

The goal of this activity is to read a pairwise result critically. Work in pairs, on paper or with index cards. Using the output above, answer:

1. A friend reads "difference = 22.07" as "North's patients rated their visits 22 points higher." What is wrong with that reading? What would you report to describe how far apart the clinics are in ratings?
2. The summary gives no overall test. Which test would usually come first, and what would you do if it found no difference but a pair did?
3. Only five ratings are possible, so most patients share a rank with others. Where in the equation does that matter, and what would happen to the result if the correction were left out?
4. The output says "significantly" when p < .05. That cut-off is a convention. Which pair would you report with the most caution, and why?
5. What would you need to know about how patients were chosen before saying that North gives better care?

## Wrap up

Nemenyi's test compares every pair of groups by mean ranks, with one adjustment covering all the pairs. It tells you which groups' ranks differ; what else does a reader need to know how large and how important those differences are?

Next: [Comparing Ranked Means Pairwise, Building on a Significant Test: The Conover-Iman Test](../Pairwise/CompareRankedMeansPairwiseBuiltOnSignificantTest.md).

## References

1. Nemenyi, P. B. (1963). *Distribution-free multiple comparisons* [Doctoral dissertation, Princeton University].
2. Kruskal, W. H., & Wallis, W. A. (1952). [Use of ranks in one-criterion variance analysis](https://doi.org/10.1080/01621459.1952.10483441). *Journal of the American Statistical Association, 47*(260), 583–621.
3. Perneger, T. V. (1998). [What's wrong with Bonferroni adjustments](https://doi.org/10.1136/bmj.316.7139.1236). *BMJ, 316*(7139), 1236–1238.
4. Bender, R., & Lange, S. (2001). [Adjusting for multiple testing—when and how?](https://doi.org/10.1016/S0895-4356(00)00314-0) *Journal of Clinical Epidemiology, 54*(4), 343–349.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Pairwise/CompareRankedMeansPairwiseExample.quorum`, data `StudentChoices/Data/SatisfactionRatings.csv` (90 rows, 30 per clinic; README row: "only 5 distinct values, so heavy ties"). The page's code is the example's `Run` action without its class, with `test:Run()` stored in a `TestResult` before output.
- **Output:** the quoted sentence is copied from the StudentChoices log ([57/79]). It matches R (`References/Pairwise/CompareRankedMeansPairwiseExample.txt`, PMCMRplus `kwAllPairsNemenyiTest(dist = "Chisquare")`): p = 0.00325, 0.0371, 0.7156. R's Tukey-Kramer version gives slightly different p-values (0.00307, 0.0350, 0.7088); Quorum uses the chi-squared one, as `CompareRankedMeansPairwiseResult.quorum` says.
- **Hand calculation**, from the CSV: mean ranks North 58.43, East 36.37, West 41.70; tie counts 12, 14, 33, 17, 14, so C = 0.9342; standard error 6.5196; z = 3.3847 (the Log's key numbers give statistic = 3.384663); χ² = 11.456; p = e^(−5.728) = 0.00325 (exact for 2 degrees of freedom).
- **Library check:**
  - `ModelDesign:AddCategoricalInput` `ModelDesign.quorum:428`, `AddRankedOutput` `:764`, `GetPairwiseTest` `:1645`.
  - `PreparedTest:Run` `PreparedTest.quorum:441`.
  - `TestResult:GetFormalSummary` `Results/TestResult.quorum:336`.
  - Result class `CompareRankedMeansPairwiseResult` (`Results/Pairwise/CompareRankedMeansPairwiseResult.quorum:49`, report name "Nemenyi's test" at `:53`): no options set gives the default correction, `CorrectForEveryPair`.
- **References:** [2], [3], [4] checked with `Tools/checkdoi.py` (Crossref, 2026-11-30); authors, year, title, journal, volume, issue and pages match. [1] is a dissertation with no DOI and no stable link found; cited without a link.
- **To verify (from memory):** Nemenyi's first name (Peter) and middle initial (B.); the dissertation title and year; the comparison with Tukey's HSD.
- **Engage answers:**
  1. It's a difference in mean ranks (of 90), not in rating points. Report each clinic's median and spread (the Kruskal-Wallis page's summary gives Mdn and IQR), or an effect size.
  2. The Kruskal-Wallis test (H(2) = 12.48, p = .002, Log [24/79]). If the overall test finds nothing, a pairwise "difference" should be treated with caution; many texts run the pairs only after a significant overall test.
  3. The C term in the denominator. Without it, the standard error is larger (C < 1 makes it smaller), so χ² is smaller and the p-values are larger: the test is more conservative.
  4. North and West (p = .037): close to the conventional cut-off.
  5. Whether patients were randomly assigned or chose clinics; who answered the survey; whether the clinics treat different patients.
- **Second pass (2026-12-01):** the page presented the χ² form as Quorum's only version; the library uses it only when there are ties, and otherwise compares q = √2·|z| with the studentized range (quorum-language `CompareMeansPairwise.quorum:676–697`). Spelled out HSD. Updated stale line numbers.
- **Data table (2026-12-01):** the page now shows SatisfactionRatings.csv (90 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
- **Options renamed (2026-12-01):** the page's code sets no option, so only the review notes changed: the default is now named `CorrectForEveryPair` (the old lenient fitted name is gone), and `Run`'s line number is current.
