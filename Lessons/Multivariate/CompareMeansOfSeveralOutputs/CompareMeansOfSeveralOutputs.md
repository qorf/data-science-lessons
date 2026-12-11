# Comparing Means of Several Outputs: One-Way MANOVA

## Overview

A **one-way multivariate analysis of variance (MANOVA)** asks whether several groups differ on several outputs taken together. Quorum runs it when a design has two or more numerical outputs and one categorical input. Before the MANOVA, Quorum runs **Box's M test**, which checks that the outputs vary together in the same way in every group.

### Goals

- Name the test both ways: comparing means of several outputs, and the one-way MANOVA.
- Read Pillai's trace as the share of the outputs' variation that the groups explain.
- Run the test, read its formal summary, and collect chosen numbers from each step with a listener.
- Decide which numbers from the check and the test a reader needs.

## Warm up

Three language programs each teach 20 students. Each student gets a reading, a writing and a speaking score. One program might be best at speaking and another at writing. What would a single test of all three scores tell you that three separate tests wouldn't, and what would it hide?

### Vocabulary

```csv
Term,Definition
Covariance matrix,"A table of every output's variance and every pair of outputs' covariance."
Box's M test,"A check of whether the groups' covariance matrices differ."
Pillai's trace,"A number from 0 up to the smaller of the number of outputs and the number of groups minus one, reporting how much of the outputs' variation the groups explain together."
Wilks' lambda,"Another MANOVA statistic: the share of the outputs' variation that the groups don't explain. Smaller means a larger effect."
Listener,"An object whose actions are called once for each step in a test's sequence."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
AddNumericalOutput,"design:AddNumericalOutput(""speaking"")","Names a column being measured; call it once for each output."
TestResultListener,class KeyNumbers is TestResultListener,"A class whose Visit actions receive each test's result. Override only the ones you need."
VisitCompareSeveralCovariances,action VisitCompareSeveralCovariances(CompareSeveralCovariancesResult result),"Called with Box's M test's result."
VisitCompareMeansOfSeveralOutputs,action VisitCompareMeansOfSeveralOutputs(CompareMeansOfSeveralOutputsResult result),"Called with the one-way MANOVA's result."
VisitSequence,result:VisitSequence(numbers),"Visits every step in the order it ran: the check before, then the test."
```

## Explore

### What the Test Is

The test compares the means of several outputs across groups. Its technical name is the **one-way MANOVA**. It has no single inventor. Samuel Wilks generalized the analysis of variance to several outputs in 1932, with the statistic now called Wilks' lambda [1]. Maurice Bartlett [2] and K. C. Sreedharan Pillai [3] proposed the trace statistic Quorum reports, Pillai's trace. Chester Olson compared six MANOVA statistics in simulations and recommended Pillai's trace as the most robust when assumptions are broken [4]. George Box's M test, which runs first, comes from his 1949 paper on likelihood criteria [5].

### The Equations

A MANOVA splits the outputs' variation into two matrices: **H**, the variation between the group means, and **E**, the variation within the groups. Pillai's trace is

<math display="block">
  <mi>V</mi><mo>=</mo>
  <mo>tr</mo><mo>[</mo>
  <mi mathvariant="bold">H</mi>
  <msup><mrow><mo>(</mo><mi mathvariant="bold">H</mi><mo>+</mo><mi mathvariant="bold">E</mi><mo>)</mo></mrow><mrow><mo>−</mo><mn>1</mn></mrow></msup>
  <mo>]</mo>
</math>

where tr, the trace, adds up a matrix's diagonal. With one output, V is the between-groups sum of squares divided by the total, the share of variation explained. With s = min(p, k − 1), for p outputs and k groups, V becomes an F statistic:

<math display="block">
  <mi>F</mi><mo>=</mo>
  <mfrac><mi>V</mi><mrow><mi>s</mi><mo>−</mo><mi>V</mi></mrow></mfrac>
  <mo>×</mo>
  <mfrac><msub><mi>df</mi><mn>2</mn></msub><msub><mi>df</mi><mn>1</mn></msub></mfrac>
</math>

### Running It

The data set ThreeOutcomes is imaginary: 60 students in three programs (Classroom, Immersion and Online), 20 in each, with a `reading`, `writing` and `speaking` score.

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
design:AddCategoricalInput("program")
design:AddNumericalOutput("reading")
design:AddNumericalOutput("writing")
design:AddNumericalOutput("speaking")
TestResult result = design:Run(frame)
output result:GetFormalSummary()
```

The output reports Box's M test, then the MANOVA:

> Box's M test found that the covariance matrices did not differ significantly across the groups of program, M = 16.67, χ²(12) = 15.40, p = .220.
>
> The effect of program on the outputs together was significant by Pillai's trace, V = 0.50, F(6, 112) = 6.19, p < .001.

Here χ² is the chi-squared approximation to Box's M, with 12 degrees of freedom, and V is Pillai's trace. By hand: s = min(3, 2) = 2, so F ≈ 0.498 / (2 − 0.498) × 112 / 6 ≈ 6.19.

The formal summary is one long text. To pick out a few numbers from each step, a program can use a listener instead. Because it needs a second class, this version has a `Main` class:

A Quorum file holds one class, so this program has two files: `Main.quorum` and `KeyNumbers.quorum`.

> **Block editor:** starting program, `Main.quorum`:

```quorum
use Libraries.Compute.Statistics.DataFrame
use Libraries.Compute.Statistics.Decisions.ModelDesign
use Libraries.Compute.Statistics.Decisions.Results.TestResult

class Main
    action Main
        DataFrame frame
        frame:Load("ThreeOutcomes.csv")
        ModelDesign design
        design:AddCategoricalInput("program")
        design:AddNumericalOutput("reading")
        design:AddNumericalOutput("writing")
        design:AddNumericalOutput("speaking")
        TestResult result = design:Run(frame)
        KeyNumbers numbers
        result:VisitSequence(numbers)
    end
end
```

> **Block editor:** a second file in the same program, `KeyNumbers.quorum`:

```quorum
use Libraries.Compute.Statistics.Decisions.TestResultListener
use Libraries.Compute.Statistics.Decisions.Results.Checks.CompareSeveralCovariancesResult
use Libraries.Compute.Statistics.Decisions.Results.Multivariate.CompareMeansOfSeveralOutputsResult
use Libraries.Compute.Statistics.Decisions.Results.Parts.MultivariateEffectTest
use Libraries.Compute.Statistics.Decisions.Results.Parts.MultivariateStatistic

class KeyNumbers is TestResultListener
    action VisitCompareSeveralCovariances(CompareSeveralCovariancesResult result)
        output "Box's M = " + result:GetM() + ", p = " + result:GetModelSignificance()
    end

    action VisitCompareMeansOfSeveralOutputs(CompareMeansOfSeveralOutputsResult result)
        MultivariateEffectTest row = result:GetRow("program")
        MultivariateStatistic names
        MultivariateStatistic pillai = row:GetStatistic(names:PILLAI)
        output "Pillai's trace = " + pillai:GetValue() + ", F = " + pillai:GetF() + ", p = " + pillai:GetProbability()
    end
end
```

`VisitSequence` calls `VisitCompareSeveralCovariances` with the check first, then `VisitCompareMeansOfSeveralOutputs` with the MANOVA. Each row of a MANOVA is named for its input, here `program`, and holds one statistic for each of Pillai's trace, Wilks' lambda and the Hotelling-Lawley trace.

## Engage

The goal of this activity is to decide which numbers a reader needs. Work in pairs, in the block editor, starting from the listener program.

1. Change `VisitCompareMeansOfSeveralOutputs` so that it also outputs Wilks' lambda, using `names:WILKS` in place of `names:PILLAI`. Before running it, predict: will Wilks' lambda be close to 0 or close to 1 for a large effect? Run it and check.
2. Change `VisitCompareSeveralCovariances` so that it outputs the p-value of Box's M test's F approximation, using `result:GetFProbability()`. Is it close to the chi-squared p-value?
3. Discuss, on paper or with index cards:
   - Box's M test checks an assumption. If its p-value were .03, what would you do: stop, report it, or switch to a different test? Who would you trust to decide?
   - Wilks' lambda and Pillai's trace usually agree. When might a reader prefer one? Olson [4] is one place researchers turn for an answer.
   - The MANOVA says the programs differ on the outputs together. Which output or outputs differ? What would you need to report to answer that, and which numbers in the formal summary help?

## Wrap up

A one-way MANOVA compares several groups on several outputs at once, after Box's M test checks that the outputs vary together alike in each group. A listener collects chosen numbers from each step. Why does a test of several outputs together not tell you which output differs?

Next: [Comparing Means of Several Outputs Across Factors: Factorial MANOVA](../Multivariate/CompareMeansOfSeveralOutputsAcrossFactors.md).

## References

1. Wilks, S. S. (1932). [Certain generalizations in the analysis of variance](https://doi.org/10.1093/biomet/24.3-4.471). *Biometrika, 24*(3–4), 471–494.
2. Bartlett, M. S. (1939). [A note on tests of significance in multivariate analysis](https://doi.org/10.1017/S0305004100020880). *Mathematical Proceedings of the Cambridge Philosophical Society, 35*(2), 180–185.
3. Pillai, K. C. S. (1955). [Some new test criteria in multivariate analysis](https://doi.org/10.1214/aoms/1177728599). *The Annals of Mathematical Statistics, 26*(1), 117–121.
4. Olson, C. L. (1974). [Comparative robustness of six tests in multivariate analysis of variance](https://doi.org/10.1080/01621459.1974.10480224). *Journal of the American Statistical Association, 69*(348), 894–908.
5. Box, G. E. P. (1949). [A general distribution theory for a class of likelihood criteria](https://doi.org/10.1093/biomet/36.3-4.317). *Biometrika, 36*(3–4), 317–346.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Multivariate/CompareMeansOfSeveralOutputsExample.quorum`, data `StudentChoices/Data/ThreeOutcomes.csv` (README row 33: a multivariate difference by program, Pillai p < 0.001). The first program is the example's `Run` action without its class, with `ThreeOutcomes.csv` as the path.
- **Output:** both quoted sentences are copied from the StudentChoices log ([15/79]). They match R's reference (`References/Multivariate/CompareMeansOfSeveralOutputsExample.txt`: Box's M chi-squared = 15.404, df = 12, p = 0.2201; Pillai = 0.49819, F = 6.192, df = 6, 112, p = 1.23e-05).
  - Hand calculation: V = 0.498189, s = 2, df1 = 6, df2 = 112: 0.498189 / 1.501811 × 18.667 = 6.192. The formula is the library's (`quorum-language/.../Statistics/Tests/CompareMeans.quorum:1568–1571`: `f = (pillaiTrace / (s - pillaiTrace)) * (df2 / df1)`).
  - The listener program's output isn't shown, since it isn't in the StudentChoices log. Its numbers should be M = 16.67, p = .220, V = 0.498, F = 6.19, p = 1.23e-05, but the exact text formatting of the numbers is unknown.
- **Library check (listener):**
  - `TestResultListener` (`Statistics/Decisions/TestResultListener.quorum:95`); `VisitCompareMeansOfSeveralOutputs` `:137`; `VisitCompareSeveralCovariances` `:237`.
  - `TestResult:VisitSequence` `Results/TestResult.quorum:124` (before steps, then this one, then after steps); `GetModelSignificance` `:576`; `GetFormalSummary` `:336`.
  - Box's M runs as the MANOVA's "before" step (`Results/Checks/CompareSeveralCovariancesResult.quorum:19–23`, the class comment). `CompareSeveralCovariancesResult:GetM` `:78`, `GetFProbability` `:114`, `Visit` `:136`.
  - `CompareMultivariateMeansResult:GetRow(text)` `Results/Multivariate/CompareMultivariateMeansResult.quorum:36`; rows are named for their source (`TestRunner.quorum:2188`), and the log prints "row program".
  - `MultivariateEffectTest:GetStatistic(text)` `Results/Parts/MultivariateEffectTest.quorum:67`.
  - `MultivariateStatistic` constants `PILLAI` `:23`, `WILKS` `:22`; `GetValue` `:64`, `GetF` `:79`, `GetProbability` `:84`. The `MultivariateStatistic names` / `names:PILLAI` pattern is the library's own (`TestRunner.quorum:2212`).
  - `ModelDesign` actions as on the previous page (`:425`, `:235`, `:1607`).
- **Code not compiled.** The listener program uses `class Main` with `action Main` plus a second class in one file, the pattern in `quorum-test/QuorumTest/Scripts/Statistics/Pass/VarianceRatioInverse.quorum`. Whether the block editor accepts two classes in one program should be checked.
- **Library surprise:** Roy's greatest root is in R's reference but not filled in by the library (`TestRunner.quorum:2189–2191`).
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): all five DOIs resolve; authors, year, title, journal, volume, issue and full page ranges match.
- **To verify (from memory):**
  - Pillai's given names (K. C. Sreedharan Pillai).
  - That Bartlett (1939) proposed the trace statistic later named for Pillai, and that Olson (1974) recommended Pillai's trace as the most robust for general use.
- **Engage kind:** change the listener.
- **Engage answers (from the log's key numbers):**
  1. Close to 0: Wilks' lambda is the share not explained. It is 0.557, F(6, 110) = 6.24, p = 1.15e-05.
  2. Box's M F approximation: F(12, 15745) = 1.28, p = .221, close to the chi-squared p = .220.
  3. Discussion: a significant Box's M is a warning, not an automatic stop; with equal group sizes (20 each) Pillai's trace is often described as robust to it (Olson). The MANOVA doesn't say which output differs; follow-up tests are needed, and the means in the summary suggest Immersion is higher on speaking (73.02 vs 65.48 and 63.76) and Online lower on writing (64.22 vs about 70.6).
- **Second pass (2026-12-01):** the vocabulary gave Pillai's trace a range of "0 to the number of comparisons"; its maximum is s = min(outputs, groups − 1). Updated stale line numbers.
- **Data table (2026-12-01):** the page now shows ThreeOutcomes.csv (60 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
