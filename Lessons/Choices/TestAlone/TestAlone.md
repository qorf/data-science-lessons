# Running One Test Alone: Turning Off the Sequence

## Overview

When Quorum runs a test, it usually runs a **sequence**: checks of the test's assumptions before it, the test itself, and, for three or more groups, pairwise comparisons after it. A program can turn the steps before and after off and run **one test alone**. This page runs a one-way **analysis of variance (ANOVA)** that way, and asks what is lost.

### Goals

- Name the three parts of a sequence: the assumption checks, the test, and the pairwise comparisons.
- Explain why each part exists, and what the methods literature says about running checks first.
- Turn the checks and pairwise comparisons off with a test's options.
- Decide what a reader can and can't trust when a result comes from a test run alone.

## Warm up

A recipe says to check that the oven is hot before baking, and to taste the cake after. If you skip both steps, you still get a cake. What could go wrong that you wouldn't know about?

### Vocabulary

```csv
Term,Definition
Sequence,"The steps Quorum runs for one design: the checks before a test, the test, and the comparisons after it."
Assumption check,"A test of something the main test assumes, such as normal data or equal spreads."
Omnibus test,"A test of whether any of several groups differ, without saying which ones."
Pairwise comparison,"A test of one pair of groups, run after an omnibus test to find which groups differ."
F statistic,"In an ANOVA, the variation between the group means divided by the variation within the groups."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
GetPreparedTest,PreparedTest test = design:GetPreparedTest(frame),"Gives the test the design leads to, ready to set options on before running it."
IncludeAssumptionChecks,test:IncludeAssumptionChecks(false),"False leaves out the checks that run before the test."
IncludePairwise,test:IncludePairwise(false),"False leaves out the pairwise comparisons that run after the test."
Run,TestResult result = test:Run(),"Runs the test with its options and returns the result."
```

## Explore

### What the Sequence Is

The test here compares several means. Its technical name is the **one-way analysis of variance (one-way ANOVA)**; its own page covers where it came from. What this page is about is the sequence around it, which has no single inventor. For a one-way ANOVA, Quorum runs:

1. **Before:** the Shapiro-Wilk test of normality in each group, and the Brown-Forsythe test of equal variances across the groups, since the ANOVA assumes both.
2. **The test:** the one-way ANOVA, an omnibus test.
3. **After:** Tukey's honestly significant difference (HSD) test, comparing each pair of groups. John Tukey proposed comparing individual means after an analysis of variance in 1949 [1], because a significant F says only that some means differ, not which.

The checks reflect common advice to make sure an analysis's assumptions are reasonable for the data; the American Psychological Association's task force on statistical inference gave that advice in 1999 [2]. Running the checks as tests and then choosing the main test from their results is debated. Donald Zimmerman's simulations found that choosing a t-test from a preliminary test of equal variances did not protect against the problems unequal variances cause, and he argued for using the unequal-variances test from the start [3]. Quorum runs the checks and reports them, but by default doesn't switch tests because of them; you read them and decide.

**Running a test alone** turns off the steps before and after. Reasons to do it include having already checked the assumptions, having planned no pairwise comparisons, or wanting only the omnibus numbers.

### The Equations

The one-way ANOVA's F statistic divides the variation between groups by the variation within them. With k groups and N people in all:

<math display="block">
  <mi>F</mi><mo>=</mo>
  <mfrac>
    <mrow><msub><mi>SS</mi><mtext>between</mtext></msub><mo>/</mo><mo>(</mo><mi>k</mi><mo>−</mo><mn>1</mn><mo>)</mo></mrow>
    <mrow><msub><mi>SS</mi><mtext>within</mtext></msub><mo>/</mo><mo>(</mo><mi>N</mi><mo>−</mo><mi>k</mi><mo>)</mo></mrow>
  </mfrac>
</math>

SS<sub>between</sub> adds up, for every person, the squared distance from their group's mean to the overall mean; SS<sub>within</sub> adds up the squared distance from each person's score to their own group's mean. Each sum divided by its degrees of freedom is a mean square; the bottom one is the mean square error (MSE). Nothing in the equation changes when the checks are off: the same F comes out either way.

### Running It

The data set TeachingMethods is imaginary: 80 students, 20 in each of four teaching methods, with a `score` for each. The code asks for the design's test, turns off the steps before and after, and runs it.

<details>
<summary>The data: TeachingMethods.csv, 80 rows, columns student, method and score</summary>
<div role="region" aria-label="TeachingMethods data table" tabindex="0" style="max-height: 20em; overflow: auto;">
<table>
<caption>TeachingMethods.csv (imaginary): 80 rows</caption>
<thead><tr><th scope="col">student</th><th scope="col">method</th><th scope="col">score</th></tr></thead>
<tbody>
<tr><td>S01</td><td>Lecture</td><td>78.7</td></tr>
<tr><td>S02</td><td>Lecture</td><td>60.2</td></tr>
<tr><td>S03</td><td>Lecture</td><td>62</td></tr>
<tr><td>S04</td><td>Lecture</td><td>80.2</td></tr>
<tr><td>S05</td><td>Lecture</td><td>82.2</td></tr>
<tr><td>S06</td><td>Lecture</td><td>87.6</td></tr>
<tr><td>S07</td><td>Lecture</td><td>58.3</td></tr>
<tr><td>S08</td><td>Lecture</td><td>56.8</td></tr>
<tr><td>S09</td><td>Lecture</td><td>79.4</td></tr>
<tr><td>S10</td><td>Lecture</td><td>60.3</td></tr>
<tr><td>S11</td><td>Lecture</td><td>64.1</td></tr>
<tr><td>S12</td><td>Lecture</td><td>89</td></tr>
<tr><td>S13</td><td>Lecture</td><td>64.1</td></tr>
<tr><td>S14</td><td>Lecture</td><td>63.1</td></tr>
<tr><td>S15</td><td>Lecture</td><td>74.3</td></tr>
<tr><td>S16</td><td>Lecture</td><td>58.9</td></tr>
<tr><td>S17</td><td>Lecture</td><td>75.9</td></tr>
<tr><td>S18</td><td>Lecture</td><td>69.3</td></tr>
<tr><td>S19</td><td>Lecture</td><td>70.8</td></tr>
<tr><td>S20</td><td>Lecture</td><td>71.8</td></tr>
<tr><td>S21</td><td>Discussion</td><td>76.6</td></tr>
<tr><td>S22</td><td>Discussion</td><td>80.9</td></tr>
<tr><td>S23</td><td>Discussion</td><td>88.1</td></tr>
<tr><td>S24</td><td>Discussion</td><td>71.1</td></tr>
<tr><td>S25</td><td>Discussion</td><td>82.7</td></tr>
<tr><td>S26</td><td>Discussion</td><td>75.2</td></tr>
<tr><td>S27</td><td>Discussion</td><td>87.2</td></tr>
<tr><td>S28</td><td>Discussion</td><td>72.8</td></tr>
<tr><td>S29</td><td>Discussion</td><td>69.9</td></tr>
<tr><td>S30</td><td>Discussion</td><td>71.3</td></tr>
<tr><td>S31</td><td>Discussion</td><td>76.3</td></tr>
<tr><td>S32</td><td>Discussion</td><td>85.5</td></tr>
<tr><td>S33</td><td>Discussion</td><td>72.5</td></tr>
<tr><td>S34</td><td>Discussion</td><td>82.7</td></tr>
<tr><td>S35</td><td>Discussion</td><td>69.5</td></tr>
<tr><td>S36</td><td>Discussion</td><td>74</td></tr>
<tr><td>S37</td><td>Discussion</td><td>73.4</td></tr>
<tr><td>S38</td><td>Discussion</td><td>74.3</td></tr>
<tr><td>S39</td><td>Discussion</td><td>98.2</td></tr>
<tr><td>S40</td><td>Discussion</td><td>73.8</td></tr>
<tr><td>S41</td><td>Project</td><td>86.3</td></tr>
<tr><td>S42</td><td>Project</td><td>63</td></tr>
<tr><td>S43</td><td>Project</td><td>68.9</td></tr>
<tr><td>S44</td><td>Project</td><td>65.2</td></tr>
<tr><td>S45</td><td>Project</td><td>82.3</td></tr>
<tr><td>S46</td><td>Project</td><td>75.3</td></tr>
<tr><td>S47</td><td>Project</td><td>69.3</td></tr>
<tr><td>S48</td><td>Project</td><td>69.9</td></tr>
<tr><td>S49</td><td>Project</td><td>85.3</td></tr>
<tr><td>S50</td><td>Project</td><td>82.2</td></tr>
<tr><td>S51</td><td>Project</td><td>77.2</td></tr>
<tr><td>S52</td><td>Project</td><td>80.6</td></tr>
<tr><td>S53</td><td>Project</td><td>92.2</td></tr>
<tr><td>S54</td><td>Project</td><td>79</td></tr>
<tr><td>S55</td><td>Project</td><td>91.3</td></tr>
<tr><td>S56</td><td>Project</td><td>82.3</td></tr>
<tr><td>S57</td><td>Project</td><td>94.8</td></tr>
<tr><td>S58</td><td>Project</td><td>88.7</td></tr>
<tr><td>S59</td><td>Project</td><td>84.7</td></tr>
<tr><td>S60</td><td>Project</td><td>76.8</td></tr>
<tr><td>S61</td><td>Online</td><td>66.4</td></tr>
<tr><td>S62</td><td>Online</td><td>68.9</td></tr>
<tr><td>S63</td><td>Online</td><td>65.6</td></tr>
<tr><td>S64</td><td>Online</td><td>73.7</td></tr>
<tr><td>S65</td><td>Online</td><td>68.9</td></tr>
<tr><td>S66</td><td>Online</td><td>70.9</td></tr>
<tr><td>S67</td><td>Online</td><td>73.7</td></tr>
<tr><td>S68</td><td>Online</td><td>67.7</td></tr>
<tr><td>S69</td><td>Online</td><td>79</td></tr>
<tr><td>S70</td><td>Online</td><td>73.2</td></tr>
<tr><td>S71</td><td>Online</td><td>65.8</td></tr>
<tr><td>S72</td><td>Online</td><td>69.3</td></tr>
<tr><td>S73</td><td>Online</td><td>50.1</td></tr>
<tr><td>S74</td><td>Online</td><td>65.7</td></tr>
<tr><td>S75</td><td>Online</td><td>66.8</td></tr>
<tr><td>S76</td><td>Online</td><td>69.8</td></tr>
<tr><td>S77</td><td>Online</td><td>72.5</td></tr>
<tr><td>S78</td><td>Online</td><td>73.8</td></tr>
<tr><td>S79</td><td>Online</td><td>61.8</td></tr>
<tr><td>S80</td><td>Online</td><td>68</td></tr>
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
frame:Load("TeachingMethods.csv")
ModelDesign design
design:AddCategoricalInput("method")
design:AddNumericalOutput("score")
PreparedTest test = design:GetPreparedTest(frame)
test:IncludeAssumptionChecks(false)
test:IncludePairwise(false)
TestResult result = test:Run()
output result:GetFormalSummary()
```

The output describes each group's mean and then reports only the test:

> The effect of method on score was significant, F(3, 76) = 8.73, MSE = 68.93, p < .001, η² = .26, 95% CI [.08, .38].

Here 3 and 76 are the degrees of freedom (k − 1 and N − k), MSE is the mean square error, η² is eta squared, the share of the variation in score that goes with method [4], and CI is a confidence interval for η². By hand: the sum of squares between groups is 1806.26 on 3 degrees of freedom, a mean square of 602.09, so F ≈ 602.09 / 68.93 ≈ 8.73.

## Engage

The goal of this activity is to read a result critically when its checks were turned off. Work in pairs, in the block editor and then on paper.

1. Run the starting program and keep its output.
2. Delete the two lines that turn the steps off, and run it again. (This is the full sequence that the one-way ANOVA's own page runs.)
3. Lay the two outputs side by side. List every sentence the second one has that the first doesn't.

Then discuss:
- Which assumption checks ran in the second output, and what did they find? Does anything there make you less sure of the F test in the first output?
- The first output says the effect was "significant" because p < .05, a convention rather than a law of nature. If the first output were all you had, what would a reader be missing, besides the checks?
- When would running the test alone be a reasonable choice, and what should a write-up say so a reader knows the checks were skipped?

## Wrap up

Quorum runs a sequence for each design: checks before, the test, and comparisons after. `IncludeAssumptionChecks(false)` and `IncludePairwise(false)` run the test alone, with the same statistic but without the information around it. What should you know about your data before you decide to skip the checks?

Next: [Designs With No Test Yet](../Choices/NoTest.md).

## References

1. Tukey, J. W. (1949). [Comparing individual means in the analysis of variance](https://doi.org/10.2307/3001913). *Biometrics, 5*(2), 99–114.
2. Wilkinson, L., & the Task Force on Statistical Inference. (1999). [Statistical methods in psychology journals: Guidelines and explanations](https://doi.org/10.1037/0003-066X.54.8.594). *American Psychologist, 54*(8), 594–604.
3. Zimmerman, D. W. (2004). [A note on preliminary tests of equality of variances](https://doi.org/10.1348/000711004849222). *British Journal of Mathematical and Statistical Psychology, 57*(1), 173–181.
4. Olejnik, S., & Algina, J. (2003). [Generalized eta and omega squared statistics: Measures of effect size for some common research designs](https://doi.org/10.1037/1082-989X.8.4.434). *Psychological Methods, 8*(4), 434–447.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Choices/TestAloneExample.quorum`, data `StudentChoices/Data/TeachingMethods.csv`. The starting program is its `Run` action without the class, with `test:Run()` stored in `result` so the summary can be printed.
- **Output:** the quoted sentence is copied from the StudentChoices log ([75/79]), re-checked against the log regenerated 2026-11-30 20:39: it now prints η² with a 95% CI in place of ηG² (fixed 2026-11-30), and the page's text was updated. The CI [.08, .38] isn't in the R file; it matches a noncentral-F interval I computed in base R ([.084, .384]). [4] (Olejnik and Algina) is kept for η²: their paper defines eta squared before generalizing it (from memory, to verify). It matches R (`References/Choices/TestAloneExample.txt`: Sum Sq 1806.257, Df 3, F = 8.734, p = 4.76e-05, partial eta squared 0.2564). I worked out the hand calculation with Rscript `aov` on the CSV: method mean square 602.1, residual mean square 68.9 (log: MSE = 68.93). For a one-way design, eta squared and partial eta squared are the same: 1806.26 / (1806.26 + 76 × 68.93) = .256.
- **The sequence on the page:** from the full run of the same design, log [7/79] (`CompareSeveralMeansExample`): Shapiro-Wilk in each group, Brown-Forsythe ("Levene's Test … with median as center"), the ANOVA, then Tukey's HSD.
- **Library check:**
  - `ModelDesign:AddCategoricalInput` at `Statistics/Decisions/ModelDesign.quorum:428`, `AddNumericalOutput` at `:238`, `GetPreparedTest(DataFrame)` at `:1540`.
  - `PreparedTest:IncludeAssumptionChecks` at `PreparedTest.quorum:338`, `IncludePairwise` at `:354` (its comment: the pairwise comparisons run "whether or not the comparison is significant"), `Run` at `:441`. `IncludeRotation` (`:369`) is the PCA's equivalent, not used here.
  - `TestResult:GetFormalSummary` at `Results/TestResult.quorum:336`.
  - "By default doesn't switch tests because of them": the full run's summary reports a significant Brown-Forsythe test (p = .029) and still runs the classic ANOVA "because … equal variances were assumed (the default for more than two groups)" (`TestRunner.quorum:1413`). Worth confirming this is the intended reading.
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): all four DOIs resolve, and authors, year, title, journal, volume and issue match. Crossref gives only the first page for [1]; its last page (114) is from memory. Crossref lists [2]'s second author as blank (the task force); the "& the Task Force on Statistical Inference" is the usual form, from memory.
- **To verify (written from memory):** that Wilkinson et al. (1999) advise checking that assumptions are reasonable for the data (I recall an "Assumptions" paragraph in its Results section); the summary of Zimmerman (2004)'s finding and recommendation; that Tukey (1949) is the right original for comparing means after an ANOVA (the HSD itself is often cited to Tukey's unpublished 1953 manuscript).
- **No inventor:** as asked, the page names no inventor for the sequence and cites only the methods papers above. The ANOVA's history is left to the CompareSeveralMeans page.
- **Engage answers:**
  1–3. The full run (log [7/79]) adds: the Shapiro-Wilk results for each method (Discussion W = .88, p = .015; Online W = .88, p = .016, both differing from normal), the Brown-Forsythe test (F(3, 76) = 3.18, p = .029, unequal variances), and six Tukey comparisons (four pairs differ: Lecture–Discussion, Lecture–Project, Discussion–Online, Project–Online).
  - Yes (the robustness remarks here are from memory): unequal variances with equal group sizes is less of a worry than with unequal sizes, but a reader might prefer Welch's ANOVA (`AssumeEqualVariances(false)`, the CompareSeveralMeansUnequalVariances page). Normality failing in two groups of 20 is a smaller concern for an ANOVA, but worth reporting.
  - Missing: which groups differ, the confidence in the assumptions, and anything beyond the omnibus effect size.
  - Reasonable when the checks were done another way or the comparisons were planned in advance; the write-up should say the checks or comparisons were not run.
- **Second pass (2026-12-01):** updated stale line numbers.
- **Data table (2026-12-01):** the page now shows TeachingMethods.csv (80 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
