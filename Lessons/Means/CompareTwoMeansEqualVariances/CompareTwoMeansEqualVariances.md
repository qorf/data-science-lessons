# Comparing Two Means with Equal Spreads: Student's t-test

## Overview

**Student's t-test** asks whether two groups' averages differ by more than chance would explain, assuming the two groups are equally spread out. Quorum runs it only when asked: by default it runs Welch's t-test, which doesn't make that assumption. Calling `AssumeEqualVariances(true)` on the design's test asks for Student's version.

### Goals

- Name the test both ways: comparing two means with equal variances, and Student's two-sample t-test.
- Explain what a pooled standard deviation is and when pooling is reasonable.
- Ask for a test option with `GetPreparedTest` and `AssumeEqualVariances`, and read the formal summary.
- Argue for Student's or Welch's t-test for a given study.

## Warm up

Two classes of 30 take the same quiz, and their scores are about equally spread out. If you knew for certain the spreads were equal, could you use that to get a sharper answer? What would go wrong if you assumed it and you were mistaken?

### Vocabulary

```csv
Term,Definition
Variance,"The standard deviation squared: another measure of spread."
Pooled standard deviation,"One standard deviation for both groups together, found by combining each group's variance."
Assumption,"Something a test takes to be true about the data; if it's false, the p-value can be wrong."
Degrees of freedom,"How many independent pieces of information an estimate rests on; it sets the shape of the t distribution."
Independent groups,"Groups made of different people, so no one is measured twice."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
GetPreparedTest,PreparedTest test = design:GetPreparedTest(frame),"Gets the test the design leads to, ready to run, so options can be set first."
AssumeEqualVariances,test:AssumeEqualVariances(true),"Asks for the version of the test that assumes the groups are equally spread out."
Run,TestResult result = test:Run(),"Runs the test with its options and returns the result."
GetFormalSummary,output result:GetFormalSummary(),"Gives the result as a write-up in the style of the American Psychological Association (APA)."
```

## Explore

### What the Test Is

The test compares two means, assuming equal variances. Its technical name is **Student's two-sample t-test**, also called the independent-samples t-test with equal variances. William Sealy Gosset, publishing as "Student", invented the t-test in 1908 [1], and Ronald Fisher later gave the two-sample form its modern shape [2]. Bernard Lewis Welch removed the equal-variances assumption in 1938 [3] and generalized his solution in 1947 [4]. Methods papers by Graeme Ruxton [5] and by Marie Delacre and colleagues [6], based on simulations, argue that Welch's version should be the default because it loses little when the spreads are equal and protects against wrong answers when they differ, especially when the groups also differ in size. Quorum follows that advice, so Student's version has to be asked for by name.

### The Equations

The two variances, s₁² and s₂², are combined into one pooled variance, weighted by each group's size, n₁ and n₂:

<math display="block">
  <msubsup><mi>s</mi><mi>p</mi><mn>2</mn></msubsup><mo>=</mo>
  <mfrac>
    <mrow><mo>(</mo><msub><mi>n</mi><mn>1</mn></msub><mo>−</mo><mn>1</mn><mo>)</mo><msubsup><mi>s</mi><mn>1</mn><mn>2</mn></msubsup><mo>+</mo><mo>(</mo><msub><mi>n</mi><mn>2</mn></msub><mo>−</mo><mn>1</mn><mo>)</mo><msubsup><mi>s</mi><mn>2</mn><mn>2</mn></msubsup></mrow>
    <mrow><msub><mi>n</mi><mn>1</mn></msub><mo>+</mo><msub><mi>n</mi><mn>2</mn></msub><mo>−</mo><mn>2</mn></mrow>
  </mfrac>
</math>

Then the difference between the means, x̄₁ and x̄₂, is divided by its standard error:

<math display="block">
  <mi>t</mi><mo>=</mo>
  <mfrac>
    <mrow><msub><mover><mi>x</mi><mo>¯</mo></mover><mn>1</mn></msub><mo>−</mo><msub><mover><mi>x</mi><mo>¯</mo></mover><mn>2</mn></msub></mrow>
    <mrow><msub><mi>s</mi><mi>p</mi></msub><msqrt><mfrac><mn>1</mn><msub><mi>n</mi><mn>1</mn></msub></mfrac><mo>+</mo><mfrac><mn>1</mn><msub><mi>n</mi><mn>2</mn></msub></mfrac></msqrt></mrow>
  </mfrac>
  <mo>,</mo><mspace width="1em"/>
  <mi>df</mi><mo>=</mo><msub><mi>n</mi><mn>1</mn></msub><mo>+</mo><msub><mi>n</mi><mn>2</mn></msub><mo>−</mo><mn>2</mn>
</math>

Unlike Welch's, the degrees of freedom are always a whole number.

### Running It

The data set TutoringScores is imaginary: 30 tutored and 30 untutored students, with a `score` for each. This time the program gets the test first, sets the option, and then runs it.

<details>
<summary>The data: TutoringScores.csv, 60 rows, columns student, tutoring and score</summary>
<div role="region" aria-label="TutoringScores data table" tabindex="0" style="max-height: 20em; overflow: auto;">
<table>
<caption>TutoringScores.csv (imaginary): 60 rows</caption>
<thead><tr><th scope="col">student</th><th scope="col">tutoring</th><th scope="col">score</th></tr></thead>
<tbody>
<tr><td>S01</td><td>Tutored</td><td>69.7</td></tr>
<tr><td>S02</td><td>Tutored</td><td>84.9</td></tr>
<tr><td>S03</td><td>Tutored</td><td>84.4</td></tr>
<tr><td>S04</td><td>Tutored</td><td>90.9</td></tr>
<tr><td>S05</td><td>Tutored</td><td>78.9</td></tr>
<tr><td>S06</td><td>Tutored</td><td>73.2</td></tr>
<tr><td>S07</td><td>Tutored</td><td>75.9</td></tr>
<tr><td>S08</td><td>Tutored</td><td>71.5</td></tr>
<tr><td>S09</td><td>Tutored</td><td>68.5</td></tr>
<tr><td>S10</td><td>Tutored</td><td>89.3</td></tr>
<tr><td>S11</td><td>Tutored</td><td>78.1</td></tr>
<tr><td>S12</td><td>Tutored</td><td>71.6</td></tr>
<tr><td>S13</td><td>Tutored</td><td>79.8</td></tr>
<tr><td>S14</td><td>Tutored</td><td>76.1</td></tr>
<tr><td>S15</td><td>Tutored</td><td>84.1</td></tr>
<tr><td>S16</td><td>Tutored</td><td>77.3</td></tr>
<tr><td>S17</td><td>Tutored</td><td>72.5</td></tr>
<tr><td>S18</td><td>Tutored</td><td>76.2</td></tr>
<tr><td>S19</td><td>Tutored</td><td>88.6</td></tr>
<tr><td>S20</td><td>Tutored</td><td>90.4</td></tr>
<tr><td>S21</td><td>Tutored</td><td>74.2</td></tr>
<tr><td>S22</td><td>Tutored</td><td>69.9</td></tr>
<tr><td>S23</td><td>Tutored</td><td>82</td></tr>
<tr><td>S24</td><td>Tutored</td><td>75.4</td></tr>
<tr><td>S25</td><td>Tutored</td><td>83.8</td></tr>
<tr><td>S26</td><td>Tutored</td><td>92.4</td></tr>
<tr><td>S27</td><td>Tutored</td><td>81.6</td></tr>
<tr><td>S28</td><td>Tutored</td><td>78.8</td></tr>
<tr><td>S29</td><td>Tutored</td><td>69.8</td></tr>
<tr><td>S30</td><td>Tutored</td><td>80.9</td></tr>
<tr><td>S31</td><td>Untutored</td><td>71.7</td></tr>
<tr><td>S32</td><td>Untutored</td><td>72.8</td></tr>
<tr><td>S33</td><td>Untutored</td><td>83.4</td></tr>
<tr><td>S34</td><td>Untutored</td><td>79</td></tr>
<tr><td>S35</td><td>Untutored</td><td>70.7</td></tr>
<tr><td>S36</td><td>Untutored</td><td>74.3</td></tr>
<tr><td>S37</td><td>Untutored</td><td>62.7</td></tr>
<tr><td>S38</td><td>Untutored</td><td>70.5</td></tr>
<tr><td>S39</td><td>Untutored</td><td>53</td></tr>
<tr><td>S40</td><td>Untutored</td><td>65.6</td></tr>
<tr><td>S41</td><td>Untutored</td><td>70</td></tr>
<tr><td>S42</td><td>Untutored</td><td>69.7</td></tr>
<tr><td>S43</td><td>Untutored</td><td>77</td></tr>
<tr><td>S44</td><td>Untutored</td><td>72.3</td></tr>
<tr><td>S45</td><td>Untutored</td><td>65.4</td></tr>
<tr><td>S46</td><td>Untutored</td><td>80.2</td></tr>
<tr><td>S47</td><td>Untutored</td><td>60.5</td></tr>
<tr><td>S48</td><td>Untutored</td><td>63.8</td></tr>
<tr><td>S49</td><td>Untutored</td><td>75.3</td></tr>
<tr><td>S50</td><td>Untutored</td><td>90.2</td></tr>
<tr><td>S51</td><td>Untutored</td><td>82.8</td></tr>
<tr><td>S52</td><td>Untutored</td><td>78.8</td></tr>
<tr><td>S53</td><td>Untutored</td><td>74.8</td></tr>
<tr><td>S54</td><td>Untutored</td><td>64.1</td></tr>
<tr><td>S55</td><td>Untutored</td><td>66.3</td></tr>
<tr><td>S56</td><td>Untutored</td><td>76.3</td></tr>
<tr><td>S57</td><td>Untutored</td><td>71.6</td></tr>
<tr><td>S58</td><td>Untutored</td><td>61.8</td></tr>
<tr><td>S59</td><td>Untutored</td><td>69.1</td></tr>
<tr><td>S60</td><td>Untutored</td><td>74.8</td></tr>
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
frame:Load("TutoringScores.csv")
ModelDesign design
design:AddCategoricalInput("tutoring")
design:AddNumericalOutput("score")
PreparedTest test = design:GetPreparedTest(frame)
test:AssumeEqualVariances(true)
TestResult result = test:Run()
output result:GetFormalSummary()
```

The output still checks the spreads before the test, and then reports it:

> The Brown-Forsythe test found that the variances did not differ significantly across the groups, F(1, 58) = 0.05, p = .816.
>
> The mean of score was significantly higher for Tutored (M = 79.02) than for Untutored (M = 71.62), t(58) = 3.88, p < .001, mean difference = 7.41, 95% CI [3.59, 11.22], d = 1.00, 95% CI [0.46, 1.54].

The Brown-Forsythe test checks whether the spreads differ; here they don't. M is a mean, CI is a confidence interval, and d is Cohen's d. By hand: with equal group sizes, the pooled standard deviation is √((6.95² + 7.80²) / 2) ≈ 7.39, the standard error is 7.39 × √(1/30 + 1/30) ≈ 1.91, and t ≈ 7.41 / 1.91 ≈ 3.88. That is the same t as Welch's test on the same data; when the groups are the same size, only the degrees of freedom differ (58 here, 57.24 for Welch's).

## Engage

The goal of this activity is to argue for one test over its neighbor. Work in pairs, on paper or with index cards. For each imaginary study below, argue for Student's t-test or Welch's t-test, and give one reason based on the group sizes, the spreads, or what you know before collecting data:

1. This page's study: 30 and 30 students, standard deviations 6.95 and 7.80.
2. A small section of 12 students and a large section of 40, standard deviations about 6 and 19.
4. Two groups of 10 and 50 people whose standard deviations are both about 8.
5. Fifty volunteers randomly assigned to two groups of 25, before any data are collected.

Then discuss:
- Quorum checks the spreads with the Brown-Forsythe test before the t-test. Some people use that check to pick which t-test to run. Donald Zimmerman's simulations [7] suggest that choosing this way works worse than always using Welch's test. Why might a two-step choice cause trouble, especially with small samples?
- When the groups are the same size, Student's and Welch's t are the same number. So when does the choice matter most?

## Wrap up

Student's t-test pools the two groups' spreads, which is fair only when they really are equal. Quorum runs Welch's version unless you ask for Student's. When would you be confident enough to ask?

Next: [Comparing Two Related Means: the Paired t-test](../Means/CompareTwoRelatedMeans.md).

## References

1. Student [W. S. Gosset]. (1908). [The probable error of a mean](https://doi.org/10.2307/2331554). *Biometrika, 6*(1), 1–25.
2. Fisher, R. A. (1925). Applications of "Student's" distribution. *Metron, 5*(3), 90–104.
3. Welch, B. L. (1938). [The significance of the difference between two means when the population variances are unequal](https://doi.org/10.1093/biomet/29.3-4.350). *Biometrika, 29*(3–4), 350–362.
4. Welch, B. L. (1947). [The generalization of "Student's" problem when several different population variances are involved](https://doi.org/10.1093/biomet/34.1-2.28). *Biometrika, 34*(1–2), 28–35.
5. Ruxton, G. D. (2006). [The unequal variance t-test is an underused alternative to Student's t-test and the Mann–Whitney U test](https://doi.org/10.1093/beheco/ark016). *Behavioral Ecology, 17*(4), 688–690.
6. Delacre, M., Lakens, D., & Leys, C. (2017). [Why psychologists should by default use Welch's t-test instead of Student's t-test](https://doi.org/10.5334/irsp.82). *International Review of Social Psychology, 30*(1), 92–101.
7. Zimmerman, D. W. (2004). [A note on preliminary tests of equality of variances](https://doi.org/10.1348/000711004849222). *British Journal of Mathematical and Statistical Psychology, 57*(1), 173–181.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Means/CompareTwoMeansEqualVariancesExample.quorum`, data `StudentChoices/Data/TutoringScores.csv` (the model page's data). The page's code is its `Run` action without its class; `return test:Run()` became `TestResult result = test:Run()` and `output result:GetFormalSummary()`.
- **Output:** both quoted sentences are copied from the StudentChoices log ([4/79]). They match R's reference (`References/Means/CompareTwoMeansEqualVariancesExample.txt`: Brown-Forsythe F = 0.0546, p = 0.816; t = 3.884, df = 58, p = 0.00027, d = 1.003). Hand calculation: SDs from the log; pooled SD 7.387, standard error 1.907, t = 3.884. The equal-n identity (Student's t = Welch's t when n₁ = n₂) is algebra: s_p²(2/n) = (s₁² + s₂²)/n.
- **Library check:**
  - `ModelDesign:AddCategoricalInput` at `Statistics/Decisions/ModelDesign.quorum:428`, `AddNumericalOutput` at `:238`, `GetPreparedTest(DataFrame)` at `:1540`.
  - `PreparedTest:AssumeEqualVariances` at `Statistics/Decisions/PreparedTest.quorum:394`, `Run` at `:441`. The class comment (lines 27–31) states the defaults: Welch's for two groups, the classic ANOVA for three or more.
  - `TestResult:GetFormalSummary` at `Results/TestResult.quorum:336`.
  - The result class is `CompareTwoMeansEqualVariancesResult` (`Results/Means/CompareTwoMeansEqualVariancesResult.quorum:51`).
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): [1], [3], [4], [5], [6], [7] resolve, and authors, year, title, journal, volume and issue match. [1]'s last page (25) is from memory. **[2] has no DOI or stable link I could find;** Fisher (1925), *Metron* 5(3), 90–104, is cited from memory (volume, issue and pages to verify).
- **To verify (from memory):** that Fisher's 1925 *Metron* paper gave the two-sample t-test its modern form; the summaries of [5], [6] and [7] (that [7] found the two-step choice worse than unconditional Welch's).
- **Engage answers:**
  1. Either; the spreads and sizes are similar, so they agree (t is identical; df 58 vs 57.24).
  2. Welch's: unequal sizes and very unequal spreads, the case where Student's p-value is most wrong (the small group has the smaller spread here; with the larger spread in the small group the error goes the other way).
  3. Student's is defensible since the spreads match, but with unequal sizes Welch's is safer if the spreads turn out to differ in the population.
  4. Before data, there's no evidence the spreads are equal: Welch's, as [5] and [6] advise; random assignment makes equal spreads plausible only if the treatment doesn't change spread.
  - Discussion: the preliminary test has low power in small samples (misses real differences) and the two-step procedure changes the error rate of the second test. The choice matters most when sizes differ.
- **Second pass (2026-12-01):** added Welch (1938) as [3] (checked with `checkdoi.py`), with the same wording as the Welch page; later references renumbered [4]–[7] in the text and the notes. Updated stale line numbers.
- **Data table (2026-12-01):** the page now shows TutoringScores.csv (60 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
