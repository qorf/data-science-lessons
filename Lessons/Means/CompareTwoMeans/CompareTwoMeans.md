# Comparing Two Means: Welch's t-test

## Overview

A **t-test** asks whether two groups' averages differ by more than chance would explain. Quorum runs it when a design has one numerical output and one categorical input with exactly two groups. Unless told otherwise, Quorum runs **Welch's t-test**, the version that doesn't assume the two groups are equally spread out.

### Goals

- Name the test both ways: comparing two means, and Welch's two-sample t-test.
- Read the t statistic as a difference between means measured in units of its own uncertainty.
- Run the test on a data set with a model design, and read its formal summary.
- Decide when a t-test fits a study, and when another test fits better.

## Warm up

Two classes take the same quiz. One class averages 79 and the other averages 72. Is that enough to say the classes really differ? What else would you want to know before deciding?

### Vocabulary

```csv
Term,Definition
Mean,"The average: add the values and divide by how many there are."
Standard deviation,"How spread out the values are around their mean."
Independent groups,"Groups made of different people, so no one is measured twice."
t statistic,"The difference between two means divided by its standard error."
p-value,"If the groups really didn't differ, how often a difference at least this large would happen by chance."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
AddCategoricalInput,"design:AddCategoricalInput(""tutoring"")","Names the column that splits the data into groups."
AddNumericalOutput,"design:AddNumericalOutput(""score"")","Names the column being measured."
Run,TestResult result = design:Run(frame),"Chooses the test that fits the design and the data, runs it, and returns the result."
GetFormalSummary,output result:GetFormalSummary(),"Gives the result as a write-up in the style of the American Psychological Association (APA)."
```

## Explore

### What the Test Is

The test compares two means. Its technical name is **Welch's two-sample t-test**, also called the unequal-variances t-test. William Sealy Gosset, publishing as "Student", invented the t-test in 1908 while working at the Guinness brewery in Dublin [1]. His version, now called **Student's t-test**, assumes both groups have the same spread. Bernard Lewis Welch removed that assumption in 1938 [2] and generalized his solution in 1947 [3], with degrees of freedom worked out as Franklin Satterthwaite described [4]. Welch's version gives nearly the same answer when the spreads are equal and a safer one when they aren't, which is why Quorum uses it by default [5].

### The Equations

The test divides the difference between the means by its standard error. For group means x̄₁ and x̄₂, variances s₁² and s₂², and sizes n₁ and n₂:

<math display="block">
  <mi>t</mi><mo>=</mo>
  <mfrac>
    <mrow><msub><mover><mi>x</mi><mo>¯</mo></mover><mn>1</mn></msub><mo>−</mo><msub><mover><mi>x</mi><mo>¯</mo></mover><mn>2</mn></msub></mrow>
    <msqrt>
      <mfrac><msubsup><mi>s</mi><mn>1</mn><mn>2</mn></msubsup><msub><mi>n</mi><mn>1</mn></msub></mfrac>
      <mo>+</mo>
      <mfrac><msubsup><mi>s</mi><mn>2</mn><mn>2</mn></msubsup><msub><mi>n</mi><mn>2</mn></msub></mfrac>
    </msqrt>
  </mfrac>
</math>

The degrees of freedom are often not a whole number:

<math display="block">
  <mi>df</mi><mo>=</mo>
  <mfrac>
    <msup>
      <mrow><mo>(</mo>
        <mfrac><msubsup><mi>s</mi><mn>1</mn><mn>2</mn></msubsup><msub><mi>n</mi><mn>1</mn></msub></mfrac>
        <mo>+</mo>
        <mfrac><msubsup><mi>s</mi><mn>2</mn><mn>2</mn></msubsup><msub><mi>n</mi><mn>2</mn></msub></mfrac>
      <mo>)</mo></mrow>
      <mn>2</mn>
    </msup>
    <mrow>
      <mfrac>
        <msup><mrow><mo>(</mo><msubsup><mi>s</mi><mn>1</mn><mn>2</mn></msubsup><mo>/</mo><msub><mi>n</mi><mn>1</mn></msub><mo>)</mo></mrow><mn>2</mn></msup>
        <mrow><msub><mi>n</mi><mn>1</mn></msub><mo>−</mo><mn>1</mn></mrow>
      </mfrac>
      <mo>+</mo>
      <mfrac>
        <msup><mrow><mo>(</mo><msubsup><mi>s</mi><mn>2</mn><mn>2</mn></msubsup><mo>/</mo><msub><mi>n</mi><mn>2</mn></msub><mo>)</mo></mrow><mn>2</mn></msup>
        <mrow><msub><mi>n</mi><mn>2</mn></msub><mo>−</mo><mn>1</mn></mrow>
      </mfrac>
    </mrow>
  </mfrac>
</math>

The larger t is, the less likely the difference came from chance. The t value and the degrees of freedom together give the p-value.

### Running It

The data set TutoringScores is imaginary: 30 tutored and 30 untutored students, with a `score` for each. The code below names each column's role and asks Quorum to run the test that fits.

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
use Libraries.Compute.Statistics.Decisions.Results.TestResult

DataFrame frame
frame:Load("TutoringScores.csv")
ModelDesign design
design:AddCategoricalInput("tutoring")
design:AddNumericalOutput("score")
TestResult result = design:Run(frame)
output result:GetFormalSummary()
```

Its output begins with the checks that ran first (whether each group is roughly normal, and whether their spreads differ), then reports the test:

> The mean of score was significantly higher for Tutored (M = 79.02) than for Untutored (M = 71.62), t(57.24) = 3.88, p < .001, mean difference = 7.41, 95% CI [3.59, 11.22], d = 1.00.

Here M is a mean, CI is a confidence interval, and d is Cohen's d. By hand: the standard error is √(6.95²/30 + 7.80²/30) ≈ 1.91, so t ≈ 7.41 / 1.91 ≈ 3.88.

## Engage

The goal of this activity is to decide when a t-test is the right tool. Work in pairs, on paper or with index cards. For each study below, decide whether Welch's t-test fits. If it doesn't, say what about the design rules it out:

1. Sixty students are randomly assigned to two study methods, and each takes one final exam.
2. Thirty people rate their stress before a workshop and again after it.
3. Four teaching methods are compared on one test score.
4. Two clinics' patients rate their visit from 1 to 5.
5. Two classes of 5 students each, where one score in one class is far from all the others.
6. Tutored and untutored students are compared, but the students chose whether to be tutored.

Then discuss:
- Which designs need a different test, and which only limit what you can conclude? For example, item 6 can still be tested, but can it show that tutoring caused the difference?
- The output says "significant" when p < .05. That cut-off is a convention, not a law of nature. What would you report besides the p-value, and why?

## Wrap up

A t-test compares the means of two independent groups. Quorum chooses Welch's version unless told to assume equal spreads. What does a t-test tell you, and what can't it tell you about why two groups differ?

Next: [Comparing Two Means with Equal Spreads: Student's t-test](../Means/CompareTwoMeansEqualVariances.md).

## References

1. Student [W. S. Gosset]. (1908). [The probable error of a mean](https://doi.org/10.2307/2331554). *Biometrika, 6*(1), 1–25.
2. Welch, B. L. (1938). [The significance of the difference between two means when the population variances are unequal](https://doi.org/10.1093/biomet/29.3-4.350). *Biometrika, 29*(3–4), 350–362.
3. Welch, B. L. (1947). [The generalization of "Student's" problem when several different population variances are involved](https://doi.org/10.1093/biomet/34.1-2.28). *Biometrika, 34*(1–2), 28–35.
4. Satterthwaite, F. E. (1946). [An approximate distribution of estimates of variance components](https://doi.org/10.2307/3002019). *Biometrics Bulletin, 2*(6), 110–114.
5. Delacre, M., Lakens, D., & Leys, C. (2017). [Why psychologists should by default use Welch's t-test instead of Student's t-test](https://doi.org/10.5334/irsp.82). *International Review of Social Psychology, 30*(1), 92–101.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Means/CompareTwoMeansExample.quorum`, data `StudentChoices/Data/TutoringScores.csv`. The page's code is that example's `Run` action without its class, as a top-level program.
- **Output:** the quoted sentence is copied from the StudentChoices log ([3/79]). It matches R's reference (`References/Means/CompareTwoMeansExample.txt`: t = 3.884, df = 57.237, p = 0.00027, d = 1.003). I worked out the hand calculation from the CSV: standard errors squared 1.608 and 2.028, standard error 1.907, t = 3.884, df = 57.24.
- **Library check:**
  - `ModelDesign:AddCategoricalInput` and `AddNumericalOutput` are at `Statistics/Decisions/ModelDesign.quorum:428` and `:238`, and `Run(DataFrame)` at `:1741`.
  - `TestResult:GetFormalSummary` is at `Results/TestResult.quorum:336`.
  - The result class is `CompareTwoMeansResult`, which reports "Welch's t-test".
  - These are in quorum-language's standard library, `Libraries/Compute/Statistics/Decisions`.
- **Data path:** in this repository the data file sits beside the program, at the project's root, so the page loads `TutoringScores.csv`. The Compute original loads `Data/TutoringScores.csv`; the path needs to match wherever the data sets go online.
- **Which t-test:** this page covers the default, Welch's. Student's t-test (`CompareTwoMeansEqualVariancesExample`, `AssumeEqualVariances(true)`) would get its own page, as would the one-sample and paired versions. The tiny-sample example (`CompareTwoMeansTinySampleExample`) runs the same Welch's t-test; it informs Engage item 5.
- **Engage answers:**
  1. Fits.
  2. No: the same people are measured twice, so it needs the paired t-test.
  3. No: more than two groups, so it needs an ANOVA.
  4. Questionable: a 1–5 rating is ranked, so it needs Mann-Whitney (the `AddRankedOutput` path).
  5. Questionable: the sample is tiny and has an outlier. The system still runs Welch's t-test, since it has no separate path for small samples, but with 5 students per group one extreme score can decide the result, so the p-value deserves little trust.
  6. The test runs, but without random assignment it can't show cause.
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): every DOI resolves, and the authors, year, title, journal, volume and issue match. Crossref gives only first pages for [1] and [4]; their last pages (25, 114) are from memory.
- **To verify (written from memory):** Gosset at Guinness in Dublin.
- **Not decided:**
  - **Standards section:** there is none, since these pages sit outside a course flow. One can be added if they join Wonders.
  - **Mathematical notation:** the equations are MathML in the Markdown. The website converter will need to pass them through.
- **Second pass (2026-12-01):** Welch's original unequal-variances paper is 1938 (`10.1093/biomet/29.3-4.350`, checked with `checkdoi.py`: Welch, 1938, Biometrika 29(3–4), 350–362), so it is now cited as [2], with the 1947 paper as the generalization [3]; later references renumbered. Engage answer 5 no longer claims a tiny-sample path: `TestChooser` never branches on sample size, and `CompareTwoMeansTinySampleExample` runs Welch's t-test ([5/79]). Updated stale line numbers.
- **Data table (2026-12-01):** the page now shows TutoringScores.csv (60 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
