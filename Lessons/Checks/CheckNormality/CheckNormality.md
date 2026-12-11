# Checking Normality: the Shapiro-Wilk Test

## Overview

Many tests, such as the t-test and the analysis of variance (ANOVA), assume that the numbers they compare come from a **normal distribution**, the symmetric bell shape. A normality check asks whether a set of numbers could plausibly have come from one. Quorum runs this check automatically before a t-test, or an ANOVA with one input, and it can also run the check alone. The test it uses is the **Shapiro-Wilk test**.

### Goals

- Name the test both ways: checking normality, and the Shapiro-Wilk test.
- Read W as a measure of how closely sorted data follow the pattern a normal distribution would give.
- Run the check on a data set with a model design, and read its formal summary.
- Decide what a failed normality check does, and doesn't, mean for the test that follows.

## Warm up

A help desk records how long 50 people wait. Most wait a few minutes, but two wait more than an hour. Would you expect those times to form a bell shape? What would the long waits do to the average?

### Vocabulary

```csv
Term,Definition
Normal distribution,"A symmetric, bell-shaped pattern where most values sit near the middle and fewer sit far out on either side."
Skewed,"Not symmetric: one side has a long tail of values far from the rest."
Assumption,"A condition a test needs for its p-value to be trustworthy."
W statistic,"The Shapiro-Wilk test's measure, from 0 to 1, of how closely the data follow a normal pattern; values near 1 fit well."
p-value,"If the data really came from a normal distribution, how often a W this low or lower would happen by chance."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
AddNumericalOutput,"design:AddNumericalOutput(""hours"")","Names the column to check."
GetNormalityCheck,PreparedTest test = design:GetNormalityCheck(frame),"Makes the normality check for the design, ready to run."
Run,TestResult result = test:Run(),"Runs the check and returns its result."
GetFormalSummary,output result:GetFormalSummary(),"Gives the result as a write-up in the style of the American Psychological Association (APA)."
```

## Explore

### What the Test Is

The check asks whether data could come from a normal distribution. Its technical name is the **Shapiro-Wilk test**, or the W test. Samuel Shapiro and Martin Wilk published it in 1965 [1], as an analysis-of-variance style test for normality, with tables for samples of up to 50. Patrick Royston later extended it to much larger samples and gave the approximations for its p-value that most software, including Quorum's library, uses today [2], [3]. Guides for researchers often recommend it as the normality test to use first [4].

How much the check helps depends on the sample size, a point the textbook by Andy Field and colleagues makes at length [5]. In a small sample, where normality matters most, the test has little power, so data far from normal can pass. In a large sample, it flags even tiny departures that don't matter, because with many values the mean is close to normal anyway (the central limit theorem), and t-tests and ANOVAs hold up well. So a check's p-value is best read together with the sample size and a summary of the data's shape.

### The Equations

The test sorts the data from smallest to largest, x₍₁₎ to x₍ₙ₎, and compares them with the values a normal sample of the same size would be expected to have:

<math display="block">
  <mi>W</mi><mo>=</mo>
  <mfrac>
    <msup>
      <mrow><mo>(</mo><munderover><mo>∑</mo><mrow><mi>i</mi><mo>=</mo><mn>1</mn></mrow><mi>n</mi></munderover><msub><mi>a</mi><mi>i</mi></msub><msub><mi>x</mi><mrow><mo>(</mo><mi>i</mi><mo>)</mo></mrow></msub><mo>)</mo></mrow>
      <mn>2</mn>
    </msup>
    <mrow><munderover><mo>∑</mo><mrow><mi>i</mi><mo>=</mo><mn>1</mn></mrow><mi>n</mi></munderover><msup><mrow><mo>(</mo><msub><mi>x</mi><mi>i</mi></msub><mo>−</mo><mover><mi>x</mi><mo>¯</mo></mover><mo>)</mo></mrow><mn>2</mn></msup></mrow>
  </mfrac>
</math>

Here n is the number of values, x₍ᵢ₎ is the i-th smallest value, x̄ is the mean, and the weights aᵢ come from the expected values of a sorted normal sample. The top is a spread estimate that only works well for normal data; the bottom is the ordinary sum of squared distances from the mean. When the data are normal, the two agree and W is close to 1. A small W, with a small p-value, says the data differ from normal.

### Running It

The data set SleepHours is imaginary: the nightly `hours` of sleep of 40 students. The code below names the column and asks for the normality check.

<details>
<summary>The data: SleepHours.csv, 40 rows, columns student and hours</summary>
<div role="region" aria-label="SleepHours data table" tabindex="0" style="max-height: 20em; overflow: auto;">
<table>
<caption>SleepHours.csv (imaginary): 40 rows</caption>
<thead><tr><th scope="col">student</th><th scope="col">hours</th></tr></thead>
<tbody>
<tr><td>S01</td><td>6.4</td></tr>
<tr><td>S02</td><td>6.1</td></tr>
<tr><td>S03</td><td>8.1</td></tr>
<tr><td>S04</td><td>6.8</td></tr>
<tr><td>S05</td><td>7.8</td></tr>
<tr><td>S06</td><td>7.3</td></tr>
<tr><td>S07</td><td>6.1</td></tr>
<tr><td>S08</td><td>6.8</td></tr>
<tr><td>S09</td><td>6.9</td></tr>
<tr><td>S10</td><td>7.3</td></tr>
<tr><td>S11</td><td>7.3</td></tr>
<tr><td>S12</td><td>7.9</td></tr>
<tr><td>S13</td><td>8</td></tr>
<tr><td>S14</td><td>7.6</td></tr>
<tr><td>S15</td><td>8.8</td></tr>
<tr><td>S16</td><td>7.6</td></tr>
<tr><td>S17</td><td>8.1</td></tr>
<tr><td>S18</td><td>6.7</td></tr>
<tr><td>S19</td><td>6</td></tr>
<tr><td>S20</td><td>7.1</td></tr>
<tr><td>S21</td><td>7.5</td></tr>
<tr><td>S22</td><td>6.8</td></tr>
<tr><td>S23</td><td>5.9</td></tr>
<tr><td>S24</td><td>9.2</td></tr>
<tr><td>S25</td><td>6.2</td></tr>
<tr><td>S26</td><td>6.7</td></tr>
<tr><td>S27</td><td>8</td></tr>
<tr><td>S28</td><td>7.1</td></tr>
<tr><td>S29</td><td>9</td></tr>
<tr><td>S30</td><td>6.9</td></tr>
<tr><td>S31</td><td>7.1</td></tr>
<tr><td>S32</td><td>8.3</td></tr>
<tr><td>S33</td><td>7.1</td></tr>
<tr><td>S34</td><td>9.1</td></tr>
<tr><td>S35</td><td>7.7</td></tr>
<tr><td>S36</td><td>8.8</td></tr>
<tr><td>S37</td><td>7.7</td></tr>
<tr><td>S38</td><td>8.9</td></tr>
<tr><td>S39</td><td>6.8</td></tr>
<tr><td>S40</td><td>8.6</td></tr>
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
frame:Load("SleepHours.csv")
ModelDesign design
design:AddNumericalOutput("hours")
PreparedTest test = design:GetNormalityCheck(frame)
TestResult result = test:Run()
output result:GetFormalSummary()
```

The output reports the check:

> A Shapiro-Wilk test found that hours did not differ significantly from a normal distribution, W = .96, p = .215.

W = .96 is close to 1, and p = .215 is above the conventional .05 cut-off, so there is no strong sign that the sleep hours are far from normal. That isn't proof that they are normal: a check can only find a difference, not show there is none. If the design has a categorical input, the check runs in each group separately. With a repeated input, it checks each time point separately; a paired t-test's assumption is about the differences between time points, which this check doesn't test directly.

## Engage

The goal of this activity is to predict what the normality check does when the data or the design change. Work in pairs in the block editor. Before each run, write down your prediction.

<details>
<summary>The data: WaitTimes.csv, 50 rows, columns ticket and minutes</summary>
<div role="region" aria-label="WaitTimes data table" tabindex="0" style="max-height: 20em; overflow: auto;">
<table>
<caption>WaitTimes.csv (imaginary): 50 rows</caption>
<thead><tr><th scope="col">ticket</th><th scope="col">minutes</th></tr></thead>
<tbody>
<tr><td>T01</td><td>4.4</td></tr>
<tr><td>T02</td><td>1.3</td></tr>
<tr><td>T03</td><td>2</td></tr>
<tr><td>T04</td><td>14.6</td></tr>
<tr><td>T05</td><td>17.4</td></tr>
<tr><td>T06</td><td>10.6</td></tr>
<tr><td>T07</td><td>3.5</td></tr>
<tr><td>T08</td><td>4.2</td></tr>
<tr><td>T09</td><td>3.3</td></tr>
<tr><td>T10</td><td>1.4</td></tr>
<tr><td>T11</td><td>4.3</td></tr>
<tr><td>T12</td><td>3.3</td></tr>
<tr><td>T13</td><td>3.2</td></tr>
<tr><td>T14</td><td>1.5</td></tr>
<tr><td>T15</td><td>4.6</td></tr>
<tr><td>T16</td><td>5.7</td></tr>
<tr><td>T17</td><td>3.5</td></tr>
<tr><td>T18</td><td>5.6</td></tr>
<tr><td>T19</td><td>3.2</td></tr>
<tr><td>T20</td><td>4.5</td></tr>
<tr><td>T21</td><td>3.2</td></tr>
<tr><td>T22</td><td>3.4</td></tr>
<tr><td>T23</td><td>4.4</td></tr>
<tr><td>T24</td><td>3.7</td></tr>
<tr><td>T25</td><td>6.3</td></tr>
<tr><td>T26</td><td>0.5</td></tr>
<tr><td>T27</td><td>4.9</td></tr>
<tr><td>T28</td><td>7.7</td></tr>
<tr><td>T29</td><td>4.3</td></tr>
<tr><td>T30</td><td>8.6</td></tr>
<tr><td>T31</td><td>85.5</td></tr>
<tr><td>T32</td><td>2.6</td></tr>
<tr><td>T33</td><td>62</td></tr>
<tr><td>T34</td><td>2.7</td></tr>
<tr><td>T35</td><td>11.5</td></tr>
<tr><td>T36</td><td>9.3</td></tr>
<tr><td>T37</td><td>11.9</td></tr>
<tr><td>T38</td><td>5.3</td></tr>
<tr><td>T39</td><td>2.7</td></tr>
<tr><td>T40</td><td>6.1</td></tr>
<tr><td>T41</td><td>6.2</td></tr>
<tr><td>T42</td><td>2.1</td></tr>
<tr><td>T43</td><td>5.4</td></tr>
<tr><td>T44</td><td>9.1</td></tr>
<tr><td>T45</td><td>2.4</td></tr>
<tr><td>T46</td><td>2.7</td></tr>
<tr><td>T47</td><td>4.1</td></tr>
<tr><td>T48</td><td>1.7</td></tr>
<tr><td>T49</td><td>2.4</td></tr>
<tr><td>T50</td><td>2.4</td></tr>
</tbody>
</table>
</div>
</details>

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

1. Change the data set to `WaitTimes.csv` (imaginary help-desk waits) and the output column to `minutes`. Predict: will W be closer to 1 or to 0? Will the check pass? Run it, and compare the result with your prediction.
2. Change the data set to `TeachingMethods.csv` (imaginary scores under four teaching methods), set the output to `score`, and add a step before the check: `design:AddCategoricalInput("method")`. Predict how many W values the output will give. Run it.
3. For each run, output `result:GetChoice():ToText()` as well. Find the sentence that explains which check was chosen. What changed in it between steps 1 and 2, and why?

Then discuss:
- In step 2, some methods pass and some fail. Does one failing group mean the whole comparison is untrustworthy? What else would you want to know, such as how many students are in each group?
- A normality test on a very large sample can flag a tiny, harmless departure, and on a very small one it can miss a large one [4], [5]. The .05 cut-off is a convention. What would you examine besides the p-value before deciding the data are "normal enough"?

## Wrap up

The Shapiro-Wilk test checks whether data could come from a normal distribution, and Quorum runs it before t-tests and ANOVAs with one input. A passing check is not proof of normality, and a failing one doesn't decide the analysis on its own. When a check fails, what are your options?

Next: [Checking Equal Variances: the Brown-Forsythe Test](../Checks/CheckEqualVariances.md).

## References

1. Shapiro, S. S., & Wilk, M. B. (1965). [An analysis of variance test for normality (complete samples)](https://doi.org/10.1093/biomet/52.3-4.591). *Biometrika, 52*(3–4), 591–611.
2. Royston, J. P. (1982). [An extension of Shapiro and Wilk's W test for normality to large samples](https://doi.org/10.2307/2347973). *Applied Statistics, 31*(2), 115–124.
3. Royston, P. (1995). [Remark AS R94: A remark on algorithm AS 181: The W-test for normality](https://doi.org/10.2307/2986146). *Applied Statistics, 44*(4), 547–551.
4. Ghasemi, A., & Zahediasl, S. (2012). [Normality tests for statistical analysis: A guide for non-statisticians](https://doi.org/10.5812/ijem.3505). *International Journal of Endocrinology and Metabolism, 10*(2), 486–489.
5. Field, A., Miles, J., & Field, Z. (2012). *Discovering statistics using R*. SAGE.

---

## Review notes (not part of the page)

- **Source examples:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Checks/CheckNormalityExample.quorum` (data `StudentChoices/Data/SleepHours.csv`, 40 rows); Engage uses `CheckNormalitySkewedExample.quorum` (`WaitTimes.csv`, 50 rows) and `CheckNormalityByGroupExample.quorum` (`TeachingMethods.csv`, 80 rows, 20 per method). The page's code is the `Run` action without its class, with `return test:Run()` written as `TestResult result = test:Run()` and the formal summary output.
- **Output:** the quoted sentence is copied from the StudentChoices log [41/79]. It matches R (`References/Checks/CheckNormalityExample.txt`: W = 0.96317, p = 0.21473).
- **Library check:**
  - `ModelDesign:AddNumericalOutput` at `Statistics/Decisions/ModelDesign.quorum:238`; `AddCategoricalInput` at `:428` (Engage); `GetNormalityCheck(DataFrame)` at `:1570`.
  - `PreparedTest:Run` at `Statistics/Decisions/PreparedTest.quorum:441`.
  - `TestResult:GetFormalSummary` at `Results/TestResult.quorum:336`; `GetChoice` at `:267` and `TestChoice:ToText` at `Statistics/Decisions/TestChoice.quorum:100` (Engage step 3).
  - The result class is `CompareDistributionToNormalResult` (`Results/Checks/CompareDistributionToNormalResult.quorum:49`), whose comment (lines 11–27) says it runs per group of categorical and repeated inputs, and before t-tests and ANOVAs unless `IncludeAssumptionChecks(false)`.
  - The standard library's Shapiro-Wilk (`quorum-language/.../Statistics/Tests/CompareDistributions.quorum:138–140, 264`) cites Royston's AS R94 FORTRAN, which supports citing [3].
- **Known limit shown on the page:** with a repeated input the check tests each time point, not the differences (the brief's paired t-test limit).
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): all four DOIs resolve, and authors, year, title, journal, volume and issue match. Crossref gives only first pages for [2] (115) and [3] (547); their last pages (124, 551) are from memory.
- **To verify (written from memory):** Shapiro and Wilk's tables went to n = 50; Royston's extensions (1982 to about 2000, AS R94 to 5000) are summarized only as "much larger samples". The claim that guides recommend Shapiro-Wilk first, and that normality tests are oversensitive in large samples and weak in small ones, is my reading of [4]; check the wording against it.
- **Engage answers:**
  1. W falls far from 1; the check fails. Log [42/79]: "A Shapiro-Wilk test found that minutes differed significantly from a normal distribution, W = .39, p < .001." R matches (W = 0.39126).
  2. Four W values, one per method. Log [43/79]: Discussion W = .88, p = .015; Lecture W = .93, p = .169; Online W = .88, p = .016; Project W = .97, p = .732; Discussion and Online fail. R matches.
  3. The choice changes from "check normality (Shapiro-Wilk)" to "check normality in each group (Shapiro-Wilk)", because the design now has a categorical input (Log [42] and [43], "--- Choice").
  - Discussion: with 20 per group, mild departures matter less to an ANOVA than in tiny groups; students should mention examining a plot or the skew, the group sizes, and whether a rank-based test agrees. The README for WaitTimes notes the one-sample t-test and Wilcoxon test disagree on those data (p = 0.39 vs 0.043), which shows a failed check can change the conclusion.
- **Second pass (2026-12-01):**
  - The overview and wrap up said Quorum runs the check before every t-test and ANOVA. In the sequence it runs only with at most one categorical or repeated input: `AddSequence` (`TestRunner.quorum:835–837`) asks for it, and `ChooseCheck` (`TestChooser.quorum:704–706`) returns no test with two or more groupings. So factorial, factorial repeated measures and mixed ANOVAs have no normality step (Log [10/79]). Changed to "a t-test, or an ANOVA with one input".
  - Added the paragraph on sample size and reference [5] at the user's request; [5] is the R edition, as the user asked of Field's book, *Discovering statistics using R* (Field, Miles & Field, 2012, SAGE). It has no DOI or checked stable link; the authors and year are from memory, and so is the argument's place in its chapter on assumptions. Add a publisher or WorldCat link once checked. The central limit theorem clause is the standard reason large samples matter less; it isn't a quotation of Field.
  - Updated the stale `ModelDesign` and `PreparedTest` line numbers.
- **Data table (2026-12-01):** the page now shows SleepHours.csv (40 rows), TeachingMethods.csv (80 rows), WaitTimes.csv (50 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
