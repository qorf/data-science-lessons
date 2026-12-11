# Correlating Categories: Cramér's V

## Overview

Two variables can go together even when neither is a number. A student's year of study and their major are both categories, yet some majors may be more common in some years. **Cramér's V** measures how strongly two categorical variables go together, on a scale from 0 to 1. Quorum computes it when a design has two categorical variables and asks for a correlation.

### Goals

- Name the test both ways: correlating categories, and Cramér's V from a chi-squared test of independence.
- Explain observed and expected counts, and how their differences become one number.
- Run the test on a data set with a model design, and read its formal summary.
- Report the result to a general reader without losing accuracy.

## Warm up

A college counts the majors of 100 students in their first, second and third years. If year had nothing to do with major, what would you expect the counts in each year to be? What would make you think the two go together?

### Vocabulary

```csv
Term,Definition
Categorical variable,"A variable whose values are groups or names, such as a major."
Contingency table,"A table of counts for every combination of two categorical variables."
Expected count,"The count a cell would have if the two variables were unrelated."
Chi-squared statistic,"A total of how far the observed counts are from the expected counts."
Cramér's V,"A number from 0 (no relation) to 1 (each group of one variable fixes the other) measuring how strongly two categorical variables go together."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
AddCategoricalInput,"design:AddCategoricalInput(""year"")","Names a column of groups that may explain the output."
AddCategoricalOutput,"design:AddCategoricalOutput(""major"")","Names a column of groups being counted."
GetCorrelation,PreparedTest test = design:GetCorrelation(frame),"Asks for how strongly the variables go together, rather than a comparison of groups."
Run,TestResult result = test:Run(),"Runs the test and returns the result."
```

## Explore

### What the Test Is

The test correlates two categorical variables. Its technical name is **Cramér's V**, and it comes from **Pearson's chi-squared test of independence**. Karl Pearson introduced the chi-squared test in 1900 to judge whether observed counts differ from expected ones by more than chance [1]. The chi-squared statistic grows with the sample size, so on its own it says little about strength. Harald Cramér, a Swedish mathematician, scaled it to run from 0 to 1 in his 1946 book on statistical methods [2]. Wicher Bergsma later showed that V tends to come out too large in small samples, and proposed a correction [3]; Quorum reports V without that correction.

### The Equations

Each cell's expected count is its row total times its column total, divided by the number of rows of data N. With O the observed count and E the expected count, summed over every cell:

<math display="block">
  <msup><mi>χ</mi><mn>2</mn></msup><mo>=</mo>
  <mo>∑</mo>
  <mfrac>
    <msup><mrow><mo>(</mo><mi>O</mi><mo>−</mo><mi>E</mi><mo>)</mo></mrow><mn>2</mn></msup>
    <mi>E</mi>
  </mfrac>
</math>

Its degrees of freedom are (rows − 1)(columns − 1). With k the smaller of the number of rows and the number of columns:

<math display="block">
  <mi>V</mi><mo>=</mo>
  <msqrt>
    <mfrac>
      <msup><mi>χ</mi><mn>2</mn></msup>
      <mrow><mi>N</mi><mo>(</mo><mi>k</mi><mo>−</mo><mn>1</mn><mo>)</mo></mrow>
    </mfrac>
  </msqrt>
</math>

The chi-squared test is an approximation. It is usually trusted when every expected count is at least 5, a common rule of thumb rather than a strict law.

### Running It

The data set CourseChoices is imaginary: 100 students, each with a `year` (First, Second or Third) and a `major` (Biology, Business, Education or Engineering). The design names both columns, then asks for a correlation rather than running the design's usual comparison.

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
use Libraries.Compute.Statistics.Decisions.PreparedTest
use Libraries.Compute.Statistics.Decisions.Results.TestResult

DataFrame frame
frame:Load("CourseChoices.csv")
ModelDesign design
design:AddCategoricalInput("year")
design:AddCategoricalOutput("major")
PreparedTest test = design:GetCorrelation(frame)
TestResult result = test:Run()
output result:GetFormalSummary()
```

Its output begins with the count and percentage of each major in each year, then reports the test:

> Year and major were significantly associated, χ²(6, N = 100) = 20.24, p = .003, V = .32, 95% CI [.12, .42]. Every expected count was at least 5.

Here χ² is the chi-squared statistic, 6 its degrees of freedom ((3 − 1)(4 − 1)), N the number of students, and CI a confidence interval. By hand: with 3 years and 4 majors, k = 3, so V = √(20.24 / (100 × 2)) ≈ .32.

## Engage

The goal of this activity is to report the result to a general reader, such as a college newsletter, without losing accuracy. Work in pairs, on paper or with index cards.

The counts from the output, for reference:

```csv
Year,Biology,Business,Education,Engineering
First,22,8,5,2
Second,12,9,7,5
Third,4,7,8,11
```

Steps:

1. Underline every symbol and number in the reported sentence. For each, write in everyday words what it means, or decide that a general reader doesn't need it.
2. Write a two or three sentence version for the newsletter. It must say what the data are (an imaginary sample of 100 students), what pattern appears in the table, how strong the relation is, and how sure we can be.
3. Trade versions with another pair. Check theirs for these mistakes: saying year causes the choice of major; calling V = .32 "32% related"; dropping the uncertainty; describing the students as all students everywhere.
4. Decide together: is "moderate" a fair word for V = .32? Who would you ask, or what would you read, before choosing that word?

Then discuss:
- The p-value says the pattern is unlikely to be chance; V says how strong it is. Which one does a newsletter reader need more, and why?
- The cut-off p < .05 is a convention, not a law of nature. How would you write the result if p had been .06?

## Wrap up

Cramér's V turns a chi-squared test of independence into a strength from 0 to 1. Quorum gives it when a design has two categorical variables and asks for a correlation. What does V tell you about two categorical variables, and what does the table of counts tell you that V can't?

Next: [Predicting from Several Inputs: Multiple Linear Regression](../Correlation/Regression.md).

## References

1. Pearson, K. (1900). [On the criterion that a given system of deviations from the probable in the case of a correlated system of variables is such that it can be reasonably supposed to have arisen from random sampling](https://doi.org/10.1080/14786440009463897). *The London, Edinburgh, and Dublin Philosophical Magazine and Journal of Science, 50*(302), 157–175.
2. Cramér, H. (1946). [*Mathematical methods of statistics*](https://doi.org/10.1515/9781400883868). Princeton University Press.
3. Bergsma, W. (2013). [A bias-correction for Cramér's V and Tschuprow's T](https://doi.org/10.1016/j.jkss.2012.10.002). *Journal of the Korean Statistical Society, 42*(3), 323–328.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Correlation/CorrelateCategoriesExample.quorum`, data `StudentChoices/Data/CourseChoices.csv`. The page's code is its `Run` action as a top-level program, with `TestResult result = test:Run()` and `output result:GetFormalSummary()` in place of `return test:Run()`.
- **Output:** the quoted sentences are copied from the StudentChoices log ([34/79]), re-checked against the log regenerated 2026-11-30 20:39 (unchanged). They match R (`References/Correlation/CorrelateCategoriesExample.txt`: chi-squared = 20.237, df = 6, p = 0.00251, V = 0.3181, smallest expected count 5.4, no cell below 5). The confidence interval for V ([.12, .42]) is not in the R file; the library's comment says it comes from the noncentral chi-squared (`Results/Categories/CompareSeveralCategoriesResult.quorum:200–206`). Not checked against R. The Engage table is copied from the Log's counts; I checked the smallest expected count by hand (Engineering 18 × Third 30 / 100 = 5.4).
- **Library check:**
  - `ModelDesign:AddCategoricalInput` `:428`, `AddCategoricalOutput` `:479`, `GetCorrelation` `:1678` (`Statistics/Decisions/ModelDesign.quorum`).
  - `PreparedTest:Run` `Statistics/Decisions/PreparedTest.quorum:441`.
  - `TestResult:GetFormalSummary` `Results/TestResult.quorum:336`.
  - The result class is `CompareSeveralCategoriesResult` (`Results/Categories/CompareSeveralCategoriesResult.quorum:54`), with `GetCramersV` at `:162`; its comment says V has no bias correction, which the page states. The Log names the result "Cramér's V". Choice text at `TestChooser.quorum:689`.
  - The formal summary's first sentence used to call it only "a chi-squared test of independence"; fixed 2026-11-30, it now reads "a chi-squared test of independence with Cramér's V". The page still explains the two names, which stays accurate. The "Choice" line now spells it "Cramér's V", like the summary; only the Log's key-number line has "Cramer's V" without the accent.
  - With `design:Run(frame)` instead of `GetCorrelation`, the same design gives the chi-squared comparison of counts (the CompareSeveralCategories page), followed by pairwise tests.
- **Engage answers:**
  1. χ² = the size of the gap between observed and expected counts; 6 = degrees of freedom (likely not needed for a general reader); N = 100 students; p = .003, how unusual such a gap would be if year and major were unrelated; V = .32, strength; CI = the range of strengths the data fit.
  2. Example: "In an imaginary sample of 100 students, Biology was most common among first-year students and Engineering among third-year students. Year and major were related to a moderate degree (Cramér's V = .32, with plausible values from .12 to .42), more than chance alone would easily produce."
  3. The data come from one imaginary sample, are not randomized, and V is not a percentage.
  4. Labels for V depend on the table's size and the field; Cohen's conventions are one common source (not cited on the page, so students are only asked whom to consult).
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): every DOI resolves; authors, year, journal, volume, issue and pages copied from Crossref.
  - [1]: Crossref's title has italics markup and a leading "X."; removed.
  - [2]: the DOI is De Gruyter's record of Princeton's book; Crossref gives 1946 and the title "Mathematical Methods of Statistics (PMS-9)". I dropped the series tag "(PMS-9)". The publisher name is from memory.
  - [3]: Crossref's title is cut off as "A bias-correction for Cramér's and Tschuprow's"; the "V" and "T" are from memory.
- **To verify (written from memory):** Cramér as a Swedish mathematician; that his 1946 book introduced V; Bergsma's finding that V is biased upward in small samples; the "expected count at least 5" rule as a convention (the library's own comment calls it "the chi-squared approximation's usual condition").
- **Second pass (2026-12-01):** corrected the stale note about the Choice line's spelling of Cramér's V, and updated the stale `path:line` citations (ModelDesign, PreparedTest, `CompareSeveralCategoriesResult`, TestChooser); the page text is unchanged.
- **Data table (2026-12-01):** the page now shows CourseChoices.csv (100 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
