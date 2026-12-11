# Checking Equal Variances: the Brown-Forsythe Test

## Overview

Student's t-test and the classic analysis of variance (ANOVA) assume that every group is about equally spread out. A check of equal variances asks whether the groups' spreads differ by more than chance would explain. Quorum runs it automatically before a t-test or an ANOVA of independent groups, and it can also run it alone. Unless told otherwise, Quorum uses the **Brown-Forsythe test**, the version of Levene's test that measures spread around each group's median.

### Goals

- Name the test both ways: checking equal variances, and the Brown-Forsythe test.
- Explain how the test turns a question about spread into a question about means.
- Run the check on a data set with a model design, and read its formal summary.
- Judge what a significant check tells a reader, and what it leaves out.

## Warm up

Three class sections take the same test. In one, nearly everyone scores between 70 and 80; in another, scores run from 30 to 100. Could the two sections have the same average? Would comparing their averages be fair in the same way to both?

### Vocabulary

```csv
Term,Definition
Variance,"How spread out values are: the average squared distance from the mean. The standard deviation is its square root."
Median,"The middle value when the values are sorted."
Absolute deviation,"How far a value is from a center, ignoring whether it is above or below."
F statistic,"A ratio comparing how much group averages differ with how much values differ within groups."
Homogeneity of variance,"The assumption that every group has the same variance."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
AddCategoricalInput,"design:AddCategoricalInput(""section"")","Names the column that splits the data into groups."
GetVarianceCheck,PreparedTest test = design:GetVarianceCheck(frame),"Makes the check of equal variances for the design, ready to run."
Run,TestResult result = test:Run(),"Runs the check and returns its result."
GetFormalSummary,output result:GetFormalSummary(),"Gives the result as a write-up in the style of the American Psychological Association (APA)."
```

## Explore

### What the Test Is

The check asks whether several groups have equal variances. Its technical name is the **Brown-Forsythe test**, also called Levene's test around the median. Howard Levene proposed the idea in 1960 [1]: measure how far each value is from its group's mean, then run an ANOVA on those distances. Morton Brown and Alan Forsythe showed in 1974 that using each group's median instead of its mean makes the test more trustworthy when the data are skewed [2]. A later study comparing dozens of variance tests found the median version among the few that were both robust and powerful [3], which is why many programs use it by default.

### The Equations

For each value Yᵢⱼ (value j in group i), the test finds its distance from the group's median Ỹᵢ:

<math display="block">
  <msub><mi>Z</mi><mrow><mi>i</mi><mi>j</mi></mrow></msub><mo>=</mo>
  <mrow><mo>|</mo><msub><mi>Y</mi><mrow><mi>i</mi><mi>j</mi></mrow></msub><mo>−</mo><msub><mover><mi>Y</mi><mo>~</mo></mover><mi>i</mi></msub><mo>|</mo></mrow>
</math>

Then it runs a one-way ANOVA on those distances:

<math display="block">
  <mi>F</mi><mo>=</mo>
  <mfrac><mrow><mi>N</mi><mo>−</mo><mi>k</mi></mrow><mrow><mi>k</mi><mo>−</mo><mn>1</mn></mrow></mfrac>
  <mo>·</mo>
  <mfrac>
    <mrow><munderover><mo>∑</mo><mrow><mi>i</mi><mo>=</mo><mn>1</mn></mrow><mi>k</mi></munderover><msub><mi>n</mi><mi>i</mi></msub><msup><mrow><mo>(</mo><msub><mover><mi>Z</mi><mo>¯</mo></mover><mi>i</mi></msub><mo>−</mo><mover><mi>Z</mi><mo>¯</mo></mover><mo>)</mo></mrow><mn>2</mn></msup></mrow>
    <mrow><munderover><mo>∑</mo><mrow><mi>i</mi><mo>=</mo><mn>1</mn></mrow><mi>k</mi></munderover><munderover><mo>∑</mo><mrow><mi>j</mi><mo>=</mo><mn>1</mn></mrow><msub><mi>n</mi><mi>i</mi></msub></munderover><msup><mrow><mo>(</mo><msub><mi>Z</mi><mrow><mi>i</mi><mi>j</mi></mrow></msub><mo>−</mo><msub><mover><mi>Z</mi><mo>¯</mo></mover><mi>i</mi></msub><mo>)</mo></mrow><mn>2</mn></msup></mrow>
  </mfrac>
</math>

Here k is the number of groups, nᵢ is the size of group i, N is the total size, Z̄ᵢ is group i's average distance, and Z̄ is the average distance overall. A group that is more spread out has larger distances, so if the average distances differ across groups, F is large. The degrees of freedom are k − 1 and N − k.

### Running It

The data set UnevenSpread is imaginary: 77 students in three sections, Small (12 students), Medium (25) and Large (40), each with a `score`. The code below names each column's role and asks for the check of equal variances.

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
TestResult result = test:Run()
output result:GetFormalSummary()
```

The output reports the check:

> The Brown-Forsythe test found that the variances differed significantly across the groups, F(2, 74) = 7.77, p < .001.

The numbers in parentheses are the degrees of freedom. With k = 3 sections and N = 77 students, they are 3 − 1 = 2 and 77 − 3 = 74.

## Engage

The goal of this activity is to read a variance check critically. Work in pairs, on paper or with index cards. Here is what Quorum reports about the same imaginary sections when it runs an ANOVA on them, before the ANOVA itself, with each section's mean (M), standard deviation (SD) and size (n) (the normality sentences between these two are left out):

> Before the test, score had M = 64.79 (SD = 18.75, n = 40) for Large; M = 73.68 (SD = 9.92, n = 25) for Medium; and M = 75.33 (SD = 5.68, n = 12) for Small.
>
> The Brown-Forsythe test found that the variances differed significantly across the groups, F(2, 74) = 7.77, p < .001.

Answer these from the output:

1. The check says the variances differ. Which section is the most spread out, and which the least? Is that something the F value alone tells you?
2. Square the largest and smallest standard deviations (SD). About how many times larger is the largest variance than the smallest?
3. Which section is the biggest, and is it also the most spread out? Why might a reader want to know both facts together?
4. If these sections had 400 students each and the same spreads, would p get larger or smaller? If they had 4 each? What does that say about using p alone to decide whether spreads are "equal enough"?

Then discuss:
- A common practice is to run this check first, then choose Student's t-test or Welch's test depending on the result. Zimmerman argued from simulations that this two-step practice doesn't protect the error rate well, and that using Welch's test every time is better [4]. What would you do, and what would you report?
- The p < .05 cut-off is a convention. For this check, would you rather miss a real difference in spread or flag one that doesn't matter? Why?

## Wrap up

The Brown-Forsythe test checks whether groups are equally spread out by running an ANOVA on each value's distance from its group's median. A significant result says the spreads differ, but not by how much or which group differs. What would you put in a report beside the check's F and p?

Next: [Checking Equal Variances Around the Mean: Levene's Test](../Checks/CheckEqualVariancesAroundMean.md).

## References

1. Levene, H. (1960). Robust tests for equality of variances. In I. Olkin, S. G. Ghurye, W. Hoeffding, W. G. Madow, & H. B. Mann (Eds.), *Contributions to probability and statistics: Essays in honor of Harold Hotelling* (pp. 278–292). Stanford University Press.
2. Brown, M. B., & Forsythe, A. B. (1974). [Robust tests for the equality of variances](https://doi.org/10.1080/01621459.1974.10482955). *Journal of the American Statistical Association, 69*(346), 364–367.
3. Conover, W. J., Johnson, M. E., & Johnson, M. M. (1981). [A comparative study of tests for homogeneity of variances, with applications to the outer continental shelf bidding data](https://doi.org/10.1080/00401706.1981.10487680). *Technometrics, 23*(4), 351–361.
4. Zimmerman, D. W. (2004). [A note on preliminary tests of equality of variances](https://doi.org/10.1348/000711004849222). *British Journal of Mathematical and Statistical Psychology, 57*(1), 173–181.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Checks/CheckEqualVariancesExample.quorum`, data `StudentChoices/Data/UnevenSpread.csv` (77 rows: Small 12, Medium 25, Large 40; counted from the CSV). The page's code is the `Run` action without its class, with `return test:Run()` written as `TestResult result = test:Run()`.
- **Output:** the quoted sentence is copied from the StudentChoices log [44/79], re-checked against the log regenerated 2026-11-30 20:39 (unchanged). It matches R (`References/Checks/CheckEqualVariancesExample.txt`: Brown-Forsythe F = 7.7744, df 2 and 74, p = 0.00086).
- **Engage output:** the descriptive sentence and the check sentence are copied from Log [9/79] (`CompareSeveralMeansIgnoringSpreadExample`, the same data), re-checked against the 2026-11-30 20:39 log. They are now two quote lines, with the page saying the Shapiro-Wilk sentences between them are left out, in place of the earlier "[...]" (which kept the line from matching the log word for word). I checked the means and SDs against the CSV (64.79/18.75, 73.68/9.92, 75.33/5.68).
- **Library check:**
  - `ModelDesign:AddCategoricalInput` at `Statistics/Decisions/ModelDesign.quorum:428`, `AddNumericalOutput` at `:238`, `GetVarianceCheck(DataFrame)` at `:1606`.
  - `PreparedTest:Run` at `Statistics/Decisions/PreparedTest.quorum:441`; the median default is documented at `UseMeanAsCenter`, `:251–258`.
  - `TestResult:GetFormalSummary` at `Results/TestResult.quorum:336`.
  - The result class is `CompareSeveralVariancesResult` (`Results/Checks/CompareSeveralVariancesResult.quorum:46`), comment lines 7–25.
- **Library surprise (fixed 2026-11-30):** the "Choice" text in Log [44] had the Brown-Forsythe and Levene's tests backwards. It now reads "check equal variances (Brown-Forsythe)" and names the median as the default, UseMeanAsCenter as Levene's original test. The page doesn't quote it.
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): [2], [3], [4] resolve and match (authors, year, title, journal, volume, issue, pages). [1] is a chapter in an edited book with no DOI; I found no stable link and cite it without one. Its editors, page range (278–292) and publisher are from memory.
- **To verify (written from memory):** Levene's editors and pages; that Brown and Forsythe also proposed a trimmed-mean center (not stated on the page); my summaries of [3] ("among the few robust and powerful") and [4] ("two-step practice doesn't protect the error rate well; use Welch unconditionally").
- **Engage answers:**
  1. Large is the most spread out (SD 18.75), Small the least (SD 5.68). F alone doesn't say which.
  2. 18.75² ≈ 351.6, 5.68² ≈ 32.3, about 11 times.
  3. Large is both the biggest and the most spread out. Whether the bigger groups have the bigger variances changes how a classic ANOVA's p-value is affected (a well-known result; I didn't cite it on the page, so students only need to notice that both facts matter). In these imaginary data the classic ANOVA gives p = .025 and Welch's ANOVA p = .013 (Data README; Log [8], [9]).
  4. With 400 each, p would be smaller (more power for the same spreads); with 4 each, larger. So p measures evidence, not size; the SDs show how big the difference is.
- **Second pass (2026-12-01):** the Overview says "automatically" in place of "on its own". Stale line numbers updated (`GetVarianceCheck` 1474, `PreparedTest:Run` 388).
- **Second pass, SD (2026-12-01):** the sentence introducing the Engage quote now spells out M, SD and n before the quote uses them.
- **Data table (2026-12-01):** the page now shows UnevenSpread.csv (77 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
