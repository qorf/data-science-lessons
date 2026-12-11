# Comparing Two Ranked Means: the Mann-Whitney U Test

## Overview

A **Mann-Whitney U test** asks whether values in one of two groups tend to rank higher than values in the other. It puts every value from both groups in one order and compares the groups' ranks, so a few extreme values count no more than the largest ranks. Quorum runs it when a design has a ranked output and one categorical input with exactly two groups, or a numerical output when the test is set to compare ranks.

### Goals

- Name the test both ways: comparing two ranked means, and the Mann-Whitney U test (also called the Wilcoxon rank-sum test).
- Read U as a count of how often one group's values beat the other's.
- Set a test to compare ranks with `Nonparametric`, and read its formal summary.
- Predict how the system's choice and its answer change when the data or the code change.

## Warm up

The model page compared tutored and untutored students' mean scores with a t-test. Suppose instead you lined up all 60 students from lowest score to highest. If tutoring made no difference, where would you expect the tutored students to fall in that line?

### Vocabulary

```csv
Term,Definition
Rank,"A value's place when all the values are put in order: 1 for the smallest, 2 for the next, and so on."
Rank sum,"The total of the ranks that belong to one group."
U statistic,"Out of every pairing of one value from each group, how many times one group's value is higher (a tie counts as half)."
Nonparametric test,"A test that doesn't assume the data follow a particular distribution, such as the normal distribution; many work with ranks."
Rosenthal's r,"An effect size for a rank test: z divided by the square root of the number of values."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
GetPreparedTest,PreparedTest test = design:GetPreparedTest(frame),"Returns the test the design leads to, so its options can be set before it runs."
Nonparametric,test:Nonparametric(true),"Ranks a numerical output and compares the ranks instead of the means."
Run,TestResult result = test:Run(),"Runs the test with its options and returns the result."
```

## Explore

### What the Test Is

The test compares two groups' ranks. Its technical names are the **Mann-Whitney U test** and the **Wilcoxon rank-sum test**; they are the same test. Frank Wilcoxon proposed the rank sum in 1945 for two groups of equal size [1]. Henry Mann and Donald Whitney extended it in 1947 to groups of any size, with the U statistic and its distribution [2]. The output reports medians, but the test does not compare medians alone: it asks whether a value from one group tends to be larger than a value from the other. Michael Fay and Michael Proschan reviewed what the test does and doesn't show, and when a t-test may answer the question better [3].

### The Equations

Rank all n₁ + n₂ values together. If R₁ is the sum of the first group's ranks:

<math display="block">
  <msub><mi>U</mi><mn>1</mn></msub><mo>=</mo>
  <msub><mi>R</mi><mn>1</mn></msub><mo>−</mo>
  <mfrac><mrow><msub><mi>n</mi><mn>1</mn></msub><mo>(</mo><msub><mi>n</mi><mn>1</mn></msub><mo>+</mo><mn>1</mn><mo>)</mo></mrow><mn>2</mn></mfrac>
</math>

U₁ counts the pairings in which the first group's value is higher. The two groups' U values add to n₁n₂, and Quorum reports the smaller one. For the p-value, U is turned into z:

<math display="block">
  <mi>z</mi><mo>=</mo>
  <mfrac>
    <mrow><mi>U</mi><mo>−</mo><mfrac><mrow><msub><mi>n</mi><mn>1</mn></msub><msub><mi>n</mi><mn>2</mn></msub></mrow><mn>2</mn></mfrac></mrow>
    <msqrt><mfrac><mrow><msub><mi>n</mi><mn>1</mn></msub><msub><mi>n</mi><mn>2</mn></msub><mo>(</mo><msub><mi>n</mi><mn>1</mn></msub><mo>+</mo><msub><mi>n</mi><mn>2</mn></msub><mo>+</mo><mn>1</mn><mo>)</mo></mrow><mn>12</mn></mfrac></msqrt>
  </mfrac>
</math>

Here n₁n₂/2 is the U expected if neither group tends to rank higher, and the bottom is how much U would vary by chance. Quorum also corrects for ties and by one half for continuity.

### Running It

The data set TutoringScores is imaginary: 30 tutored and 30 untutored students, with a `score` for each. The score is a numerical output, so the code asks for the test first and sets it to compare ranks before running it.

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
test:Nonparametric(true)
TestResult result = test:Run()
output result:GetFormalSummary()
```

Its output reports each group's median and interquartile range, then the test:

> The ranks of score were significantly higher for Tutored (Mdn = 78.45) than for Untutored (Mdn = 71.65), U = 220.50, p < .001, r = .44.

Here Mdn is a median and r is Rosenthal's r. By hand: n₁n₂/2 = 450 and the bottom of z is √(30 × 30 × 61 / 12) ≈ 67.6, so z ≈ (450 − 220.5 − 0.5) / 67.6 ≈ 3.39, and r ≈ 3.39 / √60 ≈ .44.

## Engage

The goal of this activity is to predict what the system will do when the code changes. Work in pairs in the block editor, and write each prediction down before running the program.

<details>
<summary>The data: TinySample.csv, 12 rows, columns person, group and score</summary>
<div role="region" aria-label="TinySample data table" tabindex="0" style="max-height: 20em; overflow: auto;">
<table>
<caption>TinySample.csv (imaginary): 12 rows</caption>
<thead><tr><th scope="col">person</th><th scope="col">group</th><th scope="col">score</th></tr></thead>
<tbody>
<tr><td>P01</td><td>Treatment</td><td>40.8</td></tr>
<tr><td>P02</td><td>Treatment</td><td>57.4</td></tr>
<tr><td>P03</td><td>Treatment</td><td>61.1</td></tr>
<tr><td>P04</td><td>Treatment</td><td>64.8</td></tr>
<tr><td>P05</td><td>Treatment</td><td>57.3</td></tr>
<tr><td>P06</td><td>Treatment</td><td>57.1</td></tr>
<tr><td>P07</td><td>Control</td><td>56.6</td></tr>
<tr><td>P08</td><td>Control</td><td>44.9</td></tr>
<tr><td>P09</td><td>Control</td><td>51.9</td></tr>
<tr><td>P10</td><td>Control</td><td>43.8</td></tr>
<tr><td>P11</td><td>Control</td><td>45.6</td></tr>
<tr><td>P12</td><td>Control</td><td>48.9</td></tr>
</tbody>
</table>
</div>
</details>

1. In the starting program, change the file to `TinySample.csv` and the input to `group`. This imaginary data set has only 6 people in each of two groups. Predict which test the system will choose, and whether the result will be significant. Run it, then add `output result:GetChoice():ToText()` and compare the choice text with your prediction.
2. The tiny study's medians differ by about 10 points. Why might a difference that size not be significant with 6 people per group? Does "not significant" mean the groups are the same?
3. Quorum finds this test's p-value from the normal approximation, even for groups this small. An exact p-value counts every possible way of splitting the ranks. When would you want the exact one?
4. Go back to TutoringScores and remove the step that sets `Nonparametric`. Predict which test runs instead. Run it, and compare its choice text and its p-value with the rank test's.

## Wrap up

The Mann-Whitney U test compares two independent groups by ranking all their values together. Quorum runs it for a ranked output, or for a numerical output with `Nonparametric`. What does it tell you that a t-test doesn't, and what does it give up?

Next: [Comparing Two Related Ranked Means: the Wilcoxon Signed-Rank Test](../Ranks/CompareTwoRelatedRankedMeans.md).

## References

1. Wilcoxon, F. (1945). [Individual comparisons by ranking methods](https://doi.org/10.2307/3001968). *Biometrics Bulletin, 1*(6), 80–83.
2. Mann, H. B., & Whitney, D. R. (1947). [On a test of whether one of two random variables is stochastically larger than the other](https://doi.org/10.1214/aoms/1177730491). *The Annals of Mathematical Statistics, 18*(1), 50–60.
3. Fay, M. P., & Proschan, M. A. (2010). [Wilcoxon-Mann-Whitney or t-test? On assumptions for hypothesis tests and multiple interpretations of decision rules](https://doi.org/10.1214/09-SS051). *Statistics Surveys, 4*, 1–39.

---

## Review notes (not part of the page)

- **Source examples:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Ranks/CompareTwoRankedMeansExample.quorum` (data `StudentChoices/Data/TutoringScores.csv`) and, for Engage, `CompareTwoRankedMeansTinySampleExample.quorum` (data `TinySample.csv`, columns `person, group, score`). The page's code is the first example's `Run` action without its class, with `return test:Run()` written as `TestResult result = test:Run()` and the output line.
- **Output:**
  - The quoted sentence is copied from the StudentChoices log [21/79]. It matches R (`References/Ranks/CompareTwoRankedMeansExample.txt`): R gives W = U = 679.5 with Tutored first; Quorum reports the other group's U, 900 − 679.5 = 220.5. Quorum's p (0.00070966) matches R's normal approximation with continuity correction; R's exact p is 0.00052.
  - The hand calculation ignores ties and still gives z = 3.386, which matches the log's r (0.43711 × √60 = 3.386).
  - Engage 1's expected output is [22/79]: "did not differ significantly between Treatment (Mdn = 57.35) and Control (Mdn = 47.25), U = 6.00, p = .066, r = .53." Its p (0.06555) matches R's normal approximation with continuity correction; R's exact p is 0.0649, so here the approximation is close.
  - Engage 4's result is Welch's t-test on the model page ([3/79]: t(57.24) = 3.88, p < .001).
- **Known library limit:** Mann-Whitney uses the normal approximation even for tiny samples. The page says so in Engage 3, where the tiny sample appears.
- **Library check:**
  - `ModelDesign:AddCategoricalInput` at `Statistics/Decisions/ModelDesign.quorum:428`, `AddNumericalOutput` at `:238`, `GetPreparedTest(DataFrame)` at `:1540`.
  - `PreparedTest:Nonparametric` at `Statistics/Decisions/PreparedTest.quorum:415`, `Run` at `:441`.
  - `TestResult:GetFormalSummary` at `Results/TestResult.quorum:336`, `GetChoice` at `:267`. `TestChoice:ToText`, used the same way in `Results/Ranks/CompareTwoRankedMeansResult.quorum:43`, is at `Statistics/Decisions/TestChoice.quorum:100`.
  - The result class is `CompareTwoRankedMeansResult` (`Results/Ranks/CompareTwoRankedMeansResult.quorum:47`); its comment says the p-value is the "normal approximation". Its `ReportTest` (`:128`) names the group with the higher median first.
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): all three DOIs resolve and the authors, year, title, journal, volume and issue match. Crossref gives only the first page for [1]; its last page (83) is from memory. [3] has no issue number.
- **To verify (from memory):** Wilcoxon's 1945 rank sum being for equal group sizes; Mann and Whitney's first names (Henry, Donald). Fay and Proschan's paper is cited only for what its title says.
- **Engage kind:** change the code. **Answers:**
  1. Still the Mann-Whitney U test: the choice text says "the Mann-Whitney U test for two groups or the Kruskal-Wallis test for more; the data decide which", and there are two groups. Not significant, p = .066.
  2. With 6 per group, there are few possible orderings and much uncertainty, so even a large difference can arise by chance. Not significant means the data can't rule out chance, not that the groups are equal; r = .53 is large.
  3. With small groups, and when p is near a cut-off. Here R's exact p, .065, is close to Quorum's .066.
  4. Welch's t-test; the choice text names comparing means. It is also significant (p < .001), so both tests agree on this data set.
- **Second pass (2026-12-01):** updated the stale `path:line` citations in the library check (ModelDesign, PreparedTest); the page text is unchanged.
- **Data table (2026-12-01):** the page now shows TutoringScores.csv (60 rows), TinySample.csv (12 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
