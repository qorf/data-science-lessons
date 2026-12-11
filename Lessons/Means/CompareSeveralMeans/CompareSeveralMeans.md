# Comparing Several Means: One-Way Analysis of Variance

## Overview

An **analysis of variance (ANOVA)** asks whether three or more groups' averages differ by more than chance would explain. Quorum runs a **one-way ANOVA** when a design has one numerical output and one categorical input with three or more groups. Unless told otherwise, it assumes the groups are equally spread out. Afterwards it compares each pair of groups with **Tukey's honestly significant difference (HSD) test**.

### Goals

- Name the test both ways: comparing several means, and the one-way ANOVA.
- Read the F statistic as variation between groups compared with variation within them.
- Run the test, and read both the ANOVA and the pairwise comparisons in its formal summary.
- Judge from the output whether the test's assumptions held.

## Warm up

Four teaching methods are each tried with 20 students. Why not just run a t-test on every pair of methods? With four methods there are six pairs. If each t-test has a 5% chance of a false alarm, what might happen to the chance of at least one false alarm across all six?

### Vocabulary

```csv
Term,Definition
Analysis of variance (ANOVA),"A test of whether several groups' means differ, made by comparing two kinds of variation."
Between-group variation,"How far the group means are from the overall mean."
Within-group variation,"How far the values are from their own group's mean."
F statistic,"Between-group variation divided by within-group variation, each scaled by its degrees of freedom."
Pairwise comparison,"A test of one pair of groups, run after the ANOVA, with a correction for making many comparisons."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
AddCategoricalInput,"design:AddCategoricalInput(""method"")","Names the column that splits the data into groups."
AddNumericalOutput,"design:AddNumericalOutput(""score"")","Names the column being measured."
Run,TestResult result = design:Run(frame),"Chooses the test that fits the design and the data, runs it with its checks and pairwise comparisons, and returns the result."
GetFormalSummary,output result:GetFormalSummary(),"Gives the result as a write-up in the style of the American Psychological Association (APA)."
```

## Explore

### What the Test Is

The test compares several means. Its technical name is the **one-way analysis of variance**, or one-way ANOVA. Ronald Fisher introduced the idea of splitting variation into parts, and the word "variance", in a 1919 paper on inheritance [1]. With William Mackenzie, he published one of the first analysis of variance tables, for an experiment on potato varieties [2]. A significant ANOVA says only that some means differ. John Tukey's work on comparing individual means after an ANOVA [3] led to the HSD test Quorum runs next, and Clyde Kramer extended it to groups of unequal sizes [4].

### The Equations

For k groups with sizes nⱼ and means x̄ⱼ, an overall mean x̄, N values in all, and each value xᵢⱼ:

<math display="block">
  <mi>F</mi><mo>=</mo>
  <mfrac>
    <mrow>
      <munderover><mo>∑</mo><mrow><mi>j</mi><mo>=</mo><mn>1</mn></mrow><mi>k</mi></munderover>
      <msub><mi>n</mi><mi>j</mi></msub>
      <msup><mrow><mo>(</mo><msub><mover><mi>x</mi><mo>¯</mo></mover><mi>j</mi></msub><mo>−</mo><mover><mi>x</mi><mo>¯</mo></mover><mo>)</mo></mrow><mn>2</mn></msup>
      <mo>/</mo><mo>(</mo><mi>k</mi><mo>−</mo><mn>1</mn><mo>)</mo>
    </mrow>
    <mrow>
      <munder><mo>∑</mo><mi>j</mi></munder><munder><mo>∑</mo><mi>i</mi></munder>
      <msup><mrow><mo>(</mo><msub><mi>x</mi><mrow><mi>i</mi><mi>j</mi></mrow></msub><mo>−</mo><msub><mover><mi>x</mi><mo>¯</mo></mover><mi>j</mi></msub><mo>)</mo></mrow><mn>2</mn></msup>
      <mo>/</mo><mo>(</mo><mi>N</mi><mo>−</mo><mi>k</mi><mo>)</mo>
    </mrow>
  </mfrac>
</math>

The top is the between-group mean square, and the bottom is the within-group mean square, often called the mean square error (MSE). If the groups don't really differ, both estimate the same variance, and F is near 1. The degrees of freedom are k − 1 and N − k.

### Running It

The data set TeachingMethods is imaginary: 80 students, 20 for each of four teaching methods (Discussion, Lecture, Online and Project), with a `score` for each.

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
use Libraries.Compute.Statistics.Decisions.Results.TestResult

DataFrame frame
frame:Load("TeachingMethods.csv")
ModelDesign design
design:AddCategoricalInput("method")
design:AddNumericalOutput("score")
TestResult result = design:Run(frame)
output result:GetFormalSummary()
```

Its output has three parts: the checks that ran first, the ANOVA, and the pairwise comparisons. The ANOVA's sentence is:

> The effect of method on score was significant, F(3, 76) = 8.73, MSE = 68.93, p < .001, η² = .26, 95% CI [.08, .38].

Here 3 and 76 are the degrees of freedom (4 − 1 and 80 − 4), MSE is the mean square error, η² is eta squared, the share of the variation in scores that goes with the method, and CI is a confidence interval for η². By hand: the between-group sum of squares is 1806.26, so the between-group mean square is 1806.26 / 3 ≈ 602.09, and F ≈ 602.09 / 68.93 ≈ 8.73.

## Engage

The goal of this activity is to read the output critically. Work in pairs, in the block editor, with paper for notes.

1. Run the starting program. List every check that ran before the ANOVA, and what each one found.
2. The ANOVA assumes the scores in each group are roughly normal and equally spread out. According to your list, did those assumptions hold?
3. Read the "Choice" text with `output result:GetChoice():ToText()`, and the first paragraph of the formal summary. Why did Quorum run the classic ANOVA anyway?
4. Now read this output from a different imaginary data set, UnevenSpread: three sections of 12, 25 and 40 students, with standard deviations of about 6, 10 and 19. It was run with the same code and the defaults:

   > The Brown-Forsythe test found that the variances differed significantly across the groups, F(2, 74) = 7.77, p < .001.
   >
   > The effect of section on score was significant, F(2, 74) = 3.89, MSE = 221.95, p = .025, η² = .10, 95% CI [.00, .22].

   The pairwise comparisons that followed found no pair of sections that differed significantly. How can the ANOVA be significant while no pair is?

Then discuss:
- Which of these two outputs would you trust less, and why? What would you change in the code to respect the failed check? The next page shows one way.
- A reader of the TeachingMethods result needs more than "p < .001". Name two other things in the output a reader needs, and why.
- The output says "significant" when p < .05. That cut-off is a convention. How does running six pairwise comparisons change what a 5% false alarm rate means?

## Wrap up

A one-way ANOVA tests whether several means differ, by comparing variation between groups with variation within them. Quorum then compares each pair with Tukey's HSD test. When the checks before it fail, what should you do before trusting the result?

Next: [Comparing Several Means with Unequal Spreads: Welch's Analysis of Variance](../Means/CompareSeveralMeansUnequalVariances.md).

## References

1. Fisher, R. A. (1919). [The correlation between relatives on the supposition of Mendelian inheritance](https://doi.org/10.1017/S0080456800012163). *Transactions of the Royal Society of Edinburgh, 52*(2), 399–433.
2. Fisher, R. A., & Mackenzie, W. A. (1923). [Studies in crop variation. II. The manurial response of different potato varieties](https://doi.org/10.1017/S0021859600003592). *The Journal of Agricultural Science, 13*(3), 311–320.
3. Tukey, J. W. (1949). [Comparing individual means in the analysis of variance](https://doi.org/10.2307/3001913). *Biometrics, 5*(2), 99–114.
4. Kramer, C. Y. (1956). [Extension of multiple range tests to group means with unequal numbers of replications](https://doi.org/10.2307/3001469). *Biometrics, 12*(3), 307–310.

---

## Review notes (not part of the page)

- **Source examples:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Means/CompareSeveralMeansExample.quorum` (data `StudentChoices/Data/TeachingMethods.csv`); the boundary `CompareSeveralMeansIgnoringSpreadExample.quorum` (data `UnevenSpread.csv`), quoted in Engage. The page's code is `CompareSeveralMeansExample`'s `Run` action without its class.
- **Output:** the ANOVA sentence is copied from the StudentChoices log ([7/79]); the two Engage sentences from [9/79]. Re-checked against the log regenerated 2026-11-30 20:39: the ANOVA sentences now print η² with a 95% CI in place of ηG² (fixed 2026-11-30: ηG² is now kept for repeated and mixed designs); the page's text was updated to match. The CIs aren't in the R files; I checked them with a noncentral-F interval in base R (uniroot on `pf(F, df1, df2, ncp)` at .975 and .025, η² = λ / (λ + df1 + df2 + 1)): [.084, .384] for [7] and [.000, .220] for [9], both matching. They match R (`References/Means/CompareSeveralMeansExample.txt`: F = 8.734, df 3 and 76, p = 4.76e-05, partial eta squared 0.256; `CompareSeveralMeansIgnoringSpreadExample.txt`: Brown-Forsythe F = 7.774, p = 0.00086; F = 3.891, p = 0.0247; Tukey adjusted p = .057, .087, .947). Tukey's six pairs in [7/79] match R's adjusted p-values. The hand calculation uses R's sum of squares (1806.257) and the log's MSE.
- **Library check:**
  - `ModelDesign:AddCategoricalInput` at `Statistics/Decisions/ModelDesign.quorum:428`, `AddNumericalOutput` at `:238`, `Run(DataFrame)` at `:1741`.
  - `TestResult:GetFormalSummary` at `Results/TestResult.quorum:336`, `GetChoice` at `:267`; `TestChoice:ToText` at `TestChoice.quorum:100`.
  - The result class is `CompareSeveralMeansResult` (`Results/Means/CompareSeveralMeansResult.quorum:47`); the pairwise class is `CompareMeansPairwiseResult`.
  - The sequence: `TestRunner.quorum:826–867` (normality, then equal variances, then pairwise). `PreparedTest.quorum:83–86`: pairwise comparisons run whether or not the ANOVA is significant. (The example's comment says "because it is significant, compares each pair"; the library comment says otherwise. Not on the page.)
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): all four DOIs resolve, and authors, year, title, journal, volume and issue match. Crossref dates [1] 1919 (the volume year); it is often cited as 1918, when it was read. Crossref gives only first pages for [3] and [4]; their last pages (114, 310) are from memory.
- **To verify (from memory):** that [2] has one of the first published ANOVA tables; that Tukey's HSD itself appeared in his unpublished 1953 manuscript, so [3] is cited as the work it grew from, not the HSD's origin.
- **Engage answers:**
  1–2. Shapiro-Wilk in each group (Discussion p = .015 and Online p = .016 non-normal), then Brown-Forsythe (p = .029, spreads differ). Both assumptions are in doubt.
  3. "equal variances were assumed (the default for more than two groups)": the library's default is the classic ANOVA for three or more groups; checks are reported, not used to switch tests.
  4. The ANOVA tests all means at once; Tukey's correction for three comparisons makes each pair harder to reach (adjusted p = .057, .087, .947), and the unequal spreads and sizes make the classic F unreliable.
  - Discussion: UnevenSpread (unequal sizes and spreads together); set `AssumeEqualVariances(false)` (the next page: Welch's F p = .013, and Games-Howell finds two pairs). A reader needs the effect size (η² = .26, 95% CI [.08, .38]), the group means and SDs, and which pairs differ. Six tests at .05 each would give up to about 1 − 0.95⁶ ≈ 26% chance of a false alarm without a correction.
- **Second pass (2026-12-01):** updated stale line numbers.
- **Data table (2026-12-01):** the page now shows TeachingMethods.csv (80 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
