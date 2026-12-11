# Comparing Two Groups on Several Outputs: Two-Group MANOVA

## Overview

Sometimes a study measures several things about each person, such as reading, writing and speaking scores, and asks whether two groups differ on all of them **together**. Quorum runs this comparison when a design has two or more numerical outputs and one categorical input with exactly two groups. The test is a **multivariate analysis of variance (MANOVA)** with two groups, and Quorum reports it with **Pillai's trace**.

### Goals

- Name the test both ways: comparing two groups on several outputs, and a two-group MANOVA reported with Pillai's trace.
- Read Pillai's trace as the share of the outputs' variation that the two groups explain together.
- Run the test on a data set with a model design, and read its formal summary.
- Decide when one test of the outputs together fits a study better than a separate test for each output.

## Warm up

A school compares its morning and evening tracks on three scores: reading, writing and speaking. The morning track is a little higher on all three. Would you run three t-tests, one for each score, or one test of all three together? What could go wrong with each choice?

### Vocabulary

```csv
Term,Definition
Output,"A value measured on each person; this test has two or more of them."
Multivariate,"Using several outputs at once, rather than one at a time."
Covariance,"How two outputs vary together: whether people high on one tend to be high or low on the other."
Pillai's trace,"A number from 0 to 1 that reports how much of the outputs' variation the groups explain together."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
AddNumericalOutput,"design:AddNumericalOutput(""reading"")","Names a column being measured. Calling it again for other columns gives the design several outputs."
AddCategoricalInput,"design:AddCategoricalInput(""track"")","Names the column that splits the data into groups."
Run,TestResult result = design:Run(frame),"Chooses the test that fits the design and the data, runs it, and returns the result."
GetFormalSummary,output result:GetFormalSummary(),"Gives the result as a write-up in the style of the American Psychological Association (APA)."
```

## Explore

### What the Test Is

The test compares two groups on several means at once. Its technical name is the **one-way MANOVA**, here with two groups, and Quorum reports it with **Pillai's trace**, a statistic K. C. Sreedharan Pillai proposed in 1955 [1]. Instead of one difference between two means, the test uses the differences on every output, and it accounts for how the outputs vary together. With two groups, the oldest form of this test is Harold Hotelling's T², published in 1931 as a generalization of Student's t [2]; with two groups, Pillai's trace gives exactly the same F and p. Testing the outputs together keeps the chance of a false positive at its stated level, where several separate t-tests would each add their own chance. Researchers disagree about when this matters: Huberty and Morris argue that the choice between one multivariate test and several separate ones should follow the research question, not a rule [3].

### The Equations

A MANOVA splits the outputs' variation into two matrices: **H**, the variation between the group means, and **E**, the variation within the groups. Pillai's trace is

<math display="block">
  <mi>V</mi><mo>=</mo>
  <mo>tr</mo><mo>[</mo>
  <mi mathvariant="bold">H</mi>
  <msup><mrow><mo>(</mo><mi mathvariant="bold">H</mi><mo>+</mo><mi mathvariant="bold">E</mi><mo>)</mo></mrow><mrow><mo>−</mo><mn>1</mn></mrow></msup>
  <mo>]</mo>
</math>

Each piece is a version of something from the one-output analysis of variance (ANOVA), built for several outputs at once:

- **E**, the within-groups matrix, is the variation of people around their own group's mean. With three outputs it is a 3 × 3 table. Its diagonal holds each output's within-groups sum of squares, the same number a one-output ANOVA uses for its error. Each entry off the diagonal is a sum of cross-products: it says whether people above their group's mean on one output tend to be above it, or below it, on the other.
- **H**, the between-groups matrix, is the same kind of table built from the group means instead: how far each group's mean is from the overall mean, weighted by the group's size. Its diagonal holds each output's between-groups sum of squares.
- **H + E** is the total variation: every person around the overall mean.
- **(H + E)⁻¹** is the inverse of the total. Multiplying by an inverse is the matrix version of dividing, so **H(H + E)⁻¹** is the matrix version of "between-groups variation divided by total variation". Using the whole table, not just its diagonal, accounts for outputs that vary together, so two outputs that measure much the same thing aren't counted twice.
- **tr**, the trace, adds up the diagonal of that matrix to give one number.

With one output, every matrix is a single number, and V is the between-groups sum of squares divided by the total: the share of the output's variation that the groups explain, called eta squared (η²). With two groups and several outputs, V runs from 0 to 1 and keeps that meaning: the share of the variation that the groups explain, along the combination of the outputs that separates the two groups best.

With p outputs and groups of n₁ and n₂, V becomes an F statistic on p and n₁ + n₂ − p − 1 degrees of freedom:

<math display="block">
  <mi>F</mi><mo>=</mo>
  <mfrac><mi>V</mi><mrow><mn>1</mn><mo>−</mo><mi>V</mi></mrow></mfrac>
  <mo>×</mo>
  <mfrac>
    <mrow><msub><mi>n</mi><mn>1</mn></msub><mo>+</mo><msub><mi>n</mi><mn>2</mn></msub><mo>−</mo><mi>p</mi><mo>−</mo><mn>1</mn></mrow>
    <mi>p</mi>
  </mfrac>
</math>

### Running It

The data set ThreeOutcomes is imaginary: 60 students, 30 in a morning track and 30 in an evening track, each with a `reading`, `writing` and `speaking` score. The code below adds all three outputs and the one input.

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
use Libraries.Compute.Statistics.Decisions.Results.TestResult

DataFrame frame
frame:Load("ThreeOutcomes.csv")
ModelDesign design
design:AddCategoricalInput("track")
design:AddNumericalOutput("reading")
design:AddNumericalOutput("writing")
design:AddNumericalOutput("speaking")
TestResult result = design:Run(frame)
output result:GetFormalSummary()
```

Its output lists each output's mean in each track, reports Box's M test (a check that the outputs' covariances are alike in both groups), then reports the test:

> The effect of track on the outputs together was not significant by Pillai's trace, V = 0.05, F(3, 56) = 1.06, p = .372.

Here V is Pillai's trace, and F(3, 56) is the F statistic with 3 and 56 degrees of freedom. By hand, with V = 0.0539: F = 0.0539 / 0.9461 × (60 − 3 − 1) / 3 ≈ 0.0570 × 18.67 ≈ 1.06. So the two tracks explain about 5% of the variation in the three outputs together. The morning track scored a little higher on all three outputs, but differences this small would often happen by chance.

## Engage

The goal of this activity is to choose between one multivariate test and a separate t-test for each output. Work in pairs, on paper or with index cards. For each study below, argue for one of the two choices, and write one sentence that names what the study's question is about:

1. A language program wants to know whether its morning and evening tracks differ in overall language skill, measured by reading, writing and speaking subscores of one test.
2. A principal asks three separate questions about two schools: Do their reading scores differ? Do their attendance rates differ? Do their cafeteria ratings differ?
3. Two raters each score the same essays, and their scores agree almost perfectly. A study compares two classes on both raters' scores.
4. A study compares two teaching methods on six outputs, with only 8 students in each group.

Then discuss:
- Item 1 matches this page's example. If the MANOVA isn't significant, should you still run a t-test for each output? What would that do to the chance of a false positive?
- The output says "not significant" because p is above .05. That cut-off is a convention. What would you report so that a reader can judge the size of the difference for themselves?

## Wrap up

A two-group MANOVA compares two groups on several outputs at once, using how the outputs vary together, and Quorum reports it with Pillai's trace. When is one question about several outputs better than several questions about one output each?

Next: [Comparing Means of Several Outputs: One-Way MANOVA](../Multivariate/CompareMeansOfSeveralOutputs.md).

## References

1. Pillai, K. C. S. (1955). [Some new test criteria in multivariate analysis](https://doi.org/10.1214/aoms/1177728599). *The Annals of Mathematical Statistics, 26*(1), 117–121.
2. Hotelling, H. (1931). [The generalization of Student's ratio](https://doi.org/10.1214/aoms/1177732979). *The Annals of Mathematical Statistics, 2*(3), 360–378.
3. Huberty, C. J., & Morris, J. D. (1989). [Multivariate analysis versus multiple univariate analyses](https://doi.org/10.1037/0033-2909.105.2.302). *Psychological Bulletin, 105*(2), 302–308.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Multivariate/CompareTwoGroupsOfOutputsExample.quorum`, data `StudentChoices/Data/ThreeOutcomes.csv` (README row: 60 rows, three programs by two tracks, 10 per cell). The page's code is that example's `Run` action without its class, as a top-level program, with `ThreeOutcomes.csv` as the path.
- **Output:** the quoted sentence is copied from the StudentChoices log ([14/79]). It matches R's reference (`References/Multivariate/CompareTwoGroupsOfOutputsExample.txt`: Pillai = 0.0539, F = 1.0635, df = 3, 56, p = 0.372; Box's M chi-squared = 8.56, df = 6, p = 0.200).
  - The hand calculation uses R's Pillai = 0.0539 (rounded); exactly, V/(1 − V) = 0.056972 (the Hotelling-Lawley trace with two groups), × 56/3 = 1.0635. Hotelling's T² would be 58 × 0.056972 = 3.304; the page mentions T² only as history.
  - The means quoted in words (morning higher on all three) are from the log's formal summary: reading 73.38 vs 70.09, writing 69.52 vs 67.41, speaking 68.46 vs 66.38.
- **Library check:**
  - `ModelDesign:AddCategoricalInput` `:428`, `AddNumericalOutput` `:238`, `Run(DataFrame)` `:1741` (`Statistics/Decisions/ModelDesign.quorum`).
  - `TestResult:GetFormalSummary` at `Results/TestResult.quorum:336`.
  - The result class is `CompareMeansOfSeveralOutputsResult` (`Results/Multivariate/CompareMeansOfSeveralOutputsResult.quorum:44`), built at `TestRunner.quorum:1826–1827`; its report name is "one-way multivariate analysis of variance (MANOVA)" (`Results/Multivariate/CompareMeansOfSeveralOutputsResult.quorum:48`).
- **Library surprises:**
  - The library never reports T² itself, only Pillai's trace, Wilks' lambda and the Hotelling-Lawley trace (`TestRunner.quorum:2189–2191`). The user chose Pillai's trace as the statistic to report (2026-11-30); the "Choice" text is now "compare means (MANOVA)" (the regenerated Log [14/79] has it). The page was rewritten around the MANOVA and Pillai's trace (2026-11-30, the user's request); Hotelling's T² appears only as the historical two-group form, with the same F and p. The Pillai (1955) reference is the one the one-way MANOVA page already uses, checked there in Crossref.
  - Roy's greatest root has a constant (`MultivariateStatistic.quorum:24`) but is never filled in; R's reference reports it.
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): both DOIs resolve, and the authors, year, title, journal, volume, issue and full page ranges match.
- **To verify (from memory):** that Huberty and Morris's main argument is that the choice should follow the research question (and that MANOVA isn't a needed "protection" before univariate tests). The formal summary's own sentence gives the protection rationale; the page presents both.
- **Pillai's trace pieces (added 2026-11-30 at the user's request):** from the standard definitions of the hypothesis (H) and error (E) sums-of-squares-and-cross-products matrices. To verify: the closing reading, that with two groups V is the squared canonical correlation, the share of variation explained along the best-separating combination of the outputs (s = 1, so V = λ/(1 + λ)); and the plain wording "aren't counted twice" for how the inverse handles correlated outputs.
- **Engage kind:** choose between two tests.
- **Engage answers:**
  1. MANOVA: one question about related subscores of one skill.
  2. Separate tests: three unrelated questions; combining them answers a question nobody asked. (A correction for several tests is still worth discussing.)
  3. Neither fits well as a MANOVA: two nearly identical outputs make the covariance matrix close to singular, so the test becomes unstable. Average the raters, or use one score.
  4. Doubtful either way: with p = 6 and n₁ + n₂ = 16, the F has 6 and 9 degrees of freedom, and the covariance estimate is poor. Fewer outputs or more students.
  - Discussion: running each t-test only after a non-significant MANOVA, or always, raises the overall false-positive chance; report means, differences and an effect size.
- **Second pass (2026-12-01):** the note about the Log's old Choice text was stale; the Log now reads "compare means (MANOVA)". Updated stale line numbers.
- **Data table (2026-12-01):** the page now shows ThreeOutcomes.csv (60 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
