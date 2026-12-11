# Comparing Chosen Pairs of Means: Estimated Marginal Means

## Overview

Pairwise comparisons test every pair of groups, with a correction for making many comparisons at once. Quorum's default, Tukey's honestly significant difference (HSD) test, is one such correction. **Correcting for chosen pairs** uses a simpler and stricter one, built for any set of pairs chosen in advance: it compares the means the fitted model estimates for each group, and applies **Bonferroni's correction** to every pair.

### Goals

- Name the test both ways: comparing chosen pairs of means, and pairwise comparisons of estimated marginal means with Bonferroni's correction.
- Compute a Bonferroni-adjusted p-value from an unadjusted one.
- Run the comparisons with the correction for chosen pairs, and read the formal summary.
- Predict how changing the correction changes the p-values, and explain why.

## Warm up

You test 6 pairs, and one has p = .006 on its own. If you're worried that one of the six might be a false alarm, how could you make each test harder to pass so that the six together stay near a 5% risk?

### Vocabulary

```csv
Term,Definition
Multiple comparisons,"Running many tests at once, which makes at least one false alarm more likely."
Bonferroni's correction,"Multiplying each p-value by the number of comparisons, stopping at 1."
Adjusted p-value,"A p-value corrected for the number of comparisons, so it can be judged against .05 as usual."
Estimated marginal mean,"The mean the fitted model predicts for one group; in a design with one input, it is that group's own mean."
Conservative,"A correction that makes false alarms rarer than promised, at the cost of missing some real differences."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
GetPairwiseTest,PreparedTest test = design:GetPairwiseTest(frame),"Makes a test that compares every pair of groups, ready to run."
CorrectForChosenPairs,test:CorrectForChosenPairs(true),"Compares the fitted model's means with Bonferroni's correction, which suits any chosen set of pairs, instead of Tukey's HSD."
Run,TestResult result = test:Run(),"Runs the pairwise comparisons and returns the result."
```

## Explore

### What the Test Is

The test compares chosen pairs of means. Its technical name is **pairwise comparisons of estimated marginal means with Bonferroni's correction**. Estimated marginal means are the means a fitted model predicts for each group; Shayle Searle, F. M. Speed and George Milliken set out the idea in 1980, calling them population marginal means [1]. With one categorical input they are simply the group means, and each pair's t-test uses the model's pooled error. The correction is named after the mathematician Carlo Emilio Bonferroni, whose inequality it rests on; Olive Jean Dunn showed in 1961 how to use it for comparing means [2]. It works for any set of tests, which makes it easy to explain, but it is **conservative**: it bounds the chance of any false alarm with an inequality, rather than using the exact studentized range as Tukey's HSD does, so it is stricter than it needs to be and can miss differences that Tukey's HSD finds.

### The Equations

For groups i and j, with means x̄ᵢ and x̄ⱼ, sizes nᵢ and nⱼ, and the model's mean squared error (MSE) (the variance within groups, pooled across all of them):

<math display="block">
  <mi>t</mi><mo>=</mo>
  <mfrac>
    <mrow><msub><mover><mi>x</mi><mo>¯</mo></mover><mi>i</mi></msub><mo>−</mo><msub><mover><mi>x</mi><mo>¯</mo></mover><mi>j</mi></msub></mrow>
    <msqrt>
      <mi>MSE</mi>
      <mo>(</mo>
      <mfrac><mn>1</mn><msub><mi>n</mi><mi>i</mi></msub></mfrac>
      <mo>+</mo>
      <mfrac><mn>1</mn><msub><mi>n</mi><mi>j</mi></msub></mfrac>
      <mo>)</mo>
    </msqrt>
  </mfrac>
</math>

Each t gives an ordinary p-value. With m comparisons, Bonferroni's correction multiplies it by m, and stops at 1:

<math display="block">
  <msub><mi>p</mi><mi>adjusted</mi></msub><mo>=</mo>
  <mi>min</mi><mo>(</mo><mn>1</mn><mo>,</mo><mi>m</mi><mo>×</mo><mi>p</mi><mo>)</mo>
</math>

### Running It

The data set TeachingMethods is imaginary: 80 students, 20 taught by each of four methods (Lecture, Discussion, Project and Online), with a `score` for each. Compared with the default, the code adds one line.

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
test:CorrectForChosenPairs(true)
TestResult result = test:Run()
output result:GetFormalSummary()
```

Its output reports each of the six pairs in turn:

> Pairwise comparisons with estimated marginal means with a Bonferroni correction showed that Lecture and Discussion differed significantly (difference = -7.45, t(76) = -2.84, p = .035); Lecture and Project differed significantly (difference = -9.41, t(76) = -3.59, p = .004); Lecture and Online did not differ significantly (difference = 1.77, t(76) = 0.67, p = 1.000); Discussion and Project did not differ significantly (difference = -1.97, t(76) = -0.75, p = 1.000); Discussion and Online differed significantly (difference = 9.22, t(76) = 3.51, p = .005); and Project and Online differed significantly (difference = 11.18, t(76) = 4.26, p < .001).

Each difference is the first group's mean minus the second's, and each p is already multiplied by 6. A p of 1.000 means the multiplied value passed 1 and was stopped there. By hand: Lecture and Discussion's unadjusted p is about .0058, and 6 × .0058 ≈ .035.

## Engage

The goal of this activity is to predict how the choice of correction changes the result. Work in pairs, in the block editor, with the program from Running It. For each change, first write your prediction on paper, then run it and compare:

1. Change `CorrectForChosenPairs(true)` to `TestEachPairSeparately(true)`, which tests each pair with its own t-test instead of using the fitted model. Predict: will any t or p change?
2. Delete the `CorrectForChosenPairs` line, so Quorum uses its default, correcting for every pair. Which test does the formal summary name now? For each pair, is the new p larger or smaller than the Bonferroni one?
3. Make a table of the six pairs with both p-values. Does any pair change from "differed" to "did not differ"?

Then discuss:
- Bonferroni's correction makes each test harder to pass. When would a researcher accept that cost?
- Which correction to use should be decided before examining the data. Why would choosing it afterward be a problem?

## Wrap up

Bonferroni's correction multiplies each p-value by the number of comparisons. It is simple and works for any set of tests, but it is stricter than Tukey's HSD when every pair of means is compared. When would you choose the stricter correction anyway?

Next: [Comparing Pairs of Means with Unequal Spreads: the Games-Howell Test](../Pairwise/CompareMeansPairwiseUnequalVariances.md).

## References

1. Searle, S. R., Speed, F. M., & Milliken, G. A. (1980). [Population marginal means in the linear model: An alternative to least squares means](https://doi.org/10.1080/00031305.1980.10483031). *The American Statistician, 34*(4), 216–221.
2. Dunn, O. J. (1961). [Multiple comparisons among means](https://doi.org/10.1080/01621459.1961.10482090). *Journal of the American Statistical Association, 56*(293), 52–64.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Pairwise/CompareMeansForChosenPairsExample.quorum`, data `StudentChoices/Data/TeachingMethods.csv`. The page's code is that example's `Run` action without its class, with `return test:Run()` split into `TestResult result = test:Run()` and `output result:GetFormalSummary()`.
- **Output:** the quoted sentence (all six pairs) is copied from the StudentChoices log ([52/79]), re-checked against the log regenerated 2026-11-30 20:39 (unchanged). It used to stop after three pairs with "…", which kept it from matching the log word for word; it is now quoted whole. It matches R's reference (`References/Pairwise/CompareMeansForChosenPairsExample.txt`, emmeans with Bonferroni): t = 2.838, 3.586, 0.674, …; adjusted p = .0350, .0035, 1, 1, .0045, .00035. R prints the differences the other way round; the sizes agree.
- **Hand calculation:** the unadjusted p for Lecture–Discussion (0.0058259522) is from R's unadjusted pooled table in `References/Pairwise/CompareMeansEachPairSeparatelyExample.txt`; 6 × 0.005826 = 0.03496.
- **Library check:**
  - `ModelDesign:AddCategoricalInput` `Statistics/Decisions/ModelDesign.quorum:428`, `AddNumericalOutput` `:238`, `GetPairwiseTest` `:1645`.
  - `PreparedTest:CorrectForChosenPairs` `Statistics/Decisions/PreparedTest.quorum:197`, `TestEachPairSeparately` `:209`, `Run` `:441`.
  - `TestResult:GetFormalSummary` `Results/TestResult.quorum:336`.
  - Result class `Results/Pairwise/CompareMeansForChosenPairsResult.quorum`: report name "estimated marginal means" (`:58`); `ComparePairwiseResult:ReportTest` (`Results/Pairwise/ComparePairwiseResult.quorum:68`) adds "with a Bonferroni correction".
- **The conservative claim:** now stated as a well-known property, without a citation (Tukey 1949, cited before, predates both the HSD and Dunn's 1961 method, so it couldn't support it). The Log shows it on this data: every Bonferroni p is at least the Tukey p ([51/79] vs [52/79]).
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): both DOIs resolve, and the authors, year, title, journal, volume and issue match.
- **To verify (written from memory):** Carlo Emilio Bonferroni as the source of the inequality (his 1936 papers have no DOI and are not cited); the first names Shayle and George for Searle and Milliken.
- **Engage answers:**
  1. Nothing changes but the test's name: Log [53/79] reports "Student's t-tests with a Bonferroni correction" with the same differences, t(76) and p values as [52/79]. With one categorical input, the fitted model's comparisons are exactly pairwise t-tests on the pooled standard deviation. (The unfitted summary used to leave out the differences; fixed 2026-11-30.)
  2. "Tukey's HSD" (Log [51/79]). Every Tukey p is smaller or equal: .029 vs .035, .003 vs .004, .907 vs 1.000, .877 vs 1.000, .004 vs .005, both < .001.
  3. No pair changes on this data.
  - Discussion: when only a few comparisons are planned, or when a false alarm is costly; deciding afterward lets the analyst pick whichever gives the wanted answer.
- **Second pass (2026-12-01):** removed Tukey (1949) as support for "Bonferroni is conservative" and explained the reason in a clause; Speed is now "F. M. Speed", as Crossref gives him. Updated stale line numbers.
- **Data table (2026-12-01):** the page now shows TeachingMethods.csv (80 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
- **Options renamed (2026-12-01):** `UseStrictFittedApproach` became `CorrectForChosenPairs` and `UseStrictUnfittedApproach` became `TestEachPairSeparately`; the overview, goals, code, code table, Engage steps 1 and 2 and the wrap-up now use the new names and say "correction" rather than "approach". The tests and output are unchanged.
