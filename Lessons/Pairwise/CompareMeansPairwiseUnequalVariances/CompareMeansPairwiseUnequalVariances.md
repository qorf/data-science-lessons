# Comparing Pairs of Means with Unequal Spreads: the Games-Howell Test

## Overview

Pairwise comparisons test every pair of groups, with a correction for making many comparisons at once. Tukey's honestly significant difference (HSD) test, Quorum's default, uses one spread for all the groups. When the groups are spread out very differently, especially when they are also different sizes, that can mislead. The **Games-Howell test** gives each pair its own spread, and Quorum runs it when told not to assume equal variances.

### Goals

- Name the test both ways: comparing pairs of means with unequal spreads, and the Games-Howell test.
- Explain why a single pooled spread can mislead when groups differ in spread and size.
- Run the test with `AssumeEqualVariances(false)`, and read its formal summary.
- Argue for the Games-Howell test or Tukey's HSD for a given data set.

## Warm up

A small section of 12 students has scores close together. A large section of 40 students has scores all over the place. If you averaged the two spreads into one, which section would it describe well, and which badly?

### Vocabulary

```csv
Term,Definition
Variance,"The square of the standard deviation: how spread out values are."
Equal variances,"The assumption that every group is equally spread out."
Pooled standard deviation,"One spread for all groups, combined from each group's spread."
Welch's degrees of freedom,"Degrees of freedom worked out from each group's own spread and size, often not a whole number."
Adjusted p-value,"A p-value corrected for the number of comparisons, so it can be judged against .05 as usual."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
GetPairwiseTest,PreparedTest test = design:GetPairwiseTest(frame),"Makes a test that compares every pair of groups, ready to run."
AssumeEqualVariances,test:AssumeEqualVariances(false),"Tells the test not to assume the groups are equally spread out."
Run,TestResult result = test:Run(),"Runs the pairwise comparisons and returns the result."
```

## Explore

### What the Test Is

The test compares pairs of means with unequal spreads. Its technical name is the **Games-Howell test**. It keeps the idea of Tukey's HSD [1], judging every pair against the studentized range so the chance of any false alarm across all pairs stays near .05. But like Welch's t-test [2], it gives each pair a standard error from those two groups' own variances, with degrees of freedom to match. Paul Games and John Howell proposed it in 1976, after simulating many data sets with unequal sizes and spreads [3]. In their simulations it kept false alarms close to the promised rate in most conditions, and somewhat above it when groups were very small [3].

### The Equations

For groups i and j, with means x̄ᵢ and x̄ⱼ, variances sᵢ² and sⱼ², and sizes nᵢ and nⱼ:

<math display="block">
  <mi>t</mi><mo>=</mo>
  <mfrac>
    <mrow><msub><mover><mi>x</mi><mo>¯</mo></mover><mi>i</mi></msub><mo>−</mo><msub><mover><mi>x</mi><mo>¯</mo></mover><mi>j</mi></msub></mrow>
    <msqrt>
      <mfrac><msubsup><mi>s</mi><mi>i</mi><mn>2</mn></msubsup><msub><mi>n</mi><mi>i</mi></msub></mfrac>
      <mo>+</mo>
      <mfrac><msubsup><mi>s</mi><mi>j</mi><mn>2</mn></msubsup><msub><mi>n</mi><mi>j</mi></msub></mfrac>
    </msqrt>
  </mfrac>
</math>

This is Welch's t for the pair, with Welch's degrees of freedom. The p-value then comes from the studentized range for k groups at those degrees of freedom, using q = √2 × t, as in Tukey's HSD.

### Running It

The data set UnevenSpread is imaginary: three sections of 12, 25 and 40 students (Small, Medium and Large), with a `score` for each. The sections' spreads are very different. The code asks for the pairwise comparisons without assuming equal variances.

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
PreparedTest test = design:GetPairwiseTest(frame)
test:AssumeEqualVariances(false)
TestResult result = test:Run()
output result:GetFormalSummary()
```

Its output reports the three pairs:

> Pairwise comparisons with the Games-Howell test showed that Small and Medium did not differ significantly (difference = 1.65, t(33.70) = 0.64, p = .799); Small and Large differed significantly (difference = 10.53, t(49.94) = 3.11, p = .009); and Medium and Large differed significantly (difference = 8.88, t(61.66) = 2.49, p = .040).

Each pair has its own degrees of freedom, such as 49.94, because each uses only its two groups' spreads. Each p is already adjusted for the three comparisons. By hand for Small and Large: the standard deviations are 5.68 and 18.75, so the standard error is √(5.68²/12 + 18.75²/40) ≈ 3.39 and t ≈ 10.53 / 3.39 ≈ 3.11.

## Engage

The goal of this activity is to argue for one test over its neighbor. Work in pairs, on paper or with index cards. Here is Quorum's output for the same data with Tukey's HSD, which pools one spread for all three sections:

> Pairwise comparisons with Tukey's HSD showed that Small and Medium did not differ significantly (difference = 1.65, t(74) = 0.32, p = .947); Small and Large did not differ significantly (difference = 10.53, t(74) = 2.15, p = .087); and Medium and Large did not differ significantly (difference = 8.88, t(74) = 2.34, p = .057).

1. Write the three pairs on cards, with both tests' p-values. Which pairs change their answer?
2. The differences are identical in both outputs. What, then, makes Small and Large's t fall from 3.11 to 2.15 under Tukey's HSD? Use the section sizes and spreads in your answer.
3. One partner argues for Tukey's HSD and the other for Games-Howell. Each gets two sentences. Then switch sides.
4. Together, decide which test you'd report for this study, and write one sentence a reader could check that justifies the choice.

Then discuss: the choice of test changed the conclusion. Why should that choice rest on the data's design and spreads, and be made before examining which test gives the smaller p-value?

## Wrap up

The Games-Howell test compares every pair of means without assuming equal spreads, giving each pair its own standard error and degrees of freedom. Quorum runs it when `AssumeEqualVariances(false)` is set. When the spreads are close and the groups the same size, what would you expect the two tests to say?

Next: [Comparing Each Pair of Means Separately: Pairwise t-tests](../Pairwise/CompareMeansEachPairSeparately.md).

## References

1. Tukey, J. W. (1994). The problem of multiple comparisons. In H. I. Braun (Ed.), *The collected works of John W. Tukey: Vol. 8. Multiple comparisons, 1948–1983*. Chapman & Hall. (Manuscript written 1953.)
2. Welch, B. L. (1947). [The generalization of "Student's" problem when several different population variances are involved](https://doi.org/10.1093/biomet/34.1-2.28). *Biometrika, 34*(1–2), 28–35.
3. Games, P. A., & Howell, J. F. (1976). [Pairwise multiple comparison procedures with unequal n's and/or variances: A Monte Carlo study](https://doi.org/10.3102/10769986001002113). *Journal of Educational Statistics, 1*(2), 113–125.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Pairwise/CompareMeansPairwiseUnequalVariancesExample.quorum`, data `StudentChoices/Data/UnevenSpread.csv` (Data README row: 77 rows, sections of 12, 25 and 40, spreads 4, 10 and 20; a boundary data set with unequal variances and sizes). The page's code is that example's `Run` action without its class, with `return test:Run()` split into two lines.
- **Output:** the Running It sentence is copied from the StudentChoices log ([54/79]). It matches R's reference (`References/Pairwise/CompareMeansPairwiseUnequalVariancesExample.txt`, Games-Howell): differences 8.8835, 10.5325, 1.649; adjusted p = .0404, .0085, .7988. The Welch degrees of freedom (33.70, 49.94, 61.66) match R's pairwise Welch t-tests in `References/Pairwise/CompareMeansEachPairSeparatelyUnequalVariancesExample.txt`.
- **The Engage output** (Tukey's HSD on UnevenSpread) is copied from the StudentChoices log [9/79] (`CompareSeveralMeansIgnoringSpreadExample`), where Tukey's HSD runs after the classic ANOVA. The pairwise sentence there should be the same as a standalone `GetPairwiseTest` run with no options, but that standalone run is not in the Log. **To verify** if students run it.
- **Hand calculation** from the CSV: Small M = 75.325, SD = 5.678, n = 12; Medium M = 73.676, SD = 9.920, n = 25; Large M = 64.793, SD = 18.748, n = 40. SE = √(2.687 + 8.787) = 3.387; t = 3.110.
- **Library check:**
  - `ModelDesign:AddCategoricalInput` `Statistics/Decisions/ModelDesign.quorum:428`, `AddNumericalOutput` `:238`, `GetPairwiseTest` `:1645`.
  - `PreparedTest:AssumeEqualVariances` `Statistics/Decisions/PreparedTest.quorum:394`, `Run` `:441`.
  - `TestResult:GetFormalSummary` `Results/TestResult.quorum:336`.
  - Result class `Results/Pairwise/CompareMeansPairwiseUnequalVariancesResult.quorum`: report name "the Games-Howell test" (`:58`); its comment says the default correction (`CorrectForEveryPair`) with `AssumeEqualVariances(false)` leads here.
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): [2] and [3] resolve, and the authors, year, title, journal, volume and issue match. [1] is a book with no link (details from memory, as on the Tukey page).
- **To verify (written from memory):** the summary of Games and Howell's simulation results (close to the nominal rate generally, somewhat liberal with very small groups); the first names Paul and John.
- **Engage answers:**
  1. Small–Large (.009 vs .087) and Medium–Large (.040 vs .057) change from "differed" to "did not differ"; Small–Medium does not differ in either.
  2. Tukey's HSD pools one spread (MSE 221.95, from [9/79]), dominated by the large, widely spread Large section; for Small vs Large its standard error is √(221.95 × (1/12 + 1/40)) ≈ 4.91 instead of 3.39. The pooled spread overstates the Small section's variability.
  3. For Tukey: more degrees of freedom, the standard default. For Games-Howell: the spreads differ by a factor of about 3 and the sizes are unequal, the case it was designed for.
  4. Games-Howell; for example, "The sections' standard deviations ranged from 5.68 to 18.75 with unequal sizes (12, 25, 40), so equal variances were not assumed." (The ANOVA page's Brown-Forsythe check, Levene's test around the median, [8/79], gives p < .001.)
- **Second pass (2026-12-01):** [1] was Tukey (1949), which predates the HSD; it is now the 1953 manuscript in the Collected Works, the same reference the Tukey page uses. Fixed the Levene/Brown-Forsythe note. Updated stale line numbers.
- **Data table (2026-12-01):** the page now shows UnevenSpread.csv (77 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
- **Options renamed (2026-12-01):** the page's code uses only `AssumeEqualVariances(false)`, which still selects Games-Howell for means, so only the review notes changed: the result comment's correction is now named `CorrectForEveryPair`, and the line numbers are current.
