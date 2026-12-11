# Comparing Several Categories: the Chi-Squared Test of Independence

## Overview

A **test of independence** asks whether two categorical variables measured on the same people are related: whether the mix of one variable's categories differs from group to group of the other by more than chance would explain. Quorum runs it when a design has one categorical output and one categorical input. When the input has three or more groups, Quorum then compares each pair of groups.

### Goals

- Name the test both ways: comparing several categories, and Pearson's chi-squared test of independence.
- Read the expected count of a cell as what independence would predict from the row and column totals.
- Run the test with a model design, read its formal summary, and use a listener to pick out numbers from each step.
- Predict how the system responds when the sample is too small for the test's approximation.

## Warm up

Among 37 first-year students, 22 chose Biology. Among 30 third-year students, 4 did. Does the choice of major seem to depend on the year? How many third-year Biology students would you expect if the year made no difference at all?

### Vocabulary

```csv
Term,Definition
Contingency table,"A table of counts with one variable's categories as rows and the other's as columns."
Independence,"Two variables are independent when knowing one tells you nothing about the other."
Expected count,"A cell's row total times its column total, divided by the grand total: the count independence predicts."
Cramér's V,"An effect size from 0 (no relation) to 1 (each group falls entirely in its own categories)."
Pairwise comparison,"A test of just two groups at a time, run after the overall test."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
AddCategoricalInput,"design:AddCategoricalInput(""year"")","Names the column that splits the data into groups."
AddCategoricalOutput,"design:AddCategoricalOutput(""major"")","Names the column of categories being counted."
TestResultListener,class CountsReporter is TestResultListener,"A class whose Visit actions receive each step's result, with its own actions, so a program can pick out numbers."
VisitSequence,result:VisitSequence(reporter),"Sends every step that ran, in order, to the listener."
```

## Explore

### What the Test Is

The test compares several groups' category counts. Its technical name is **Pearson's chi-squared test of independence**. Karl Pearson introduced the chi-squared statistic in 1900 [1] and applied it to tables of two variables. In 1922 Ronald Fisher showed that such a table's degrees of freedom are (rows − 1) × (columns − 1), correcting the count Pearson had used [2]. The test's answer is an approximation that is poor when expected counts are small; William Cochran's 1954 review gave the guidance most textbooks still repeat [3]. For the strength of the relation, Quorum reports Harald Cramér's V [4]. After the overall test, Quorum compares each pair of groups with its own chi-squared test and multiplies each p-value by the number of pairs, the Bonferroni correction [5].

### The Equations

For a table with r rows and c columns, observed count Oᵢⱼ in row i and column j, and expected count Eᵢⱼ:

<math display="block">
  <msup><mi>χ</mi><mn>2</mn></msup><mo>=</mo>
  <munder><mo>∑</mo><mi>i</mi></munder><munder><mo>∑</mo><mi>j</mi></munder>
  <mfrac>
    <msup><mrow><mo>(</mo><msub><mi>O</mi><mrow><mi>i</mi><mi>j</mi></mrow></msub><mo>−</mo><msub><mi>E</mi><mrow><mi>i</mi><mi>j</mi></mrow></msub><mo>)</mo></mrow><mn>2</mn></msup>
    <msub><mi>E</mi><mrow><mi>i</mi><mi>j</mi></mrow></msub>
  </mfrac>
  <mspace width="2em"/>
  <msub><mi>E</mi><mrow><mi>i</mi><mi>j</mi></mrow></msub><mo>=</mo>
  <mfrac>
    <mrow><msub><mi>R</mi><mi>i</mi></msub><mo>×</mo><msub><mi>C</mi><mi>j</mi></msub></mrow>
    <mi>N</mi>
  </mfrac>
</math>

Here Rᵢ is row i's total, Cⱼ is column j's total and N is the grand total. The degrees of freedom are (r − 1)(c − 1). Cramér's V divides chi-squared by the largest value it could reach:

<math display="block">
  <mi>V</mi><mo>=</mo>
  <msqrt><mfrac><msup><mi>χ</mi><mn>2</mn></msup><mrow><mi>N</mi><mo>(</mo><mi>m</mi><mo>−</mo><mn>1</mn><mo>)</mo></mrow></mfrac></msqrt>
</math>

where m is the smaller of r and c.

### Running It

The data set CourseChoices is imaginary: 100 students, each with a `year` of study (First, Second or Third) and a `major`.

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
design:AddCategoricalInput("year")
design:AddCategoricalOutput("major")
TestResult result = design:Run(frame)
output result:GetFormalSummary()
```

Its output lists the count of each major in each year, then reports the test and the pairs:

> Year and major were significantly associated, χ²(6, N = 100) = 20.24, p = .003, V = .32, 95% CI [.12, .42]. Every expected count was at least 5.

> Pairwise comparisons with chi-squared tests of independence with a Bonferroni correction showed that First and Second did not differ significantly (χ²(3) = 4.40, p = .663); First and Third differed significantly (χ²(3) = 18.93, p < .001); and Second and Third did not differ significantly (χ²(3) = 6.44, p = .276).

Here χ² is chi-squared, with its degrees of freedom and N in parentheses, V is Cramér's V and CI is a confidence interval. The pairs' p-values are already multiplied by 3, the number of pairs. By hand, the smallest expected count is Third-year Engineering: 30 third-year students × 18 Engineering students / 100 = 5.4.

**The listener.** The formal summary is one long piece of writing. To pick out a few numbers from each step, a program can use a listener: a class that is `TestResultListener` and overrides the Visit action for each step it wants. Because the listener is a class, the program puts its steps in a `Main` class and the listener in a second file:

A Quorum file holds one class, so this program has two files: `Main.quorum` and `CountsReporter.quorum`.

> **Block editor:** starting program, `Main.quorum`:

```quorum
use Libraries.Compute.Statistics.DataFrame
use Libraries.Compute.Statistics.Decisions.ModelDesign
use Libraries.Compute.Statistics.Decisions.Results.TestResult

class Main
    action Main
        DataFrame frame
        frame:Load("CourseChoices.csv")
        ModelDesign design
        design:AddCategoricalInput("year")
        design:AddCategoricalOutput("major")
        TestResult result = design:Run(frame)
        CountsReporter reporter
        result:VisitSequence(reporter)
    end
end
```

> **Block editor:** a second file in the same program, `CountsReporter.quorum`:

```quorum
use Libraries.Compute.Statistics.Decisions.TestResultListener
use Libraries.Compute.Statistics.Decisions.Results.Categories.CompareSeveralCategoriesResult
use Libraries.Compute.Statistics.Decisions.Results.Pairwise.CompareCategoriesPairwiseResult
use Libraries.Compute.Statistics.Decisions.Results.Parts.PairwiseComparison
use Libraries.Containers.Array

class CountsReporter is TestResultListener
    action VisitCompareSeveralCategories(CompareSeveralCategoriesResult result)
        output "Chi-squared: " + result:GetChiSquared() + ", Cramér's V: " + result:GetCramersV()
    end

    action VisitCompareCategoriesPairwise(CompareCategoriesPairwiseResult result)
        Array<PairwiseComparison> pairs = result:GetPairs()
        integer i = 0
        repeat while i < pairs:GetSize()
            PairwiseComparison pair = pairs:Get(i)
            output pair:GetFirst() + " and " + pair:GetSecond() + ": adjusted p = " + pair:GetAdjustedProbability()
            i = i + 1
        end
    end
end
```

`VisitSequence` sends the test of independence to `VisitCompareSeveralCategories`, then the pairwise comparisons to `VisitCompareCategoriesPairwise`. For any step the listener doesn't override, its Visit action does nothing.

## Engage

The goal of this activity is to predict how the system handles a sample that is too small for the test. Work in pairs, in the block editor.

The data set SmallCourseChoices is imaginary too: the same question with only 24 students.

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

1. Before changing anything, write down your predictions: Which test will the system choose? Will the result be significant? Will the output warn about anything?
2. In the first starting program, the one that outputs the formal summary, change the data set from `CourseChoices.csv` to `SmallCourseChoices.csv`. Run it.
3. Compare the output with your predictions. Find the part of the output that warns about the expected counts, and copy it onto paper.
4. The system's "Choice" text for both data sets says: "With one categorical output and one categorical input, that question is answered by a chi-squared test of independence." Using that sentence, explain why the system chose the same test both times.

Then discuss:
- Does the warning mean the result is wrong, or that it can't be trusted? What would you do next with a real study this small?
- Cramér's V was about the same for both data sets (.32 and .34), but only the larger one was significant. What does that say about the difference between how strong a relation is and how sure we can be of it?
- The pairwise comparisons run whether or not the overall test is significant. With the small data set, is it worth reading them?

## Wrap up

A chi-squared test of independence asks whether one categorical variable's mix of categories changes across the groups of another. Quorum runs pairwise comparisons after it and warns when expected counts are small. Why does the choice of test depend on the design, while the trust you can place in its answer depends on the data?

Next: [Comparing Two Related Categories: McNemar's Test](../Categories/CompareTwoRelatedCategories.md).

## References

1. Pearson, K. (1900). [On the criterion that a given system of deviations from the probable in the case of a correlated system of variables is such that it can be reasonably supposed to have arisen from random sampling](https://doi.org/10.1080/14786440009463897). *The London, Edinburgh, and Dublin Philosophical Magazine and Journal of Science, 50*(302), 157–175.
2. Fisher, R. A. (1922). [On the interpretation of χ² from contingency tables, and the calculation of P](https://doi.org/10.2307/2340521). *Journal of the Royal Statistical Society, 85*(1), 87–94.
3. Cochran, W. G. (1954). [Some methods for strengthening the common χ² tests](https://doi.org/10.2307/3001616). *Biometrics, 10*(4), 417–451.
4. Cramér, H. (1946). [Mathematical methods of statistics](https://doi.org/10.1515/9781400883868). Princeton University Press.
5. Dunn, O. J. (1961). [Multiple comparisons among means](https://doi.org/10.1080/01621459.1961.10482090). *Journal of the American Statistical Association, 56*(293), 52–64.

---

## Review notes (not part of the page)

- **Source examples:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Categories/CompareSeveralCategoriesExample.quorum` (data `CourseChoices.csv`) for Running It, and `CompareSeveralCategoriesSmallExample.quorum` (data `SmallCourseChoices.csv`, the boundary example) for Engage. The page's code is the first example's `Run` action without its class, as a top-level program, with the path changed to `Data/...`.
- **Output:** both quoted paragraphs are copied from the StudentChoices log ([36/79]). They match R's reference (`References/Categories/CompareSeveralCategoriesExample.txt`): chi-squared = 20.237, df = 6, p = 0.0025, V = 0.318, smallest expected count 5.4, 0 of 12 cells below 5; pairs 4.405, 18.927 and 6.438 with Bonferroni p 0.663, 0.00085 and 0.276. I checked the row and column totals in the CSV (Third 30, Engineering 18) for the hand calculation. R has no interval for V, so [.12, .42] is not checked against R.
- **Listener output:** not shown on the page; the StudentChoices log has no listener run.
- **Library check:**
  - `ModelDesign:AddCategoricalInput` `:428`, `AddCategoricalOutput` `:479`, `Run(DataFrame)` `:1741` (`Statistics/Decisions/ModelDesign.quorum`).
  - `TestResult:GetFormalSummary` `Results/TestResult.quorum:336`; `VisitSequence` `:124`.
  - `TestResultListener:VisitCompareSeveralCategories` `TestResultListener.quorum:189`; `VisitCompareCategoriesPairwise` `:297`.
  - `CompareSeveralCategoriesResult:GetCramersV` `Results/Categories/CompareSeveralCategoriesResult.quorum:162`; `GetChiSquared` is inherited from `CompareCategoriesResult` (`Results/Categories/CompareCategoriesResult.quorum:13`). The result's `Visit` (`Results/Categories/CompareSeveralCategoriesResult.quorum:262`) calls `VisitCompareSeveralCategories`.
  - `CompareCategoriesPairwiseResult` (`Results/Pairwise/CompareCategoriesPairwiseResult.quorum:48`, `Visit` at `:61`) inherits `GetPairs` from `ComparePairwiseResult` (`Results/Pairwise/ComparePairwiseResult.quorum:27`).
  - `PairwiseComparison:GetFirst` `:93`, `GetSecond` `:98`, `GetAdjustedProbability` `:128` (`Results/Parts/PairwiseComparison.quorum`). The Log's key numbers show the adjusted p filled in for these pairs.
  - The pairwise step runs after the test by default (`PreparedTest:IncludePairwise`, `PreparedTest.quorum:354`: "whether or not the comparison is significant"), as `TestRunner.quorum:147–152` describes.
- **Listener layout:** one program, with `class Main` holding the starting program and the listener as a second class in the same program (the user's choice, 2026-11-30). Not compiled.
- **Engage kind:** Change the code (switch to the boundary data set).
- **Engage answers:**
  1, 3. Same test (chi-squared test of independence); not significant, χ²(6, N = 24) = 5.62, p = .467; the warning in the StudentChoices log [37/79]: "12 of the 12 expected counts were below 5, so the chi-squared approximation may be inaccurate."
  4. The choice depends only on the variables' roles (one categorical output, one categorical input), which didn't change; the data's size affects the warning, not the choice.
  - The warning means the p-value may be off, not necessarily wrong; next steps would be more data, merging categories with a reason, or an exact test (which Quorum doesn't offer here).
  - V = .32 and .34 (the StudentChoices log); strength is similar, but with 24 students there's far more uncertainty (V's interval [.00, .50]).
  - Pairs: all non-significant after correction (p = 1.000, .620, .678), and with tiny expected counts, they share the same approximation problem.
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): every DOI resolves, and the authors, year, title, journal, volume and issue match. Crossref gives only first pages for [2] (87) and [3] (417); last pages 94 and 451 are from memory. [4] resolves to De Gruyter's record of the Princeton book with year 1946; the publisher name is from memory.
- **To verify (written from memory):**
  - Pearson applying chi-squared to two-variable tables (his 1904 contingency memoir is not cited; it has no DOI I could check).
  - Fisher (1922) correcting Pearson's degrees of freedom for contingency tables.
  - Dunn (1961) as the standard citation for the Bonferroni correction (the method has no single inventor; Bonferroni's inequality is older).
- **Second pass (2026-12-01):** Engage step 2 now uses the first program, which outputs the formal summary, because the listener program prints neither the overall p-value nor the expected-count warning. Stale line numbers updated (ModelDesign, `GetCramersV`, `Visit`, PairwiseComparison).
- **Data table (2026-12-01):** the page now shows CourseChoices.csv (100 rows), SmallCourseChoices.csv (24 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
