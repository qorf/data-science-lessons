# Comparing Categories Pairwise: Pairwise Chi-Squared Tests

## Overview

A chi-squared test of independence can say that groups differ in how their members fall into categories, but not which groups. **Pairwise chi-squared tests** answer that: they take the groups two at a time, run a chi-squared test on each pair's table of counts, and correct the p-values for the number of pairs. Quorum runs them when a design has a categorical output and a categorical input with three or more groups, and the program asks for the pairwise test.

### Goals

- Name the test both ways: comparing categories pairwise, and pairwise chi-squared tests of independence with a Bonferroni correction.
- Read the chi-squared statistic as a sum of gaps between the counts observed and the counts expected.
- Run the test with `GetPairwiseTest`, and read its formal summary.
- Predict how a much smaller data set changes the result, and what the output does not warn about.

## Warm up

In one year of a program, most students choose Biology; in a later year, Engineering is more common. With three years, how many pairs of years could you compare? What would you need to know before deciding that two years really differ?

### Vocabulary

```csv
Term,Definition
Contingency table,"A table of counts, with one row for each group and one column for each category."
Expected count,"The count a cell would have if the groups didn't differ: its row total times its column total, divided by the number of people."
Chi-squared statistic,"The sum, over every cell, of the squared gap between the observed and expected counts, divided by the expected count."
Bonferroni correction,"Multiplying each p-value by the number of comparisons, up to 1."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
AddCategoricalOutput,"design:AddCategoricalOutput(""major"")","Names a column whose values are categories that are counted."
GetPairwiseTest,PreparedTest test = design:GetPairwiseTest(frame),"Asks for the test that compares each pair of groups."
Run,TestResult result = test:Run(),"Runs the pairwise test and returns the result."
GetFormalSummary,output result:GetFormalSummary(),"Gives the result as a write-up in the style of the American Psychological Association (APA)."
```

## Explore

### What the Test Is

The test compares categories pairwise. Its technical name is **pairwise chi-squared tests of independence with a Bonferroni correction**. Karl Pearson introduced the chi-squared statistic in 1900 [1]. Running it on each pair of groups and dividing the 5% level among the pairs uses the correction Olive Jean Dunn described in 1961 [2]. There is no single inventor of this follow-up; MacDonald and Gardner compared it with other follow-ups to chi-squared tests and studied how often each gives false alarms [3].

### The Equations

For each pair of groups, Quorum builds a table with 2 rows (the two groups) and c columns (the categories). For each cell, O is the observed count and E is the expected count:

<math display="block">
  <msup><mi>χ</mi><mn>2</mn></msup><mo>=</mo>
  <munder><mo>∑</mo><mtext>cells</mtext></munder>
  <mfrac>
    <msup><mrow><mo>(</mo><mi>O</mi><mo>−</mo><mi>E</mi><mo>)</mo></mrow><mn>2</mn></msup>
    <mi>E</mi>
  </mfrac>
</math>

The degrees of freedom are (2 − 1)(c − 1) = c − 1. With m pairs, each p-value is multiplied by m, up to 1.

### Running It

The data set CourseChoices is imaginary: 100 students, each in their First, Second or Third year, and each with one of four majors (Biology, Business, Education or Engineering).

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
PreparedTest test = design:GetPairwiseTest(frame)
TestResult result = test:Run()
output result:GetFormalSummary()
```

The output reports each pair:

> Pairwise comparisons with chi-squared tests of independence with a Bonferroni correction showed that First and Second did not differ significantly (χ²(3) = 4.40, p = .663); First and Third differed significantly (χ²(3) = 18.93, p < .001); and Second and Third did not differ significantly (χ²(3) = 6.44, p = .276).

Here χ²(3) is the chi-squared statistic with 3 degrees of freedom: four majors, so (2 − 1)(4 − 1) = 3. By hand, for First and Third: the unadjusted p-value is about .00028, and 3 × .00028 ≈ .00085, reported as p < .001.

## Engage

The goal of this activity is to predict how sample size changes a pairwise result. Work in pairs, in the block editor.

The data set SmallCourseChoices is imaginary too: the same question asked of only 24 students.

<details>
<summary>The data: SmallCourseChoices.csv, 24 rows, columns student, year and major</summary>
<div role="region" aria-label="SmallCourseChoices data table" tabindex="0" style="max-height: 20em; overflow: auto;">
<table>
<caption>SmallCourseChoices.csv (imaginary): 24 rows</caption>
<thead><tr><th scope="col">student</th><th scope="col">year</th><th scope="col">major</th></tr></thead>
<tbody>
<tr><td>S01</td><td>First</td><td>Biology</td></tr>
<tr><td>S02</td><td>First</td><td>Education</td></tr>
<tr><td>S03</td><td>Second</td><td>Biology</td></tr>
<tr><td>S04</td><td>Third</td><td>Business</td></tr>
<tr><td>S05</td><td>Second</td><td>Biology</td></tr>
<tr><td>S06</td><td>First</td><td>Biology</td></tr>
<tr><td>S07</td><td>First</td><td>Biology</td></tr>
<tr><td>S08</td><td>Second</td><td>Biology</td></tr>
<tr><td>S09</td><td>Second</td><td>Biology</td></tr>
<tr><td>S10</td><td>Second</td><td>Education</td></tr>
<tr><td>S11</td><td>Third</td><td>Education</td></tr>
<tr><td>S12</td><td>Second</td><td>Business</td></tr>
<tr><td>S13</td><td>First</td><td>Education</td></tr>
<tr><td>S14</td><td>Second</td><td>Business</td></tr>
<tr><td>S15</td><td>Third</td><td>Education</td></tr>
<tr><td>S16</td><td>Second</td><td>Engineering</td></tr>
<tr><td>S17</td><td>First</td><td>Education</td></tr>
<tr><td>S18</td><td>Third</td><td>Engineering</td></tr>
<tr><td>S19</td><td>First</td><td>Business</td></tr>
<tr><td>S20</td><td>Second</td><td>Education</td></tr>
<tr><td>S21</td><td>Second</td><td>Biology</td></tr>
<tr><td>S22</td><td>Third</td><td>Education</td></tr>
<tr><td>S23</td><td>First</td><td>Business</td></tr>
<tr><td>S24</td><td>First</td><td>Biology</td></tr>
</tbody>
</table>
</div>
</details>

1. Before changing anything, predict: with 24 students instead of 100, will any pair of years differ significantly? Will the chi-squared values be larger or smaller?
2. Change the file name in `frame:Load` to `SmallCourseChoices.csv`. Run it and record the formal summary.
3. With 24 students in a 3-by-4 table, many cells expect fewer than 5 students. A common rule says the chi-squared approximation is poor below 5. Does the pairwise output warn you? What should a careful reader add to the report?
4. "Did not differ significantly" in the small data set: does that show the years choose majors alike? What would you need to tell the difference?
5. The output says "significantly" when p < .05. That cut-off is a convention. In the full data set, First and Third differ strongly, but Second and Third (p = .276) do not. How would you describe the pattern across all three years without overclaiming?

## Wrap up

Pairwise chi-squared tests compare the groups two at a time on their counts and correct for the number of pairs. They tell you which groups differ in their mix of categories, but not which categories drive the difference. What would you examine next to find out?

Next: [Comparing Related Categories Pairwise: Pairwise McNemar Tests](../Pairwise/CompareRelatedCategoriesPairwise.md).

## References

1. Pearson, K. (1900). [On the criterion that a given system of deviations from the probable in the case of a correlated system of variables is such that it can be reasonably supposed to have arisen from random sampling](https://doi.org/10.1080/14786440009463897). *The London, Edinburgh, and Dublin Philosophical Magazine and Journal of Science, 50*(302), 157–175.
2. Dunn, O. J. (1961). [Multiple comparisons among means](https://doi.org/10.1080/01621459.1961.10482090). *Journal of the American Statistical Association, 56*(293), 52–64.
3. MacDonald, P. L., & Gardner, R. C. (2000). [Type I error rate comparisons of post hoc procedures for I × J chi-square tables](https://doi.org/10.1177/00131640021970871). *Educational and Psychological Measurement, 60*(5), 735–754.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Pairwise/CompareCategoriesPairwiseExample.quorum`, data `StudentChoices/Data/CourseChoices.csv` (README: "every cell expects at least 5.4"). Engage uses `SmallCourseChoices.csv` (README: "all 12 cells expect fewer than 5").
- **Output:** the quoted sentence is copied from the StudentChoices log ([65/79]; the same sentence is in the sequence at [36/79]). It matches R (`References/Pairwise/CompareCategoriesPairwiseExample.txt`, no continuity correction): χ² = 4.405, 18.927, 6.438; Bonferroni p = 0.663, 0.00085, 0.276. Unadjusted p for First–Third: 0.000283 (Log key numbers).
- **Counts** from the CSV (Biology, Business, Education, Engineering): First 22, 8, 5, 2; Second 12, 9, 7, 5; Third 4, 7, 8, 11.
- **Library surprise (for the user):** for SmallCourseChoices, the overall chi-squared summary warns "12 of the 12 expected counts were below 5" (Log [37/79]), but the pairwise sentence carries no such warning. Engage 3 rests on that gap. If the library adds a warning to the pairwise summary, Engage 3 needs rewording.
- **Library check:**
  - `ModelDesign:AddCategoricalInput` `ModelDesign.quorum:428`, `AddCategoricalOutput` `:479`, `GetPairwiseTest` `:1645`.
  - `PreparedTest:Run` `PreparedTest.quorum:441`.
  - `TestResult:GetFormalSummary` `Results/TestResult.quorum:336`.
  - Result class `CompareCategoriesPairwiseResult` (`Results/Pairwise/CompareCategoriesPairwiseResult.quorum:48`, symbol "χ²" at `:52`, name at `:57`); built in `TestRunner.quorum:1637–1642` (`RunContingencyPairs`, `:2953`). The pairwise correction options (`CorrectForEveryPair`, `CorrectForChosenPairs`, `TestEachPairSeparately`) don't change this path.
- **References:** all three checked with `Tools/checkdoi.py` (Crossref, 2026-11-30); fields match. Crossref's title for [3] reads "I j Chi-Square Tables" (the × is lost); the page writes "I × J".
- **To verify (from memory):** the summary of MacDonald and Gardner's paper (that it compares Type I error rates of post hoc procedures, which the title supports).
- **Engage answers:**
  1–2. With 24 students (Log [37/79], the pairwise part): First–Second χ²(3) = 1.26, p = 1.000; First–Third χ²(3) = 4.56, p = .620; Second–Third χ²(3) = 4.35, p = .678. None significant; smaller statistics. (This is the pairwise sentence from the sequence example `CompareSeveralCategoriesSmallExample`; the standalone pairwise run on that file is not in the Log, but it uses the same `RunContingencyPairs` path.)
  3. No warning. A careful report notes the small expected counts and that the p-values may be inaccurate; an exact test (such as Fisher's) could be considered.
  4. No: absence of evidence is not evidence of sameness; a larger sample, or an effect size with a confidence interval.
  5. For example: "Third-year students' majors differed clearly from first-year students'; second-year students fell between and did not differ clearly from either."
- **Second pass (2026-12-01):** updated stale line numbers.
- **Data table (2026-12-01):** the page now shows CourseChoices.csv (100 rows), SmallCourseChoices.csv (24 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
- **Options renamed (2026-12-01):** the page's code sets no option, so only the review notes changed: the correction options are named by their new names, and `Run`'s line number is current.
