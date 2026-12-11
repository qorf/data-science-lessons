# Comparing Category Counts: the Chi-Squared Goodness-of-Fit Test

## Overview

A **goodness-of-fit test** asks whether the counts in a set of categories differ from what we expected by more than chance would explain. Quorum runs it when a design has one categorical output and no inputs. It compares the counts with equal counts: the question is whether every category is equally common.

### Goals

- Name the test both ways: comparing category counts, and Pearson's chi-squared goodness-of-fit test.
- Read chi-squared as a total of how far each count is from the count expected.
- Run the test on a data set with a model design, and read its formal summary.
- Report the result for a general reader without losing accuracy.

## Warm up

A college has four majors. Out of 100 students, 38 chose Biology and 18 chose Engineering. If every major were equally popular, about 25 students would choose each. Is 38 against 18 enough to say the majors really differ in popularity? What else would you want to know?

### Vocabulary

```csv
Term,Definition
Category,"One of a fixed set of labels a value can take, such as Biology or Business."
Observed count,"How many rows of the data fall in a category."
Expected count,"How many rows would fall in a category if the claim being tested were exactly true."
Chi-squared statistic,"The total, over every category, of the squared difference between observed and expected counts, each divided by the expected count."
Degrees of freedom,"How many counts are free to vary once the total is fixed: one fewer than the number of categories."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
AddCategoricalOutput,"design:AddCategoricalOutput(""major"")","Names the column of categories being counted."
Run,TestResult result = design:Run(frame),"Chooses the test that fits the design and the data, runs it, and returns the result."
GetFormalSummary,output result:GetFormalSummary(),"Gives the result as a write-up in the style of the American Psychological Association (APA)."
```

## Explore

### What the Test Is

The test compares category counts with expected counts. Its technical name is **Pearson's chi-squared goodness-of-fit test**. Karl Pearson published it in 1900 as a way to judge whether a set of observed frequencies could reasonably have come from a proposed distribution [1]. For tables of two variables, Ronald Fisher later corrected how the degrees of freedom are counted when the expected counts are estimated from the data's totals [2]. William Cochran's 1954 review is the usual source for when the test's approximation can be trusted, which depends on the expected counts not being too small [3].

### The Equations

For k categories with observed counts O₁ to Oₖ and expected counts E₁ to Eₖ:

<math display="block">
  <msup><mi>χ</mi><mn>2</mn></msup><mo>=</mo>
  <munderover><mo>∑</mo><mrow><mi>i</mi><mo>=</mo><mn>1</mn></mrow><mi>k</mi></munderover>
  <mfrac>
    <msup><mrow><mo>(</mo><msub><mi>O</mi><mi>i</mi></msub><mo>−</mo><msub><mi>E</mi><mi>i</mi></msub><mo>)</mo></mrow><mn>2</mn></msup>
    <msub><mi>E</mi><mi>i</mi></msub>
  </mfrac>
</math>

When every category is expected to be equally common, each Eᵢ is N / k, where N is the total count. The degrees of freedom are k − 1. Quorum also reports an effect size, Cohen's w, which doesn't grow with the sample size [4]:

<math display="block">
  <mi>w</mi><mo>=</mo>
  <msqrt><mfrac><msup><mi>χ</mi><mn>2</mn></msup><mi>N</mi></mfrac></msqrt>
</math>

The larger chi-squared is, the further the counts are from equal. Chi-squared and the degrees of freedom together give the p-value.

### Running It

The data set CourseChoices is imaginary: 100 students, each with a `year` of study and a `major`. This design uses only `major`.

<details>
<summary>The data: CourseChoices.csv, 100 rows, columns student, year and major</summary>
<div role="region" aria-label="CourseChoices data table" tabindex="0" style="max-height: 20em; overflow: auto;">
<table>
<caption>CourseChoices.csv (imaginary): 100 rows</caption>
<thead><tr><th scope="col">student</th><th scope="col">year</th><th scope="col">major</th></tr></thead>
<tbody>
<tr><td>S01</td><td>First</td><td>Engineering</td></tr>
<tr><td>S02</td><td>Third</td><td>Biology</td></tr>
<tr><td>S03</td><td>Second</td><td>Biology</td></tr>
<tr><td>S04</td><td>Third</td><td>Engineering</td></tr>
<tr><td>S05</td><td>Third</td><td>Business</td></tr>
<tr><td>S06</td><td>First</td><td>Education</td></tr>
<tr><td>S07</td><td>First</td><td>Biology</td></tr>
<tr><td>S08</td><td>Second</td><td>Engineering</td></tr>
<tr><td>S09</td><td>Second</td><td>Business</td></tr>
<tr><td>S10</td><td>First</td><td>Business</td></tr>
<tr><td>S11</td><td>First</td><td>Education</td></tr>
<tr><td>S12</td><td>Second</td><td>Business</td></tr>
<tr><td>S13</td><td>First</td><td>Business</td></tr>
<tr><td>S14</td><td>Second</td><td>Business</td></tr>
<tr><td>S15</td><td>First</td><td>Biology</td></tr>
<tr><td>S16</td><td>Third</td><td>Engineering</td></tr>
<tr><td>S17</td><td>Third</td><td>Biology</td></tr>
<tr><td>S18</td><td>First</td><td>Biology</td></tr>
<tr><td>S19</td><td>Second</td><td>Education</td></tr>
<tr><td>S20</td><td>First</td><td>Biology</td></tr>
<tr><td>S21</td><td>Third</td><td>Education</td></tr>
<tr><td>S22</td><td>Third</td><td>Business</td></tr>
<tr><td>S23</td><td>Third</td><td>Engineering</td></tr>
<tr><td>S24</td><td>Third</td><td>Business</td></tr>
<tr><td>S25</td><td>First</td><td>Biology</td></tr>
<tr><td>S26</td><td>Second</td><td>Biology</td></tr>
<tr><td>S27</td><td>First</td><td>Business</td></tr>
<tr><td>S28</td><td>First</td><td>Biology</td></tr>
<tr><td>S29</td><td>Third</td><td>Education</td></tr>
<tr><td>S30</td><td>Second</td><td>Biology</td></tr>
<tr><td>S31</td><td>Second</td><td>Education</td></tr>
<tr><td>S32</td><td>Third</td><td>Engineering</td></tr>
<tr><td>S33</td><td>Third</td><td>Business</td></tr>
<tr><td>S34</td><td>Second</td><td>Business</td></tr>
<tr><td>S35</td><td>First</td><td>Biology</td></tr>
<tr><td>S36</td><td>First</td><td>Education</td></tr>
<tr><td>S37</td><td>Second</td><td>Education</td></tr>
<tr><td>S38</td><td>First</td><td>Engineering</td></tr>
<tr><td>S39</td><td>Third</td><td>Engineering</td></tr>
<tr><td>S40</td><td>Second</td><td>Business</td></tr>
<tr><td>S41</td><td>First</td><td>Biology</td></tr>
<tr><td>S42</td><td>Second</td><td>Biology</td></tr>
<tr><td>S43</td><td>Second</td><td>Business</td></tr>
<tr><td>S44</td><td>First</td><td>Business</td></tr>
<tr><td>S45</td><td>First</td><td>Education</td></tr>
<tr><td>S46</td><td>Third</td><td>Business</td></tr>
<tr><td>S47</td><td>Second</td><td>Education</td></tr>
<tr><td>S48</td><td>First</td><td>Biology</td></tr>
<tr><td>S49</td><td>Second</td><td>Education</td></tr>
<tr><td>S50</td><td>Third</td><td>Business</td></tr>
<tr><td>S51</td><td>Second</td><td>Biology</td></tr>
<tr><td>S52</td><td>Second</td><td>Biology</td></tr>
<tr><td>S53</td><td>Second</td><td>Biology</td></tr>
<tr><td>S54</td><td>Third</td><td>Engineering</td></tr>
<tr><td>S55</td><td>Second</td><td>Engineering</td></tr>
<tr><td>S56</td><td>Second</td><td>Engineering</td></tr>
<tr><td>S57</td><td>First</td><td>Biology</td></tr>
<tr><td>S58</td><td>First</td><td>Biology</td></tr>
<tr><td>S59</td><td>Third</td><td>Engineering</td></tr>
<tr><td>S60</td><td>First</td><td>Biology</td></tr>
<tr><td>S61</td><td>Third</td><td>Education</td></tr>
<tr><td>S62</td><td>Second</td><td>Biology</td></tr>
<tr><td>S63</td><td>Third</td><td>Engineering</td></tr>
<tr><td>S64</td><td>Third</td><td>Engineering</td></tr>
<tr><td>S65</td><td>Third</td><td>Biology</td></tr>
<tr><td>S66</td><td>Second</td><td>Business</td></tr>
<tr><td>S67</td><td>Second</td><td>Biology</td></tr>
<tr><td>S68</td><td>First</td><td>Biology</td></tr>
<tr><td>S69</td><td>Second</td><td>Engineering</td></tr>
<tr><td>S70</td><td>Second</td><td>Biology</td></tr>
<tr><td>S71</td><td>Third</td><td>Engineering</td></tr>
<tr><td>S72</td><td>Second</td><td>Business</td></tr>
<tr><td>S73</td><td>Third</td><td>Business</td></tr>
<tr><td>S74</td><td>Second</td><td>Education</td></tr>
<tr><td>S75</td><td>Second</td><td>Biology</td></tr>
<tr><td>S76</td><td>Second</td><td>Engineering</td></tr>
<tr><td>S77</td><td>First</td><td>Biology</td></tr>
<tr><td>S78</td><td>Third</td><td>Education</td></tr>
<tr><td>S79</td><td>Second</td><td>Education</td></tr>
<tr><td>S80</td><td>First</td><td>Business</td></tr>
<tr><td>S81</td><td>Third</td><td>Education</td></tr>
<tr><td>S82</td><td>Third</td><td>Engineering</td></tr>
<tr><td>S83</td><td>Third</td><td>Education</td></tr>
<tr><td>S84</td><td>First</td><td>Biology</td></tr>
<tr><td>S85</td><td>First</td><td>Biology</td></tr>
<tr><td>S86</td><td>First</td><td>Biology</td></tr>
<tr><td>S87</td><td>Second</td><td>Business</td></tr>
<tr><td>S88</td><td>First</td><td>Business</td></tr>
<tr><td>S89</td><td>First</td><td>Education</td></tr>
<tr><td>S90</td><td>First</td><td>Biology</td></tr>
<tr><td>S91</td><td>First</td><td>Business</td></tr>
<tr><td>S92</td><td>First</td><td>Business</td></tr>
<tr><td>S93</td><td>Second</td><td>Biology</td></tr>
<tr><td>S94</td><td>Third</td><td>Biology</td></tr>
<tr><td>S95</td><td>First</td><td>Biology</td></tr>
<tr><td>S96</td><td>First</td><td>Biology</td></tr>
<tr><td>S97</td><td>Third</td><td>Education</td></tr>
<tr><td>S98</td><td>First</td><td>Biology</td></tr>
<tr><td>S99</td><td>Third</td><td>Education</td></tr>
<tr><td>S100</td><td>First</td><td>Biology</td></tr>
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
frame:Load("CourseChoices.csv")
ModelDesign design
design:AddCategoricalOutput("major")
TestResult result = design:Run(frame)
output result:GetFormalSummary()
```

Its output lists each major's count (Biology 38, Business 24, Education 20, Engineering 18), then reports the test:

> The categories of major were significantly different from equally common, χ²(3, N = 100) = 9.76, p = .021, w = 0.31, 95% CI [0.04, 0.48].

Here χ² is chi-squared, with its degrees of freedom and N in parentheses, CI is a confidence interval, and w is Cohen's w. By hand: each expected count is 100 / 4 = 25, so χ² = (13² + 1² + 5² + 7²) / 25 = 244 / 25 = 9.76.

## Engage

The goal of this activity is to report a result accurately to readers who don't know statistics. Work in pairs, on paper or with index cards.

1. Copy the reported sentence above onto a card. Underline each part a general reader wouldn't understand.
2. Write two or three sentences for a college newsletter that say what the test found. Keep the counts, say what "equally common" means, and say what p = .021 means without using the word "significant".
3. Trade cards with another pair. Check their version against the original: did anything become wrong? For example, does it say the test proves that Biology is the most popular major?

Then discuss:
- The test says the four counts are not all equal. Does it say which majors differ from the others? What would you need to say that?
- The output calls the result "significant" because p < .05. That cut-off is a convention, not a law of nature. Would your newsletter version change if p had been .06?
- The data are imaginary. If they were real, which students would they describe, and who could the result not be applied to?

## Wrap up

A chi-squared goodness-of-fit test asks whether counts in categories are as common as expected; in Quorum, whether they are equally common. What does a significant result tell you, and what does it leave unsaid about which categories differ?

Next: [Comparing Several Categories: the Chi-Squared Test of Independence](../Categories/CompareSeveralCategories.md).

## References

1. Pearson, K. (1900). [On the criterion that a given system of deviations from the probable in the case of a correlated system of variables is such that it can be reasonably supposed to have arisen from random sampling](https://doi.org/10.1080/14786440009463897). *The London, Edinburgh, and Dublin Philosophical Magazine and Journal of Science, 50*(302), 157–175.
2. Fisher, R. A. (1922). [On the interpretation of χ² from contingency tables, and the calculation of P](https://doi.org/10.2307/2340521). *Journal of the Royal Statistical Society, 85*(1), 87–94.
3. Cochran, W. G. (1954). [Some methods for strengthening the common χ² tests](https://doi.org/10.2307/3001616). *Biometrics, 10*(4), 417–451.
4. Cohen, J. (2013). [Statistical power analysis for the behavioral sciences](https://doi.org/10.4324/9780203771587). Routledge.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Categories/GoodnessOfFitExample.quorum`, data `StudentChoices/Data/CourseChoices.csv` (its README row: "majors unequally common (goodness of fit p = 0.021)"). The page's code is that example's `Run` action without its class, as a top-level program, with the path changed to `CourseChoices.csv`.
- **Output:** the quoted sentence is copied from the StudentChoices log ([35/79]). It matches R's reference (`References/Categories/GoodnessOfFitExample.txt`: chi-squared = 9.76, df = 3, p = 0.0207, counts 38, 24, 20, 18). I checked the counts in the CSV and the hand calculation (244 / 25 = 9.76). w = √(9.76 / 100) = 0.312. The Log's "Key numbers" line gives Cramér's V = 0.180 instead; that is √(9.76 / (100 × 3)), the same effect divided by √(k − 1), not a mismatch. R's reference has no w or its interval, so the interval [0.04, 0.48] is not checked against R.
- **Library check:**
  - `ModelDesign:AddCategoricalOutput` is at `Statistics/Decisions/ModelDesign.quorum:479`, and `Run(DataFrame)` at `:1741`.
  - `TestResult:GetFormalSummary` is at `Results/TestResult.quorum:336`.
  - The result class is `GoodnessOfFitResult` (`Results/Categories/GoodnessOfFitResult.quorum:44`); its `ReportTest` (`:58`) writes the quoted sentence and computes w and its noncentral interval. Its comment: "one categorical output and no inputs, so Choose picks a comparison of counts (COMPARE_COUNTS)".
- **Library limit:** the design compares only with equal frequencies. There is no option on `ModelDesign` or `PreparedTest` to give other expected proportions (such as 40%, 30%, 20%, 10%), so the page says "in Quorum, whether they are equally common". The standard library's `CompareCounts` does accept expected percents or counts (`quorum-language/.../Compute/Statistics/Tests/CompareCounts.quorum:456`, `:640`), so this is a design-system gap, not a missing test.
- **Engage kind:** Report it.
- **Engage answers:**
  1–3. A good version keeps the four counts and N = 100, says the counts are further from 25 each than chance alone would usually produce, and that if the majors really were equally popular, counts this uneven would happen about 2 times in 100. It must not say the test proves Biology is most popular or that the result is certain.
  - Which majors differ: the test doesn't say; it is one overall test. Follow-up comparisons, or confidence intervals for each proportion, would be needed.
  - p = .06: the counts and the evidence are almost the same; only the label changes. A good answer reports the numbers either way.
  - Imaginary data: no one; if real, only students like those sampled (one college, one year).
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): every DOI resolves, and the authors, year, title, journal, volume and issue match. Crossref gives only first pages for [2] (87) and [3] (417); their last pages (94, 451) are from memory. [4] is the Routledge 2013 printing of the 2nd edition (1988); Crossref gives no edition, so "2nd edition, 1988" is from memory and is left off the reference.
- **To verify (written from memory):**
  - Fisher's 1922 paper as the correction of the degrees of freedom for contingency tables, whose expected counts are estimated from the totals.
  - Cochran (1954) as the usual source for the expected-count condition.
  - That Cohen's w is the effect size of Cohen (1988), chapter 7.
- **Not decided:** whether to mention the small-expected-count condition here. It never applies to this data set (every expected count is 25), so the page cites Cochran but doesn't dwell on it; the next page's Engage does.
- **Second pass (2026-12-01):** Fisher (1922) is now credited only for tables of two variables; his 1924 goodness-of-fit paper would fit better, but I couldn't find a checkable DOI for it, so it isn't cited. ModelDesign line numbers updated (476, 1607).
- **Data table (2026-12-01):** the page now shows CourseChoices.csv (100 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
