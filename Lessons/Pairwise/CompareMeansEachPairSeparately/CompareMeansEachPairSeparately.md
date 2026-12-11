# Comparing Each Pair of Means Separately: Pairwise t-tests

## Overview

Pairwise comparisons test every pair of groups, with a correction for making many comparisons at once. **Testing each pair separately** doesn't fit a model of all the groups. It runs an ordinary **t-test for each pair**, then applies **Bonferroni's correction**. With equal variances, Quorum gives every pair the same spread: the pooled standard deviation of all the groups.

### Goals

- Name the test both ways: comparing each pair of means separately, and pairwise Student's t-tests with a pooled standard deviation and Bonferroni's correction.
- Explain what "pooled across all the groups" changes compared with a t-test on two groups alone.
- Run the test with each pair tested separately, and read its formal summary.
- Rewrite the result for a general reader without losing accuracy.

## Warm up

You have four groups and want to compare Lecture with Discussion. Should the spread you use come only from those two groups, or from all four? What would each choice gain or lose?

### Vocabulary

```csv
Term,Definition
Pairwise t-tests,"A separate t-test for each pair of groups."
Pooled standard deviation,"One spread for all groups, combined from each group's spread."
Bonferroni's correction,"Multiplying each p-value by the number of comparisons, stopping at 1."
Adjusted p-value,"A p-value corrected for the number of comparisons, so it can be judged against .05 as usual."
Degrees of freedom,"How many values are free to vary once the means are known; here, all the people minus the number of groups."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
TestEachPairSeparately,test:TestEachPairSeparately(true),"Tests each pair with its own t-test, with Bonferroni's correction."
AssumeEqualVariances,test:AssumeEqualVariances(true),"Treats the groups as equally spread out, so the standard deviation is pooled across all of them."
```

## Explore

### What the Test Is

The test compares each pair of means separately. Its technical name is **pairwise Student's t-tests with a pooled standard deviation and Bonferroni's correction**. The method has no single inventor. Each test is Student's t-test [1]. Using one pooled spread from every group for each pair goes back to Ronald Fisher's least significant difference [2], which made no correction for the number of pairs. Olive Jean Dunn showed in 1961 how Bonferroni's inequality could correct for it: multiply each p-value by the number of comparisons [3]. Pooling across all groups gives each test more degrees of freedom than two groups alone would, which makes small differences easier to detect, but it is only fair when the groups really are about equally spread out.

### The Equations

For groups i and j, with means x̄ᵢ and x̄ⱼ and sizes nᵢ and nⱼ, and sₚ the pooled standard deviation of all k groups:

<math display="block">
  <mi>t</mi><mo>=</mo>
  <mfrac>
    <mrow><msub><mover><mi>x</mi><mo>¯</mo></mover><mi>i</mi></msub><mo>−</mo><msub><mover><mi>x</mi><mo>¯</mo></mover><mi>j</mi></msub></mrow>
    <mrow>
      <msub><mi>s</mi><mi>p</mi></msub>
      <msqrt>
        <mfrac><mn>1</mn><msub><mi>n</mi><mi>i</mi></msub></mfrac>
        <mo>+</mo>
        <mfrac><mn>1</mn><msub><mi>n</mi><mi>j</mi></msub></mfrac>
      </msqrt>
    </mrow>
  </mfrac>
</math>

The degrees of freedom are N − k, where N is the number of people. With m comparisons, each p-value becomes min(1, m × p).

### Running It

The data set TeachingMethods is imaginary: 80 students, 20 taught by each of four methods (Lecture, Discussion, Project and Online), with a `score` for each.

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
PreparedTest test = design:GetPairwiseTest(frame)
test:TestEachPairSeparately(true)
test:AssumeEqualVariances(true)
TestResult result = test:Run()
output result:GetFormalSummary()
```

Its output reports each of the six pairs in turn:

> Pairwise comparisons with Student's t-tests with a Bonferroni correction showed that Lecture and Discussion differed significantly (difference = -7.45, t(76) = -2.84, p = .035); Lecture and Project differed significantly (difference = -9.41, t(76) = -3.59, p = .004); Lecture and Online did not differ significantly (difference = 1.77, t(76) = 0.67, p = 1.000); Discussion and Project did not differ significantly (difference = -1.97, t(76) = -0.75, p = 1.000); Discussion and Online differed significantly (difference = 9.22, t(76) = 3.51, p = .005); and Project and Online differed significantly (difference = 11.18, t(76) = 4.26, p < .001).

The 76 is N − k = 80 − 4: every pair uses all 80 students' spread, not just its own 40. Each difference is the first group's mean minus the second's, so a negative difference and a negative t mean the first group's mean is lower. The four means are Lecture 70.35, Discussion 77.80, Project 79.77 and Online 68.58. By hand: the pooled standard deviation is 8.30, so the standard error is 8.30 × √(1/20 + 1/20) ≈ 2.63 and t ≈ (70.35 − 77.80) / 2.63 ≈ −2.84.

## Engage

The goal of this activity is to report the result for a general reader, such as a school newsletter, without losing accuracy. Work in pairs, on paper. Use the full formal summary from Running It (all six pairs) and the four means above.

1. Each partner writes three or four plain sentences that say which methods differed and in which direction. No symbols: no t, p or degrees of freedom.
2. Swap and check your partner's version against the formal summary. Mark anything that:
   - says "proved" or "always";
   - drops the direction (which method was higher);
   - turns "did not differ significantly" into "were the same";
   - claims a method caused higher scores, without saying how students were placed in methods.
3. Together, write one final version. Decide where to mention that six comparisons were made and corrected for, and how to say it in plain words.

Then discuss: the newsletter reader can't check the p-values. What number would you add so they can judge how large a difference is, and how would you explain it?

## Wrap up

Pairwise t-tests with a pooled standard deviation test each pair on its own, using the spread of all the groups, and Bonferroni's correction keeps the many tests honest. How does pooling help, and when could it mislead?

Next: [Comparing Each Pair of Means Separately, with Unequal Spreads: Pairwise Welch's t-tests](../Pairwise/CompareMeansEachPairSeparatelyUnequalVariances.md).

## References

1. Student [W. S. Gosset]. (1908). [The probable error of a mean](https://doi.org/10.2307/2331554). *Biometrika, 6*(1), 1–25.
2. Fisher, R. A. (1935). *The design of experiments*. Oliver and Boyd.
3. Dunn, O. J. (1961). [Multiple comparisons among means](https://doi.org/10.1080/01621459.1961.10482090). *Journal of the American Statistical Association, 56*(293), 52–64.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Pairwise/CompareMeansEachPairSeparatelyExample.quorum`, data `StudentChoices/Data/TeachingMethods.csv`. The page's code is that example's `Run` action without its class, with `return test:Run()` split into two lines.
- **Output:** the quoted sentence (all six pairs) is copied from the StudentChoices log ([53/79]), re-checked against the log regenerated 2026-11-30 20:39: each pair now has its difference (fixed 2026-11-30), and the page's text no longer says the differences are missing. The quote used to stop after three pairs with "…"; it is now whole. t and p are unchanged and still match R. It matches the second block of R's reference (`References/Pairwise/CompareMeansEachPairSeparatelyExample.txt`, `pairwise.t.test` with its default pooled SD, Bonferroni): .0350, .0045, 1, 1, .0035, .00035. R's first block ("each pair alone", df = 38, e.g. Lecture–Discussion Bonferroni p = .071) is a different method; Quorum does not match it and isn't meant to, per the example's comment.
- **Same numbers as the strict page:** with one categorical input, these t and p values equal those of `CorrectForChosenPairs` (Log [52/79]). Now only the name distinguishes them (the differences match too).
- **Missing differences:** fixed 2026-11-30; the key numbers now give the differences (e.g. Lecture − Discussion = −7.45, matching the CSV means).
- **Hand calculation** from the CSV: pooled MSE 68.932, sₚ = 8.3026, SE = 2.6255, t = −2.838.
- **Library check:**
  - `ModelDesign:AddCategoricalInput` `Statistics/Decisions/ModelDesign.quorum:428`, `AddNumericalOutput` `:238`, `GetPairwiseTest` `:1645`.
  - `PreparedTest:TestEachPairSeparately` `Statistics/Decisions/PreparedTest.quorum:209`, `AssumeEqualVariances` `:394`, `Run` `:441`.
  - `TestResult:GetFormalSummary` `Results/TestResult.quorum:336`.
  - Result class `Results/Pairwise/CompareMeansEachPairSeparatelyResult.quorum`: report name "Student's t-tests" (`:60`).
- **References checked:** [1] and [3] with `Tools/checkdoi.py` (Crossref, 2026-11-30): the DOIs resolve, and the authors, year, title, journal, volume and issue match. Crossref gives only the first page for [1]; its last page (25) is from memory. [2] is a book with no DOI; I could not check a stable link, so it has none.
- **To verify (written from memory):** that Fisher's least significant difference is in *The design of experiments* (1935); that Dunn (1961) used the pooled error term from all groups.
- **Engage answers (one acceptable version):** "Students taught by Discussion (average 77.8) or Project (79.8) scored higher than students taught by Lecture (70.4) or Online (68.6). Lecture and Online did not clearly differ from each other, and neither did Discussion and Project. Because we compared six pairs, we used a stricter standard for each comparison. These are imaginary data; whether the methods caused the differences depends on whether students were randomly assigned." Every partner check in item 2 should flag claims of proof, missing direction, "the same", and unsupported cause. For the discussion: an effect size such as Cohen's d (e.g. Project vs Online ≈ 11.19 / 8.30 ≈ 1.35), or the difference in points with a confidence interval.
- **Second pass (2026-12-01):** updated stale line numbers.
- **Data table (2026-12-01):** the page now shows TeachingMethods.csv (80 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
- **Options renamed (2026-12-01):** `UseStrictUnfittedApproach` became `TestEachPairSeparately` (and the strict fitted neighbor `CorrectForChosenPairs`); the overview, goal, code and code table now use the new name and describe it as testing each pair separately.
