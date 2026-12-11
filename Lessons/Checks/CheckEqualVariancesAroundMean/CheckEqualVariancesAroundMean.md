# Checking Equal Variances Around the Mean: Levene's Test

## Overview

The check of equal variances asks whether several groups are equally spread out. By default Quorum measures spread around each group's median, the Brown-Forsythe test. With one option, it measures spread around each group's mean instead: **Levene's test**, the original version of the idea. Both answer the same question; they differ in how they react to skewed data and outliers.

### Goals

- Name the test both ways: checking equal variances around the mean, and Levene's test.
- Explain the one difference between Levene's test and the Brown-Forsythe test.
- Set an option on a statistical test, run it, and read its formal summary.
- Argue which version fits a described study.

## Warm up

Five students' scores are 70, 72, 74, 76 and 100. What is their mean, and what is their median? Which of the two is pulled further by the 100? If you measured how far each score is from the center, which center would make the spread seem larger?

### Vocabulary

```csv
Term,Definition
Mean,"The average: add the values and divide by how many there are."
Median,"The middle value when the values are sorted."
Outlier,"A value far from the rest of its group."
Robust,"Still giving trustworthy answers when the data break an assumption, such as being skewed."
Center,"The value spread is measured from: here, each group's mean or its median."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
GetVarianceCheck,PreparedTest test = design:GetVarianceCheck(frame),"Makes the check of equal variances for the design, ready to run."
UseMeanAsCenter,test:UseMeanAsCenter(true),"Measures spread around each group's mean (Levene's test) instead of its median (the Brown-Forsythe test)."
Run,TestResult result = test:Run(),"Runs the check and returns its result."
GetFormalSummary,output result:GetFormalSummary(),"Gives the result as a write-up in the style of the American Psychological Association (APA)."
```

## Explore

### What the Test Is

The check asks whether several groups have equal variances, measured around each group's mean. Its technical name is **Levene's test**. Howard Levene proposed it in 1960 [1], as a test that would hold up better than the older tests of equal variances when the data aren't normal. In 1974, Morton Brown and Alan Forsythe found that Levene's version can give too many significant results when data are skewed, and that using the median as the center fixes much of that [2]. Comparison studies since then have generally favored the median version for skewed data [3], which is why Quorum uses it unless told otherwise. Levene's test is still widely reported, and it is the version some statistics programs label "Levene's test".

### The Equations

The test finds each value's distance from its group's mean Ȳᵢ:

<math display="block">
  <msub><mi>Z</mi><mrow><mi>i</mi><mi>j</mi></mrow></msub><mo>=</mo>
  <mrow><mo>|</mo><msub><mi>Y</mi><mrow><mi>i</mi><mi>j</mi></mrow></msub><mo>−</mo><msub><mover><mi>Y</mi><mo>¯</mo></mover><mi>i</mi></msub><mo>|</mo></mrow>
</math>

Then it runs a one-way analysis of variance (ANOVA) on those distances, exactly as the Brown-Forsythe test does:

<math display="block">
  <mi>F</mi><mo>=</mo>
  <mfrac><mrow><mi>N</mi><mo>−</mo><mi>k</mi></mrow><mrow><mi>k</mi><mo>−</mo><mn>1</mn></mrow></mfrac>
  <mo>·</mo>
  <mfrac>
    <mrow><mo>∑</mo><msub><mi>n</mi><mi>i</mi></msub><msup><mrow><mo>(</mo><msub><mover><mi>Z</mi><mo>¯</mo></mover><mi>i</mi></msub><mo>−</mo><mover><mi>Z</mi><mo>¯</mo></mover><mo>)</mo></mrow><mn>2</mn></msup></mrow>
    <mrow><mo>∑</mo><mo>∑</mo><msup><mrow><mo>(</mo><msub><mi>Z</mi><mrow><mi>i</mi><mi>j</mi></mrow></msub><mo>−</mo><msub><mover><mi>Z</mi><mo>¯</mo></mover><mi>i</mi></msub><mo>)</mo></mrow><mn>2</mn></msup></mrow>
  </mfrac>
</math>

Yᵢⱼ is value j in group i, k is the number of groups, nᵢ is group i's size, N is the total, Z̄ᵢ is group i's average distance, and Z̄ is the average distance overall. The only change from the Brown-Forsythe test is the center: a mean instead of a median. An outlier pulls a mean toward itself, which shrinks its own distance and stretches everyone else's, so the two versions can disagree on skewed data.

### Running It

The data set UnevenSpread is imaginary: 77 students in three sections of 12, 25 and 40, each with a `score`. The code is the same as for the Brown-Forsythe test, with one step added to set the center.

<details>
<summary>The data: UnevenSpread.csv, 77 rows, columns student, section and score</summary>
<div role="region" aria-label="UnevenSpread data table" tabindex="0" style="max-height: 20em; overflow: auto;">
<table>
<caption>UnevenSpread.csv (imaginary): 77 rows</caption>
<thead><tr><th scope="col">student</th><th scope="col">section</th><th scope="col">score</th></tr></thead>
<tbody>
<tr><td>S01</td><td>Small</td><td>76</td></tr>
<tr><td>S02</td><td>Small</td><td>71</td></tr>
<tr><td>S03</td><td>Small</td><td>71</td></tr>
<tr><td>S04</td><td>Small</td><td>72.5</td></tr>
<tr><td>S05</td><td>Small</td><td>70.8</td></tr>
<tr><td>S06</td><td>Small</td><td>74.4</td></tr>
<tr><td>S07</td><td>Small</td><td>72.7</td></tr>
<tr><td>S08</td><td>Small</td><td>82.4</td></tr>
<tr><td>S09</td><td>Small</td><td>85.5</td></tr>
<tr><td>S10</td><td>Small</td><td>70</td></tr>
<tr><td>S11</td><td>Small</td><td>72.7</td></tr>
<tr><td>S12</td><td>Small</td><td>84.9</td></tr>
<tr><td>S13</td><td>Medium</td><td>65.3</td></tr>
<tr><td>S14</td><td>Medium</td><td>76</td></tr>
<tr><td>S15</td><td>Medium</td><td>64.2</td></tr>
<tr><td>S16</td><td>Medium</td><td>90.5</td></tr>
<tr><td>S17</td><td>Medium</td><td>53.9</td></tr>
<tr><td>S18</td><td>Medium</td><td>63.6</td></tr>
<tr><td>S19</td><td>Medium</td><td>58.8</td></tr>
<tr><td>S20</td><td>Medium</td><td>71.6</td></tr>
<tr><td>S21</td><td>Medium</td><td>76.3</td></tr>
<tr><td>S22</td><td>Medium</td><td>85.8</td></tr>
<tr><td>S23</td><td>Medium</td><td>82.1</td></tr>
<tr><td>S24</td><td>Medium</td><td>73.5</td></tr>
<tr><td>S25</td><td>Medium</td><td>96.6</td></tr>
<tr><td>S26</td><td>Medium</td><td>76.7</td></tr>
<tr><td>S27</td><td>Medium</td><td>81.6</td></tr>
<tr><td>S28</td><td>Medium</td><td>69.9</td></tr>
<tr><td>S29</td><td>Medium</td><td>75.6</td></tr>
<tr><td>S30</td><td>Medium</td><td>60.3</td></tr>
<tr><td>S31</td><td>Medium</td><td>73.3</td></tr>
<tr><td>S32</td><td>Medium</td><td>74.1</td></tr>
<tr><td>S33</td><td>Medium</td><td>64.7</td></tr>
<tr><td>S34</td><td>Medium</td><td>82.6</td></tr>
<tr><td>S35</td><td>Medium</td><td>74</td></tr>
<tr><td>S36</td><td>Medium</td><td>73.3</td></tr>
<tr><td>S37</td><td>Medium</td><td>77.6</td></tr>
<tr><td>S38</td><td>Large</td><td>46.5</td></tr>
<tr><td>S39</td><td>Large</td><td>88.9</td></tr>
<tr><td>S40</td><td>Large</td><td>76.5</td></tr>
<tr><td>S41</td><td>Large</td><td>55</td></tr>
<tr><td>S42</td><td>Large</td><td>9.5</td></tr>
<tr><td>S43</td><td>Large</td><td>75</td></tr>
<tr><td>S44</td><td>Large</td><td>87.8</td></tr>
<tr><td>S45</td><td>Large</td><td>67.8</td></tr>
<tr><td>S46</td><td>Large</td><td>56.2</td></tr>
<tr><td>S47</td><td>Large</td><td>53.2</td></tr>
<tr><td>S48</td><td>Large</td><td>88.7</td></tr>
<tr><td>S49</td><td>Large</td><td>27.7</td></tr>
<tr><td>S50</td><td>Large</td><td>35.6</td></tr>
<tr><td>S51</td><td>Large</td><td>52.6</td></tr>
<tr><td>S52</td><td>Large</td><td>91.1</td></tr>
<tr><td>S53</td><td>Large</td><td>74.8</td></tr>
<tr><td>S54</td><td>Large</td><td>66.6</td></tr>
<tr><td>S55</td><td>Large</td><td>57.3</td></tr>
<tr><td>S56</td><td>Large</td><td>65.8</td></tr>
<tr><td>S57</td><td>Large</td><td>64.4</td></tr>
<tr><td>S58</td><td>Large</td><td>60.4</td></tr>
<tr><td>S59</td><td>Large</td><td>87.8</td></tr>
<tr><td>S60</td><td>Large</td><td>56.5</td></tr>
<tr><td>S61</td><td>Large</td><td>70.4</td></tr>
<tr><td>S62</td><td>Large</td><td>70</td></tr>
<tr><td>S63</td><td>Large</td><td>50.1</td></tr>
<tr><td>S64</td><td>Large</td><td>65.1</td></tr>
<tr><td>S65</td><td>Large</td><td>56.1</td></tr>
<tr><td>S66</td><td>Large</td><td>78.5</td></tr>
<tr><td>S67</td><td>Large</td><td>51.8</td></tr>
<tr><td>S68</td><td>Large</td><td>76.8</td></tr>
<tr><td>S69</td><td>Large</td><td>78.6</td></tr>
<tr><td>S70</td><td>Large</td><td>89.2</td></tr>
<tr><td>S71</td><td>Large</td><td>43.7</td></tr>
<tr><td>S72</td><td>Large</td><td>91.1</td></tr>
<tr><td>S73</td><td>Large</td><td>69.5</td></tr>
<tr><td>S74</td><td>Large</td><td>81.3</td></tr>
<tr><td>S75</td><td>Large</td><td>75.4</td></tr>
<tr><td>S76</td><td>Large</td><td>66</td></tr>
<tr><td>S77</td><td>Large</td><td>32.4</td></tr>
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
frame:Load("UnevenSpread.csv")
ModelDesign design
design:AddCategoricalInput("section")
design:AddNumericalOutput("score")
PreparedTest test = design:GetVarianceCheck(frame)
test:UseMeanAsCenter(true)
TestResult result = test:Run()
output result:GetFormalSummary()
```

The output reports the check:

> Levene's test found that the variances differed significantly across the groups, F(2, 74) = 7.95, p < .001.

On the same data, the Brown-Forsythe test gives F(2, 74) = 7.77. The two versions agree here: these sections differ in spread by a lot, so the choice of center barely matters.

## Engage

The goal of this activity is to choose between Levene's test and the Brown-Forsythe test for a study, and to defend the choice. Work in pairs, on paper or with index cards. For each imaginary study, decide which version you would run, and write one sentence explaining why:

1. Reaction times, in milliseconds, for three age groups. Most people respond in under half a second, but a few take two or three seconds.
2. Heights of plants grown under four lights. Each group's values form roughly a bell shape.
3. Household incomes in two neighborhoods, where a few households earn ten times the rest.
4. Scores on a 100-point exam in three sections, where one section has a few students who scored 0 because they missed the exam.
5. A study you are replicating reported "Levene's test" in its write-up, and you want your numbers to be comparable.

Then discuss:
- Is there a study where the choice wouldn't matter? How would you tell, using the two outputs together?
- Item 4 has a different problem than skew. Should those zeros be in the data at all? What decision comes before choosing the check?
- Both versions use the conventional p < .05 cut-off. If one version gives p = .04 and the other p = .07, what would you report, and how would you avoid choosing the one you like better after the fact?

## Wrap up

Levene's test measures spread around each group's mean; the Brown-Forsythe test, Quorum's default, measures it around the median, which holds up better when data are skewed. `UseMeanAsCenter(true)` switches between them. Which would you choose before you have examined your data, and why?

Next: [Checking Sphericity: Mauchly's Test](../Checks/CheckSphericity.md).

## References

1. Levene, H. (1960). Robust tests for equality of variances. In I. Olkin, S. G. Ghurye, W. Hoeffding, W. G. Madow, & H. B. Mann (Eds.), *Contributions to probability and statistics: Essays in honor of Harold Hotelling* (pp. 278–292). Stanford University Press.
2. Brown, M. B., & Forsythe, A. B. (1974). [Robust tests for the equality of variances](https://doi.org/10.1080/01621459.1974.10482955). *Journal of the American Statistical Association, 69*(346), 364–367.
3. Conover, W. J., Johnson, M. E., & Johnson, M. M. (1981). [A comparative study of tests for homogeneity of variances, with applications to the outer continental shelf bidding data](https://doi.org/10.1080/00401706.1981.10487680). *Technometrics, 23*(4), 351–361.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Checks/CheckEqualVariancesAroundMeanExample.quorum`, data `StudentChoices/Data/UnevenSpread.csv`. The page's code is the `Run` action without its class, with `return test:Run()` written as `TestResult result = test:Run()`.
- **Output:** the quoted sentence is copied from the StudentChoices log [45/79], re-checked against the log regenerated 2026-11-30 20:39 (unchanged). It matches R (`References/Checks/CheckEqualVariancesAroundMeanExample.txt`: Levene, center mean, F = 7.9490, df 2 and 74, p = 0.00075). The Brown-Forsythe value 7.77 is from Log [44/79] and the same R file.
- **Library check:**
  - `ModelDesign:AddCategoricalInput` at `Statistics/Decisions/ModelDesign.quorum:428`, `AddNumericalOutput` at `:238`, `GetVarianceCheck(DataFrame)` at `:1606`.
  - `PreparedTest:UseMeanAsCenter(boolean)` at `Statistics/Decisions/PreparedTest.quorum:256`; `Run` at `:441`.
  - `TestResult:GetFormalSummary` at `Results/TestResult.quorum:336`.
  - The result class is `CompareSeveralVariancesAroundMeanResult` (`Results/Checks/CompareSeveralVariancesAroundMeanResult.quorum:49`), comment lines 7–25.
- **Choice text:** fixed 2026-11-30. Log [45] now reads "check equal variances (Levene)" and says Levene's test runs around each group's mean, as UseMeanAsCenter asks. Not quoted on the page.
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): [2] and [3] resolve and match. [1] has no DOI or stable link that I found; cited without a link; editors, pages and publisher from memory.
- **To verify (written from memory):** that Brown and Forsythe found Levene's mean version too liberal with skewed (heavy-tailed) data; that comparison studies "generally favored" the median version [3]; that some programs label the mean version "Levene's test" (I believe SPSS does; not named on the page).
- **Engage answers (reasonable choices; the reasons matter more than the pick):**
  1. Brown-Forsythe: strongly right-skewed times.
  2. Either; roughly normal data, so the versions should agree. Levene's is fine.
  3. Brown-Forsythe: heavy skew from a few large incomes.
  4. The zeros are a data problem first (missed exam is not a score of 0); decide whether to exclude them, then the median version is more robust if any remain.
  5. Levene's (mean), to match the earlier study, and perhaps report both.
  - Discussion: when both give the same conclusion, as here (7.95 vs 7.77), the choice doesn't matter; choosing the version in advance avoids picking the more convenient p-value.
- **Second pass (2026-12-01):** stale line numbers updated (`GetVarianceCheck` 1474, `PreparedTest:Run` 388).
- **Data table (2026-12-01):** the page now shows UnevenSpread.csv (77 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
