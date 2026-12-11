# Correlating Each Pair: Pearson's r for Several Variables

## Overview

Sometimes there is no single output to explain, only several measurements whose relations are all of interest. Quorum then **correlates each pair**: it computes Pearson's r for every two variables in the design. It does this when a design has two or more numerical outputs and no inputs.

### Goals

- Name the test both ways: correlating each pair, and a matrix of Pearson correlations.
- Count how many pairs a set of variables makes, and why many tests raise the chance of a false alarm.
- Run the test on a data set with a model design, and read its formal summary.
- Judge which of many correlations deserve trust, and what the output leaves out.

## Warm up

You measure four things about each student: hours studied, hours slept, practice tests taken and exam score. How many different pairs can you make from four things? If each pair has a 1 in 20 chance of seeming related by accident, what happens when you test them all?

### Vocabulary

```csv
Term,Definition
Correlation matrix,"A table of the correlation between every pair of variables."
Pair,"Two variables taken together; four variables make six pairs."
False positive,"A result that comes out significant only by chance."
Multiple comparisons,"Running many tests at once, which makes at least one false positive more likely."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
AddNumericalOutput,"design:AddNumericalOutput(""sleep"")","Names a numerical column. With several outputs and no inputs, every pair is correlated."
Run,TestResult result = design:Run(frame),"Chooses the test that fits the design and the data, runs it, and returns the result."
GetFormalSummary,output result:GetFormalSummary(),"Gives the result as a write-up in the style of the American Psychological Association (APA)."
```

## Explore

### What the Test Is

The test correlates each pair of variables. Its technical name is a **matrix of Pearson product-moment correlations**: Pearson's r [1], from the page [Correlation: Pearson's r](../Correlation/Correlate.md), computed once for every pair. Each pair gets its own p-value, as if it were the only test. Olive Jean Dunn showed in 1961 how to keep the overall chance of a false positive at a chosen level across many tests, by dividing that level among them [2]; this is now called the Bonferroni correction. Quorum does not apply any such correction to the pairs, so the reader has to keep the number of tests in mind.

### The Equations

Each pair's r and t are worked out exactly as on the Pearson's r page. What is new is the number of tests. For k variables, the number of pairs is:

<math display="block">
  <mi>m</mi><mo>=</mo>
  <mfrac>
    <mrow><mi>k</mi><mo>(</mo><mi>k</mi><mo>−</mo><mn>1</mn><mo>)</mo></mrow>
    <mn>2</mn>
  </mfrac>
</math>

If every pair were really unrelated and the tests were independent, each at the level α (usually .05), the chance that at least one of the m tests comes out significant is:

<math display="block">
  <mn>1</mn><mo>−</mo><msup><mrow><mo>(</mo><mn>1</mn><mo>−</mo><mi>α</mi><mo>)</mo></mrow><mi>m</mi></msup>
</math>

Dunn's correction tests each pair at α / m instead.

### Running It

The data set StudyHabits is imaginary: 60 students, each with `hours` studied, hours of `sleep`, `practiceTests` taken and an `exam` score. Every column is named as an output, and there are no inputs.

<details>
<summary>The data: StudyHabits.csv, 60 rows, columns student, hours, sleep, practiceTests and exam</summary>
<div role="region" aria-label="StudyHabits data table" tabindex="0" style="max-height: 20em; overflow: auto;">
<table>
<caption>StudyHabits.csv (imaginary): 60 rows</caption>
<thead><tr><th scope="col">student</th><th scope="col">hours</th><th scope="col">sleep</th><th scope="col">practiceTests</th><th scope="col">exam</th></tr></thead>
<tbody>
<tr><td>S01</td><td>3.5</td><td>6.6</td><td>2</td><td>67</td></tr>
<tr><td>S02</td><td>16.5</td><td>6.8</td><td>3</td><td>88.4</td></tr>
<tr><td>S03</td><td>8.2</td><td>7</td><td>3</td><td>65.9</td></tr>
<tr><td>S04</td><td>4</td><td>5.4</td><td>3</td><td>62.3</td></tr>
<tr><td>S05</td><td>14.6</td><td>9.4</td><td>0</td><td>77.3</td></tr>
<tr><td>S06</td><td>10.8</td><td>5.2</td><td>2</td><td>83.9</td></tr>
<tr><td>S07</td><td>14.2</td><td>7</td><td>4</td><td>92.9</td></tr>
<tr><td>S08</td><td>10.5</td><td>8.2</td><td>4</td><td>89.8</td></tr>
<tr><td>S09</td><td>5.6</td><td>7.4</td><td>3</td><td>72.7</td></tr>
<tr><td>S10</td><td>19.1</td><td>6.5</td><td>3</td><td>89.4</td></tr>
<tr><td>S11</td><td>12.8</td><td>7</td><td>3</td><td>78.1</td></tr>
<tr><td>S12</td><td>4.8</td><td>7.3</td><td>3</td><td>69.4</td></tr>
<tr><td>S13</td><td>17.2</td><td>7.3</td><td>4</td><td>84.3</td></tr>
<tr><td>S14</td><td>2</td><td>7.6</td><td>2</td><td>70.6</td></tr>
<tr><td>S15</td><td>7.1</td><td>6.8</td><td>5</td><td>80</td></tr>
<tr><td>S16</td><td>4</td><td>6.7</td><td>2</td><td>57.6</td></tr>
<tr><td>S17</td><td>9.7</td><td>8.1</td><td>5</td><td>80.7</td></tr>
<tr><td>S18</td><td>15.9</td><td>7</td><td>2</td><td>96.7</td></tr>
<tr><td>S19</td><td>13.4</td><td>7.8</td><td>3</td><td>86.6</td></tr>
<tr><td>S20</td><td>6.1</td><td>7.6</td><td>3</td><td>73.5</td></tr>
<tr><td>S21</td><td>16.7</td><td>7.1</td><td>5</td><td>95.4</td></tr>
<tr><td>S22</td><td>10</td><td>5.9</td><td>3</td><td>72.4</td></tr>
<tr><td>S23</td><td>12.7</td><td>5.9</td><td>4</td><td>86.7</td></tr>
<tr><td>S24</td><td>10.6</td><td>6.7</td><td>1</td><td>81</td></tr>
<tr><td>S25</td><td>10.2</td><td>8.4</td><td>3</td><td>74.5</td></tr>
<tr><td>S26</td><td>9.4</td><td>5.5</td><td>3</td><td>77.2</td></tr>
<tr><td>S27</td><td>17.6</td><td>7.5</td><td>4</td><td>87.9</td></tr>
<tr><td>S28</td><td>10.9</td><td>6.3</td><td>3</td><td>77.7</td></tr>
<tr><td>S29</td><td>2.7</td><td>7.4</td><td>2</td><td>63.4</td></tr>
<tr><td>S30</td><td>12.1</td><td>7.9</td><td>2</td><td>79.4</td></tr>
<tr><td>S31</td><td>5.1</td><td>7.4</td><td>5</td><td>85</td></tr>
<tr><td>S32</td><td>18.2</td><td>6.2</td><td>2</td><td>76.5</td></tr>
<tr><td>S33</td><td>6.4</td><td>6.9</td><td>1</td><td>73.8</td></tr>
<tr><td>S34</td><td>5.9</td><td>6.2</td><td>5</td><td>59.1</td></tr>
<tr><td>S35</td><td>10.5</td><td>6.2</td><td>5</td><td>65.3</td></tr>
<tr><td>S36</td><td>3.1</td><td>8</td><td>3</td><td>69</td></tr>
<tr><td>S37</td><td>10.5</td><td>6.7</td><td>3</td><td>84.2</td></tr>
<tr><td>S38</td><td>6.6</td><td>6.2</td><td>5</td><td>71.8</td></tr>
<tr><td>S39</td><td>12.3</td><td>7.6</td><td>2</td><td>91.9</td></tr>
<tr><td>S40</td><td>5.5</td><td>8.5</td><td>3</td><td>80.2</td></tr>
<tr><td>S41</td><td>10.2</td><td>8.4</td><td>2</td><td>92.3</td></tr>
<tr><td>S42</td><td>11.7</td><td>6.4</td><td>7</td><td>90.2</td></tr>
<tr><td>S43</td><td>18.2</td><td>8.6</td><td>8</td><td>106.7</td></tr>
<tr><td>S44</td><td>3.2</td><td>7.2</td><td>2</td><td>66.8</td></tr>
<tr><td>S45</td><td>19.5</td><td>7.3</td><td>1</td><td>104.3</td></tr>
<tr><td>S46</td><td>11.3</td><td>7.5</td><td>7</td><td>80</td></tr>
<tr><td>S47</td><td>14.2</td><td>6</td><td>4</td><td>86.2</td></tr>
<tr><td>S48</td><td>5</td><td>6.5</td><td>2</td><td>84.2</td></tr>
<tr><td>S49</td><td>12</td><td>6.8</td><td>5</td><td>88.7</td></tr>
<tr><td>S50</td><td>4.1</td><td>9.5</td><td>2</td><td>81.2</td></tr>
<tr><td>S51</td><td>9.5</td><td>5.8</td><td>2</td><td>76.2</td></tr>
<tr><td>S52</td><td>18.8</td><td>7</td><td>3</td><td>89.7</td></tr>
<tr><td>S53</td><td>16.6</td><td>8.2</td><td>5</td><td>78.8</td></tr>
<tr><td>S54</td><td>10.1</td><td>7.3</td><td>4</td><td>79.9</td></tr>
<tr><td>S55</td><td>14</td><td>9.1</td><td>0</td><td>84.1</td></tr>
<tr><td>S56</td><td>15.1</td><td>7</td><td>2</td><td>85.7</td></tr>
<tr><td>S57</td><td>13.6</td><td>7.3</td><td>1</td><td>79.4</td></tr>
<tr><td>S58</td><td>7.4</td><td>6.9</td><td>2</td><td>67.3</td></tr>
<tr><td>S59</td><td>9.4</td><td>5.8</td><td>3</td><td>67.8</td></tr>
<tr><td>S60</td><td>18.7</td><td>6.8</td><td>2</td><td>95.2</td></tr>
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
frame:Load("StudyHabits.csv")
ModelDesign design
design:AddNumericalOutput("hours")
design:AddNumericalOutput("sleep")
design:AddNumericalOutput("practiceTests")
design:AddNumericalOutput("exam")
TestResult result = design:Run(frame)
output result:GetFormalSummary()
```

Its output begins with each variable's mean (M) and standard deviation (SD), then reports all six pairs in one sentence:

> hours and sleep were not significantly correlated, r(58) = .03, p = .792, 95% CI [-.22, .29]; hours and practiceTests were not significantly correlated, r(58) = .10, p = .463, 95% CI [-.16, .34]; hours and exam were significantly positively correlated, r(58) = .72, p < .001, 95% CI [.58, .83]; sleep and practiceTests were not significantly correlated, r(58) = -.09, p = .484, 95% CI [-.34, .17]; sleep and exam were not significantly correlated, r(58) = .22, p = .086, 95% CI [-.03, .45]; and practiceTests and exam were not significantly correlated, r(58) = .17, p = .183, 95% CI [-.08, .41].

Each r(58) is a Pearson correlation with 58 degrees of freedom, and CI is a confidence interval. By hand: four variables make 4 × 3 / 2 = 6 pairs. If none were related, the chance of at least one false positive would be about 1 − .95⁶ ≈ .26, and Dunn's correction would test each pair at .05 / 6 ≈ .008.

## Engage

The goal of this activity is to read many results at once with a critical eye. Work in pairs, on paper or with index cards. Write each of the six pairs from the output on its own card, with its r, p and confidence interval.

Steps:

1. Sort the cards from strongest to weakest correlation, ignoring the sign. Then sort them by p-value. Do the two orders agree? Why would they, when every pair has the same number of students?
2. Mark the pairs that would still count as significant at .05 / 6 ≈ .008. Does the conclusion change?
3. For the pair sleep and exam (p = .086), write one sentence a careless reader might write, and one that a careful reader would write instead. What does its confidence interval add?
4. List what the output does not tell you: which checks ran before the test, whether any relation is curved, whether one student pulls a correlation, and whether any variable causes another. For each, say what you would do to find out.

Then discuss:
- Suppose a study measured 20 variables and reported only the pairs with p < .05. How many pairs would it have tested, and how many might be significant by chance alone?
- The cut-off p < .05 is a convention, not a law of nature. Should a study decide in advance which pairs it cares about? Why?

## Wrap up

With several numerical outputs and no inputs, Quorum correlates every pair, and reports each p-value as if it were the only test. How should the number of pairs change the way you read a table of correlations?

Next: [Correlating Categories: Cramér's V](../Correlation/CorrelateCategories.md).

## References

1. Pearson, K. (1895). [Note on regression and inheritance in the case of two parents](https://doi.org/10.1098/rspl.1895.0041). *Proceedings of the Royal Society of London, 58*(347–352), 240–242.
2. Dunn, O. J. (1961). [Multiple comparisons among means](https://doi.org/10.1080/01621459.1961.10482090). *Journal of the American Statistical Association, 56*(293), 52–64.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Correlation/CorrelateEachPairExample.quorum`, data `StudentChoices/Data/StudyHabits.csv`. The page's code is its `Run` action as a top-level program.
- **Output:** the quoted sentence is copied from the StudentChoices log ([27/79]). All six coefficients, t values and p-values match R (`References/Correlation/CorrelateEachPairExample.txt`). The confidence intervals are not in the R file; they use Fisher's z (`Statistics/Analysis/EffectSizeInterval.quorum:143–181`), and the hours–exam interval matches my hand check on the Pearson's r page.
- **Unadjusted p-values:** the library reports each pair's p-value without any correction for six tests (they equal R's single `cor.test` p-values). The page says so, in "What the Test Is" and in Engage. This is a known limit to flag, not hide.
- **Library check:**
  - `ModelDesign:AddNumericalOutput` `:238`, `Run` `:1741` (`Statistics/Decisions/ModelDesign.quorum`).
  - `TestResult:GetFormalSummary` `Results/TestResult.quorum:336`.
  - The result class is `CorrelateResult` (`Results/Correlation/CorrelateResult.quorum:42`) with several pairs; its comment says that with several pairs there is no single overall test, so `HasModelSignificance` is false. Pairs come from `CorrelationResult:GetPairs` (`Results/Correlation/CorrelationResult.quorum:24`). Choice text "correlate each pair (Pearson)" at `TestChooser.quorum:574`.
- **Engage answers:**
  1. Yes: with the same n for every pair, p depends only on |r|, so the two orders agree.
  2. Only hours and exam (p < .001) stays significant; at .05 nothing else was significant anyway, so the conclusion doesn't change here.
  3. Careless: "sleep has no effect on exam scores." Careful: "the data did not show a significant correlation; the interval [-.03, .45] includes no relation and also a moderate positive one."
  4. No checks ran (the Log shows none); curves and outliers need a scatter plot or the ranked version; causation needs a design with random assignment.
  - Discussion: 20 variables make 190 pairs; at .05, about 9.5 would be expected by chance if none were related (190 × .05).
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): both DOIs resolve; authors, year, title, journal, volume, issue and pages copied from Crossref (Pearson's issue given by Crossref as "347–352").
- **To verify (written from memory):** that Dunn's 1961 paper is the usual source for what is now called the Bonferroni correction (the inequality itself is older, from Carlo Emilio Bonferroni in the 1930s; not cited, no DOI checked). The 1 − (1 − α)^m formula assumes independent tests, which these six are not exactly; the page says "if ... the tests were independent".
- **Second pass (2026-12-01):** What the Test Is now links to the Pearson's r page instead of saying "the previous page" (the previous page is Spearman's); stale `path:line` citations updated (ModelDesign, TestChooser).
- **Data table (2026-12-01):** the page now shows StudyHabits.csv (60 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
