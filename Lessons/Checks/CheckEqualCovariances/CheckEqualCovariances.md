# Checking Equal Covariances: Box's M Test

## Overview

A multivariate analysis of variance (MANOVA) compares groups on several outputs at once, such as reading, writing and speaking scores. It assumes that in every group, each output is equally spread out and each pair of outputs is related in the same way. Together those spreads and relationships make up a group's **covariance matrix**. Quorum checks whether the groups' covariance matrices are equal with **Box's M test**, and it runs this check before a MANOVA of independent groups.

### Goals

- Name the test both ways: checking equal covariances, and Box's M test.
- Read a covariance matrix as a table of spreads and relationships between outputs.
- Run the check on a data set with a model design, and read its formal summary.
- Design a study so that a MANOVA's assumptions are as likely as possible to hold.

## Warm up

In one language program, students who read well also tend to write well. In another program, reading and writing scores seem unrelated. If you compared the two programs on reading and writing together, why might that difference in relationship matter, even if their averages were the same?

### Vocabulary

```csv
Term,Definition
Covariance,"How two outputs vary together: positive when both tend to be high together, negative when one is high as the other is low."
Covariance matrix,"A table of every output's variance and every pair of outputs' covariance, for one group."
Determinant,"A single number summarizing a covariance matrix's overall spread, like a volume."
Pooled,"Combined across all groups into one estimate."
Chi-squared statistic,"A test statistic whose distribution is used to find the p-value; written χ²."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
AddNumericalOutput,"design:AddNumericalOutput(""reading"")","Names one output; add one step for each output."
GetVarianceCheck,PreparedTest test = design:GetVarianceCheck(frame),"Makes the variance check for the design; with several outputs, Box's M test."
Run,TestResult result = test:Run(),"Runs the check and returns its result."
GetFormalSummary,output result:GetFormalSummary(),"Gives the result as a write-up in the style of the American Psychological Association (APA)."
```

## Explore

### What the Test Is

The check asks whether several groups have the same covariance matrix. Its technical name is **Box's M test**. George Box published it in 1949 [1], as part of a general theory for tests built from likelihood ratios, with chi-squared and F approximations for its p-value. When covariances do differ, Chester Olson's comparison of the MANOVA's test statistics found Pillai's trace the most robust of them [2]. Quorum's MANOVA reports Pillai's trace.

### The Equations

For g groups with sizes nᵢ, N people in all, each group's covariance matrix Sᵢ, and the pooled covariance matrix S:

<math display="block">
  <mi>M</mi><mo>=</mo>
  <mo>(</mo><mi>N</mi><mo>−</mo><mi>g</mi><mo>)</mo><mi>ln</mi><mrow><mo>|</mo><mi>S</mi><mo>|</mo></mrow>
  <mo>−</mo>
  <munderover><mo>∑</mo><mrow><mi>i</mi><mo>=</mo><mn>1</mn></mrow><mi>g</mi></munderover>
  <mo>(</mo><msub><mi>n</mi><mi>i</mi></msub><mo>−</mo><mn>1</mn><mo>)</mo><mi>ln</mi><mrow><mo>|</mo><msub><mi>S</mi><mi>i</mi></msub><mo>|</mo></mrow>
</math>

Here |S| is a determinant and ln is the natural logarithm. If every group's matrix equals the pooled one, the two parts cancel and M is 0; the more they differ, the larger M. M is then multiplied by a small correction, 1 − c, that depends on the group sizes and the number of outputs p, and compared with a chi-squared distribution:

<math display="block">
  <msup><mi>χ</mi><mn>2</mn></msup><mo>=</mo><mo>(</mo><mn>1</mn><mo>−</mo><mi>c</mi><mo>)</mo><mi>M</mi>
  <mo>,</mo><mspace width="1em"/>
  <mi>df</mi><mo>=</mo><mfrac><mrow><mi>p</mi><mo>(</mo><mi>p</mi><mo>+</mo><mn>1</mn><mo>)</mo><mo>(</mo><mi>g</mi><mo>−</mo><mn>1</mn><mo>)</mo></mrow><mn>2</mn></mfrac>
</math>

### Running It

The data set ThreeOutcomes is imaginary: 60 students in three language programs, Classroom, Immersion and Online, 20 each, with `reading`, `writing` and `speaking` scores. The code below names the input and the three outputs and asks for the variance check.

<details>
<summary>The data: ThreeOutcomes.csv, 60 rows, columns student, program, track, reading, writing and speaking</summary>
<div role="region" aria-label="ThreeOutcomes data table" tabindex="0" style="max-height: 20em; overflow: auto;">
<table>
<caption>ThreeOutcomes.csv (imaginary): 60 rows</caption>
<thead><tr><th scope="col">student</th><th scope="col">program</th><th scope="col">track</th><th scope="col">reading</th><th scope="col">writing</th><th scope="col">speaking</th></tr></thead>
<tbody>
<tr><td>S01</td><td>Immersion</td><td>Morning</td><td>75</td><td>65.5</td><td>67.3</td></tr>
<tr><td>S02</td><td>Immersion</td><td>Morning</td><td>73.2</td><td>67.8</td><td>69.5</td></tr>
<tr><td>S03</td><td>Immersion</td><td>Morning</td><td>61.6</td><td>67.8</td><td>69.2</td></tr>
<tr><td>S04</td><td>Immersion</td><td>Morning</td><td>70.1</td><td>69.4</td><td>65.3</td></tr>
<tr><td>S05</td><td>Immersion</td><td>Morning</td><td>86.6</td><td>72.4</td><td>73.9</td></tr>
<tr><td>S06</td><td>Immersion</td><td>Morning</td><td>84.2</td><td>86.6</td><td>80.2</td></tr>
<tr><td>S07</td><td>Immersion</td><td>Morning</td><td>67.6</td><td>68.6</td><td>75.7</td></tr>
<tr><td>S08</td><td>Immersion</td><td>Morning</td><td>90.4</td><td>82.2</td><td>77</td></tr>
<tr><td>S09</td><td>Immersion</td><td>Morning</td><td>82.5</td><td>66.2</td><td>78.9</td></tr>
<tr><td>S10</td><td>Immersion</td><td>Morning</td><td>75.3</td><td>68.4</td><td>59.3</td></tr>
<tr><td>S11</td><td>Immersion</td><td>Evening</td><td>82.9</td><td>63.2</td><td>77.8</td></tr>
<tr><td>S12</td><td>Immersion</td><td>Evening</td><td>70.7</td><td>67</td><td>74.5</td></tr>
<tr><td>S13</td><td>Immersion</td><td>Evening</td><td>71</td><td>77.6</td><td>75.3</td></tr>
<tr><td>S14</td><td>Immersion</td><td>Evening</td><td>68.2</td><td>67.7</td><td>70.6</td></tr>
<tr><td>S15</td><td>Immersion</td><td>Evening</td><td>66.9</td><td>61.8</td><td>74.4</td></tr>
<tr><td>S16</td><td>Immersion</td><td>Evening</td><td>71.7</td><td>72.3</td><td>69.8</td></tr>
<tr><td>S17</td><td>Immersion</td><td>Evening</td><td>80.3</td><td>67.4</td><td>76.6</td></tr>
<tr><td>S18</td><td>Immersion</td><td>Evening</td><td>82.3</td><td>77.4</td><td>85</td></tr>
<tr><td>S19</td><td>Immersion</td><td>Evening</td><td>73.1</td><td>72.4</td><td>75.4</td></tr>
<tr><td>S20</td><td>Immersion</td><td>Evening</td><td>66.8</td><td>68.2</td><td>64.7</td></tr>
<tr><td>S21</td><td>Classroom</td><td>Morning</td><td>71.6</td><td>73.6</td><td>64.7</td></tr>
<tr><td>S22</td><td>Classroom</td><td>Morning</td><td>70.3</td><td>67.1</td><td>63.7</td></tr>
<tr><td>S23</td><td>Classroom</td><td>Morning</td><td>68</td><td>69.8</td><td>74.6</td></tr>
<tr><td>S24</td><td>Classroom</td><td>Morning</td><td>87.6</td><td>81.8</td><td>70.3</td></tr>
<tr><td>S25</td><td>Classroom</td><td>Morning</td><td>74</td><td>73.5</td><td>72.4</td></tr>
<tr><td>S26</td><td>Classroom</td><td>Morning</td><td>67</td><td>69.4</td><td>65.3</td></tr>
<tr><td>S27</td><td>Classroom</td><td>Morning</td><td>69</td><td>66.4</td><td>69.3</td></tr>
<tr><td>S28</td><td>Classroom</td><td>Morning</td><td>69.1</td><td>64.2</td><td>66.2</td></tr>
<tr><td>S29</td><td>Classroom</td><td>Morning</td><td>79.5</td><td>82.5</td><td>72.1</td></tr>
<tr><td>S30</td><td>Classroom</td><td>Morning</td><td>59.5</td><td>71.8</td><td>64.6</td></tr>
<tr><td>S31</td><td>Classroom</td><td>Evening</td><td>70.2</td><td>72</td><td>62.4</td></tr>
<tr><td>S32</td><td>Classroom</td><td>Evening</td><td>69.6</td><td>63.1</td><td>56.2</td></tr>
<tr><td>S33</td><td>Classroom</td><td>Evening</td><td>71.2</td><td>64.1</td><td>54.3</td></tr>
<tr><td>S34</td><td>Classroom</td><td>Evening</td><td>77.5</td><td>73.5</td><td>57.1</td></tr>
<tr><td>S35</td><td>Classroom</td><td>Evening</td><td>71</td><td>68.2</td><td>54.9</td></tr>
<tr><td>S36</td><td>Classroom</td><td>Evening</td><td>75.3</td><td>72.9</td><td>72.4</td></tr>
<tr><td>S37</td><td>Classroom</td><td>Evening</td><td>80.6</td><td>77.2</td><td>68.6</td></tr>
<tr><td>S38</td><td>Classroom</td><td>Evening</td><td>68.8</td><td>69.2</td><td>63.9</td></tr>
<tr><td>S39</td><td>Classroom</td><td>Evening</td><td>62.1</td><td>71</td><td>73.8</td></tr>
<tr><td>S40</td><td>Classroom</td><td>Evening</td><td>62.8</td><td>62.3</td><td>62.8</td></tr>
<tr><td>S41</td><td>Online</td><td>Morning</td><td>71.4</td><td>67.1</td><td>61.8</td></tr>
<tr><td>S42</td><td>Online</td><td>Morning</td><td>83.7</td><td>75.4</td><td>60</td></tr>
<tr><td>S43</td><td>Online</td><td>Morning</td><td>68.6</td><td>64.9</td><td>72.4</td></tr>
<tr><td>S44</td><td>Online</td><td>Morning</td><td>66.1</td><td>57.6</td><td>66.2</td></tr>
<tr><td>S45</td><td>Online</td><td>Morning</td><td>73.6</td><td>66</td><td>66.4</td></tr>
<tr><td>S46</td><td>Online</td><td>Morning</td><td>71.6</td><td>66.4</td><td>63.5</td></tr>
<tr><td>S47</td><td>Online</td><td>Morning</td><td>79.3</td><td>73.3</td><td>72.3</td></tr>
<tr><td>S48</td><td>Online</td><td>Morning</td><td>60.1</td><td>47.6</td><td>65.9</td></tr>
<tr><td>S49</td><td>Online</td><td>Morning</td><td>71.9</td><td>66.4</td><td>60.7</td></tr>
<tr><td>S50</td><td>Online</td><td>Morning</td><td>72.9</td><td>65.8</td><td>65</td></tr>
<tr><td>S51</td><td>Online</td><td>Evening</td><td>59.1</td><td>59.1</td><td>55.4</td></tr>
<tr><td>S52</td><td>Online</td><td>Evening</td><td>64.6</td><td>57.8</td><td>60.5</td></tr>
<tr><td>S53</td><td>Online</td><td>Evening</td><td>71.9</td><td>73.6</td><td>56.2</td></tr>
<tr><td>S54</td><td>Online</td><td>Evening</td><td>66</td><td>60.8</td><td>77.2</td></tr>
<tr><td>S55</td><td>Online</td><td>Evening</td><td>66</td><td>66.7</td><td>62.1</td></tr>
<tr><td>S56</td><td>Online</td><td>Evening</td><td>79</td><td>62.2</td><td>66.4</td></tr>
<tr><td>S57</td><td>Online</td><td>Evening</td><td>63</td><td>64.6</td><td>56.9</td></tr>
<tr><td>S58</td><td>Online</td><td>Evening</td><td>60.3</td><td>56.9</td><td>58.7</td></tr>
<tr><td>S59</td><td>Online</td><td>Evening</td><td>65.1</td><td>62.5</td><td>68</td></tr>
<tr><td>S60</td><td>Online</td><td>Evening</td><td>64.6</td><td>69.7</td><td>59.6</td></tr>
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
frame:Load("ThreeOutcomes.csv")
ModelDesign design
design:AddCategoricalInput("program")
design:AddNumericalOutput("reading")
design:AddNumericalOutput("writing")
design:AddNumericalOutput("speaking")
PreparedTest test = design:GetVarianceCheck(frame)
TestResult result = test:Run()
output result:GetFormalSummary()
```

The output reports the check:

> Box's M test found that the covariance matrices did not differ significantly across the groups of program, M = 16.67, χ²(12) = 15.40, p = .220.

χ²(12) is the chi-squared statistic with 12 degrees of freedom. By hand: with p = 3 outputs and g = 3 groups, df = 3 × 4 × 2 / 2 = 12. The correction here is c ≈ 0.076, so χ² ≈ 0.924 × 16.67 ≈ 15.40.

## Engage

The goal of this activity is to design a study so that a MANOVA, and Box's M check before it, can be trusted. Work in pairs, on paper or with index cards. Imagine you are planning a study of three ways to teach a language, measuring reading, writing and speaking.

1. **Group sizes.** You can recruit 90 students. Would you put 30 in each program, or let students sign up so the groups end up 50, 30 and 10? Explain how each choice affects the check and the MANOVA.
2. **How many outputs.** A colleague wants to add seven more scores, for ten outputs in all. Each group's covariance matrix then needs at least one more student than there are outputs, and more to be estimated well. What problem would ten outputs cause for a group of 10? How would you decide which outputs matter?
3. **Who goes where.** Should students choose their program, or be randomly assigned? What could go wrong with each, for both the check and what you could conclude?
4. **Independence.** Students in the same class may help each other. How would you collect data so that each student's scores are independent of the others'?
5. **Plan for the result.** Before collecting any data, write down what you will do if Box's M is significant, and what you will do if it isn't.

Then discuss:
- The p < .05 cut-off is a convention. Would it be reasonable to use a different cut-off for this check than for the main test? Should that be decided before or after examining the data?

## Wrap up

Box's M test checks whether several groups share the same covariance matrix, as a MANOVA assumes. A significant result calls for a closer examination rather than an automatic change of plan. Which design decisions, made before any data are collected, make this check matter less?

Next: [Checking Equal Slopes: Homogeneity of Regression Slopes](../Checks/CheckEqualSlopes.md).

## References

1. Box, G. E. P. (1949). [A general distribution theory for a class of likelihood criteria](https://doi.org/10.1093/biomet/36.3-4.317). *Biometrika, 36*(3–4), 317–346.
2. Olson, C. L. (1974). [Comparative robustness of six tests in multivariate analysis of variance](https://doi.org/10.1080/01621459.1974.10480224). *Journal of the American Statistical Association, 69*(348), 894–908.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Checks/CheckEqualCovariancesExample.quorum`, data `StudentChoices/Data/ThreeOutcomes.csv` (60 rows; Classroom, Immersion, Online, 20 each, counted from the CSV; the `track` column isn't used). The page's code is the `Run` action without its class, with `return test:Run()` written as `TestResult result = test:Run()`.
- **Output:** the quoted sentence is copied from the StudentChoices log [47/79]. It matches R (`References/Checks/CheckEqualCovariancesExample.txt`: χ² = 15.4042, df = 12, p = 0.22007). R's file doesn't give M itself.
- **Hand calculation (mine):** c = (2p² + 3p − 1) / (6(p + 1)(g − 1)) × (Σ 1/(nᵢ − 1) − 1/(N − g)) = 26/48 × (3/19 − 1/57) = 0.5417 × 0.14035 = 0.0760; (1 − 0.0760) × 16.6716 = 15.404, matching the log. The page gives c's value but not its formula.
- **Library check:**
  - `ModelDesign:AddCategoricalInput` at `Statistics/Decisions/ModelDesign.quorum:428`, `AddNumericalOutput` at `:238`, `GetVarianceCheck(DataFrame)` at `:1606` (comment lines 1445–1451 name Box's M for several outputs).
  - `PreparedTest:Run` at `Statistics/Decisions/PreparedTest.quorum:441`.
  - `TestResult:GetFormalSummary` at `Results/TestResult.quorum:336`.
  - The result class is `CompareSeveralCovariancesResult` (`Results/Checks/CompareSeveralCovariancesResult.quorum:45`), comment lines 7–23 (runs before a MANOVA unless `IncludeAssumptionChecks(false)`). It also has `GetM` (`:78`) and the F approximation (`GetFStatistic` `:87`; logged F = 1.28, p = .221), not used on the page.
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): both resolve, and authors, year, title, journal, volume, issue and pages match.
- **To verify (written from memory):** that Box (1949) gave both chi-squared and F approximations; my summary of Olson (1974) that Pillai's trace was the most robust to unequal covariances; that Quorum's MANOVA reports Pillai's trace (the Log's MANOVA summaries, e.g. [50/79] and the ThreeOutcomes README row, do use Pillai's trace, so this is from the library's output); the Engage discussion asks about a different cut-off for the check without recommending one. The sentence on Box's M's sensitivity to non-normal data was cut (user, 2026-11-30): no verified source.
- **Engage answers:**
  1. Equal groups (30 each). Unequal group sizes make the MANOVA more affected by unequal covariances (to verify against Olson); a group of 10 also gives a poorly estimated covariance matrix.
  2. With 10 outputs and 10 students, a group's covariance matrix has nᵢ − 1 = 9 < 10, so it is singular: its determinant is 0 and ln|Sᵢ| is undefined; Box's M can't be computed. Choose outputs from the research question, before the data.
  3. Random assignment supports causal claims and tends to balance groups; self-selection may create groups that differ in spread for reasons unrelated to the program.
  4. Measure students individually, or treat class as a level of the design (a mixed model); avoid shared work.
  5. Any pre-registered plan is acceptable, e.g. "if significant, examine normality and the group SDs; report Pillai's trace".
- **Second pass (2026-12-01):** the Overview now says the check runs before a MANOVA of independent groups (the sequence adds Box's M only without repeated inputs, `TestRunner.quorum:841–843`). Engage step 2 now says a group needs at least one more student than outputs (p + 1), as the library's alert says (`quorum-language/.../Statistics/Tests/CompareVariances.quorum:404`). Stale line numbers updated.
- **Data table (2026-12-01):** the page now shows ThreeOutcomes.csv (60 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
