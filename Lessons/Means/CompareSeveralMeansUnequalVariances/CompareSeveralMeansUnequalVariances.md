# Comparing Several Means with Unequal Spreads: Welch's Analysis of Variance

## Overview

**Welch's analysis of variance (ANOVA)** asks whether three or more groups' averages differ, without assuming the groups are equally spread out. Quorum runs it when asked with `AssumeEqualVariances(false)`; for three or more groups its default is still the classic ANOVA. Afterwards it compares each pair of groups with the **Games-Howell test**, which also allows unequal spreads.

### Goals

- Name the test both ways: comparing several means with unequal variances, and Welch's one-way ANOVA.
- Explain why Welch's test gives less weight to groups whose values are more spread out.
- Run the test, and use a listener to pick out numbers from each step of its sequence.
- Decide when a check's p-value matters for the test that follows it.

## Warm up

Three class sections take the same exam. The small section's scores are tightly bunched, and the large section's are spread from very low to very high. If you want to know whether the sections' averages differ, which section's average do you trust most? Why?

### Vocabulary

```csv
Term,Definition
Unequal variances,"Groups whose values are spread out by different amounts."
Weight,"How much a group counts in the test: its size divided by its variance."
Welch's F,"An F statistic built from weighted group means, so no single spread is assumed."
Games-Howell test,"A test of each pair of groups that allows unequal spreads and sizes."
Listener,"A class that receives each step of a test's sequence, so a program can pick out the numbers it needs."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
AssumeEqualVariances,test:AssumeEqualVariances(false),"Asks for the version of the test that doesn't assume equal spreads."
TestResultListener,class SpreadReport is TestResultListener,"Makes a listener; it overrides only the Visit actions for the steps it cares about."
VisitSequence,result:VisitSequence(report),"Sends every step of the sequence, in the order it ran, to the listener."
GetModelSignificance,result:GetModelSignificance(),"Gives a step's p-value."
```

## Explore

### What the Test Is

The test compares several means with unequal variances. Its technical name is **Welch's one-way analysis of variance**, or Welch's ANOVA. Bernard Lewis Welch published it in 1951 [1], extending his earlier unequal-variances t-test to more than two groups. Paul Games and John Howell proposed the pairwise test that Quorum runs next, after simulations of pairs with unequal sizes and spreads [2]. Marie Delacre and colleagues, also using simulations, argue that Welch's ANOVA should replace the classic one as the default [3]; Quorum's default for three or more groups is still the classic ANOVA, so this page asks for Welch's version by name.

### The Equations

Each of the k groups gets a weight from its size nⱼ and variance sⱼ², and the weighted mean x̃ uses those weights, with W the sum of the weights:

<math display="block">
  <msub><mi>w</mi><mi>j</mi></msub><mo>=</mo><mfrac><msub><mi>n</mi><mi>j</mi></msub><msubsup><mi>s</mi><mi>j</mi><mn>2</mn></msubsup></mfrac>
  <mo>,</mo><mspace width="1em"/>
  <mover><mi>x</mi><mo>~</mo></mover><mo>=</mo>
  <mfrac>
    <mrow><munder><mo>∑</mo><mi>j</mi></munder><msub><mi>w</mi><mi>j</mi></msub><msub><mover><mi>x</mi><mo>¯</mo></mover><mi>j</mi></msub></mrow>
    <mi>W</mi>
  </mfrac>
</math>

Welch's F compares the weighted spread of the group means with a correction for estimating each variance from a small sample:

<math display="block">
  <mi>F</mi><mo>=</mo>
  <mfrac>
    <mrow>
      <munder><mo>∑</mo><mi>j</mi></munder><msub><mi>w</mi><mi>j</mi></msub>
      <msup><mrow><mo>(</mo><msub><mover><mi>x</mi><mo>¯</mo></mover><mi>j</mi></msub><mo>−</mo><mover><mi>x</mi><mo>~</mo></mover><mo>)</mo></mrow><mn>2</mn></msup>
      <mo>/</mo><mo>(</mo><mi>k</mi><mo>−</mo><mn>1</mn><mo>)</mo>
    </mrow>
    <mrow>
      <mn>1</mn><mo>+</mo>
      <mfrac><mrow><mn>2</mn><mo>(</mo><mi>k</mi><mo>−</mo><mn>2</mn><mo>)</mo></mrow><mrow><msup><mi>k</mi><mn>2</mn></msup><mo>−</mo><mn>1</mn></mrow></mfrac>
      <munder><mo>∑</mo><mi>j</mi></munder>
      <mfrac>
        <msup><mrow><mo>(</mo><mn>1</mn><mo>−</mo><msub><mi>w</mi><mi>j</mi></msub><mo>/</mo><mi>W</mi><mo>)</mo></mrow><mn>2</mn></msup>
        <mrow><msub><mi>n</mi><mi>j</mi></msub><mo>−</mo><mn>1</mn></mrow>
      </mfrac>
    </mrow>
  </mfrac>
</math>

The second degrees of freedom, like those of Welch's t-test, are usually not a whole number.

### Running It

The data set UnevenSpread is imaginary: three sections of 12, 25 and 40 students (Small, Medium and Large), whose scores are spread out by very different amounts.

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
PreparedTest test = design:GetPreparedTest(frame)
test:AssumeEqualVariances(false)
TestResult result = test:Run()
output result:GetFormalSummary()
```

The output's checks find the spreads differ, then it reports the test:

> The mean of score differed significantly across the groups, F(2, 45.36) = 4.82, p = .013, ω² = .09.

Here 2 and 45.36 are the degrees of freedom, and ω² is omega squared, an estimate of the share of the variation in scores that goes with the section. By hand, the weights show why the Large section counts least: 12 / 5.68² ≈ 0.37 for Small, 25 / 9.92² ≈ 0.25 for Medium, and 40 / 18.75² ≈ 0.11 for Large, even though Large has the most students.

**The listener.** The formal summary reports every step in sentences. A listener lets a program take just the numbers it needs from each step. This one reports the p-value of the check of spreads before the test, Welch's F, and each pair's adjusted p-value after it. A listener is a class, so the program puts its steps in a `Main` class and the listener in a second file:

A Quorum file holds one class, so this program has two files: `Main.quorum` and `SpreadReport.quorum`.

> **Block editor:** starting program, `Main.quorum`:

```quorum
use Libraries.Compute.Statistics.DataFrame
use Libraries.Compute.Statistics.Decisions.ModelDesign
use Libraries.Compute.Statistics.Decisions.PreparedTest
use Libraries.Compute.Statistics.Decisions.Results.TestResult

class Main
    action Main
        DataFrame frame
        frame:Load("UnevenSpread.csv")
        ModelDesign design
        design:AddCategoricalInput("section")
        design:AddNumericalOutput("score")
        PreparedTest test = design:GetPreparedTest(frame)
        test:AssumeEqualVariances(false)
        TestResult result = test:Run()
        SpreadReport report
        result:VisitSequence(report)
    end
end
```

> **Block editor:** a second file in the same program, `SpreadReport.quorum`:

```quorum
use Libraries.Compute.Statistics.Decisions.TestResultListener
use Libraries.Compute.Statistics.Decisions.Results.Checks.CompareSeveralVariancesResult
use Libraries.Compute.Statistics.Decisions.Results.Means.CompareSeveralMeansUnequalVariancesResult
use Libraries.Compute.Statistics.Decisions.Results.Pairwise.CompareMeansPairwiseUnequalVariancesResult
use Libraries.Compute.Statistics.Decisions.Results.Parts.PairwiseComparison
use Libraries.Containers.Array

class SpreadReport is TestResultListener
    action VisitCompareSeveralVariances(CompareSeveralVariancesResult result)
        output "Brown-Forsythe p = " + result:GetModelSignificance()
    end

    action VisitCompareSeveralMeansUnequalVariances(CompareSeveralMeansUnequalVariancesResult result)
        output "Welch's F = " + result:GetStatistic() + ", p = " + result:GetModelSignificance()
    end

    action VisitCompareMeansPairwiseUnequalVariances(CompareMeansPairwiseUnequalVariancesResult result)
        Array<PairwiseComparison> pairs = result:GetPairs()
        integer i = 0
        repeat while i < pairs:GetSize()
            PairwiseComparison pair = pairs:Get(i)
            output pair:GetFirst() + " and " + pair:GetSecond() + ": adjusted p = " + pair:GetAdjustedProbability()
            i = i + 1
        end
    end
end
```

`VisitSequence` sends the steps in the order they ran: the normality check, the check of spreads, Welch's ANOVA, then the Games-Howell comparisons. The listener ignores the normality check, because it doesn't override that step's action.

## Engage

The goal of this activity is to change the listener so it reports other numbers, and to decide when each one matters. Work in pairs, in the block editor, with paper for notes.

1. Add omega squared to the line about Welch's F. The result has an action `GetOmegaSquared`. Predict its value from the formal summary before running.
2. Add an action to the listener for the normality check, `VisitCompareDistributionToNormal`, which receives a `CompareDistributionToNormalResult`. Its `GetChecks` action gives an array of `NormalityCheck`, each with `GetGroup` and `GetProbability`. Output each section's p-value. Add a `use` line for each new class, as at the top of the listener.
3. Run it. Which section's scores differ from normal? How many students are in that section?

Then discuss:
- Welch's ANOVA doesn't need the spreads to be equal. Does the Brown-Forsythe p-value still matter once you've chosen Welch's test? What would it tell a reader?
- Welch's ANOVA still assumes each group is roughly normal. With only 12 students in the section that failed the check, how worried should you be? What would you report alongside the result?
- The p < .05 cut-off is a convention. Which number in your listener's output would you show a reader who wants to know how big the difference between sections is?

## Wrap up

Welch's ANOVA compares several means while letting each group have its own spread, weighting precise groups more. A listener takes the numbers a program needs from each step of the sequence. Which steps of this sequence would you report in a paper, and which only check the others?

Next: [Comparing Means Across Factors: Factorial Analysis of Variance](../Means/CompareMeansAcrossFactors.md).

## References

1. Welch, B. L. (1951). [On the comparison of several mean values: An alternative approach](https://doi.org/10.1093/biomet/38.3-4.330). *Biometrika, 38*(3–4), 330–336.
2. Games, P. A., & Howell, J. F. (1976). [Pairwise multiple comparison procedures with unequal n's and/or variances: A Monte Carlo study](https://doi.org/10.3102/10769986001002113). *Journal of Educational Statistics, 1*(2), 113–125.
3. Delacre, M., Leys, C., Mora, Y. L., & Lakens, D. (2019). [Taking parametric assumptions seriously: Arguments for the use of Welch's F-test instead of the classical F-test in one-way ANOVA](https://doi.org/10.5334/irsp.198). *International Review of Social Psychology, 32*(1), Article 13.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Means/CompareSeveralMeansUnequalVariancesExample.quorum`, data `StudentChoices/Data/UnevenSpread.csv`. The starting program is its `Run` action without its class; the listener is new for this page.
- **Output:** the quoted sentence is copied from the StudentChoices log ([8/79]). It matches R (`References/Means/CompareSeveralMeansUnequalVariancesExample.txt`: Welch's F = 4.819, df 2 and 45.359, p = 0.01265; Games-Howell adjusted p = .040, .0085, .799). I recomputed F = 4.8194 and df = 45.359 from the CSV with the equations on the page. Weights from the log's SDs (5.68, 9.92, 18.75). No listener output is shown (none is in the log).
- **Library check (listener):**
  - `TestResultListener` at `Statistics/Decisions/TestResultListener.quorum`: `VisitCompareSeveralVariances` `:229`, `VisitCompareSeveralMeansUnequalVariances` `:133`, `VisitCompareMeansPairwiseUnequalVariances` `:245`, `VisitCompareDistributionToNormal` `:221` (Engage).
  - `TestResult:VisitSequence` at `Results/TestResult.quorum:124`, `GetModelSignificance` `:576`, `GetStatistic` `:586`, `GetFormalSummary` `:336`.
  - `CompareSeveralMeansUnequalVariancesResult:GetOmegaSquared` at `Results/Means/CompareSeveralMeansUnequalVariancesResult.quorum:65` (Engage).
  - `ComparePairwiseResult:GetPairs` at `Results/Pairwise/ComparePairwiseResult.quorum:27`; `PairwiseComparison:GetFirst` `PairwiseComparison.quorum:93`, `GetSecond` `:98`, `GetAdjustedProbability` `:128`.
  - `CompareDistributionToNormalResult:GetChecks` at `Results/Checks/CompareDistributionToNormalResult.quorum:57`; `NormalityCheck:GetGroup` `NormalityCheck.quorum:26`, `GetProbability` `:36` (Engage).
  - `CompareSeveralVariancesResult` (Brown-Forsythe) sets its p as the model significance (`TestRunner.quorum:2549`).
  - The sequence order: `TestRunner.quorum:826–867`; Games-Howell is chosen as `CompareMeansPairwiseUnequalVariancesResult` at `TestRunner.quorum:2597–2601`.
  - Other calls: `ModelDesign:GetPreparedTest` `:1540`, `PreparedTest:AssumeEqualVariances` `PreparedTest.quorum:394`, `Run` `:441`. Default stated at `PreparedTest.quorum:27–31`.
- **Listener layout:** one program, with `class Main` holding the starting program and the listener as a second class in the same program (the user's choice, 2026-11-30). Not compiled.
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): all three DOIs resolve, and authors, year, title, journal, volume and issue match. [3]'s "page" in Crossref is 13, its article number.
- **To verify (from memory):** that Games and Howell's paper is a Monte Carlo study recommending their procedure (its title says Monte Carlo); [3]'s conclusion as summarized.
- **Engage answers (from Log [8/79]):**
  1. ω² = .09 (0.0903).
  2–3. Large p = .072, Medium p = .891, Small p = .009: Small, 12 students.
  - Discussion: the Brown-Forsythe p no longer decides the test, but it documents why Welch's was chosen and that the spreads differ, which is itself a finding. With n = 12 the normality check has little power, and Welch's F is fairly robust; report the group means, SDs and sizes, and perhaps the rank-based test as a check. Effect size: ω².
- **Second pass (2026-12-01):** updated stale line numbers.
- **Data table (2026-12-01):** the page now shows UnevenSpread.csv (77 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
