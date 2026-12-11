# Comparing Each Pair of Means Separately, with Unequal Spreads: Pairwise Welch's t-tests

## Overview

Pairwise comparisons test every pair of groups, with a correction for making many comparisons at once. When the groups are spread out differently, a single pooled spread can mislead. This test runs **Welch's t-test for each pair**, using only that pair's two groups, then applies **Bonferroni's correction**. Quorum runs it when told to test each pair separately and not to assume equal variances.

### Goals

- Name the test both ways: comparing each pair of means separately with unequal spreads, and pairwise Welch's t-tests with Bonferroni's correction.
- Explain how each pair's test uses only its own two groups.
- Run the test and read its formal summary.
- Design a study whose data this test would fit.

## Warm up

Three class sections have 12, 25 and 40 students. If you wanted to know whether section size affects scores, what would you need to control besides the size? Could you decide which students go into which section?

### Vocabulary

```csv
Term,Definition
Welch's t-test,"A t-test for two groups that does not assume they are equally spread out."
Pairwise t-tests,"A separate t-test for each pair of groups."
Bonferroni's correction,"Multiplying each p-value by the number of comparisons, stopping at 1."
Independent groups,"Groups made of different people, so no one is measured twice."
Random assignment,"Placing people in groups by chance, so the groups differ only by chance before the study."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
TestEachPairSeparately,test:TestEachPairSeparately(true),"Tests each pair with its own t-test, with Bonferroni's correction."
AssumeEqualVariances,test:AssumeEqualVariances(false),"Tells the test not to assume the groups are equally spread out, so each pair uses Welch's t-test."
```

## Explore

### What the Test Is

The test compares each pair of means separately, with unequal spreads. Its technical name is **pairwise Welch's t-tests with Bonferroni's correction**. It has no single inventor; it joins two older ideas. Each test is Bernard Lewis Welch's 1947 t-test for groups with different variances [1], with degrees of freedom as Franklin Satterthwaite described [2]. The correction is Bonferroni's, which Olive Jean Dunn showed how to use for comparing means in 1961 [3]: multiply each p-value by the number of comparisons. Its fitted neighbor, the Games-Howell test [4], uses the same t and degrees of freedom for each pair but a less strict correction, so it usually gives smaller p-values.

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

Each pair has Welch's degrees of freedom, worked out from its two groups alone. With m comparisons, each p-value becomes min(1, m × p).

### Running It

The data set UnevenSpread is imaginary: three sections of 12, 25 and 40 students (Small, Medium and Large), with a `score` for each. The sections' spreads are very different.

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
test:TestEachPairSeparately(true)
test:AssumeEqualVariances(false)
TestResult result = test:Run()
output result:GetFormalSummary()
```

Its output reports the three pairs:

> Pairwise comparisons with Welch's t-tests with a Bonferroni correction showed that Small and Medium did not differ significantly (difference = 1.65, t(33.70) = 0.64, p = 1.000); Small and Large differed significantly (difference = 10.53, t(49.94) = 3.11, p = .009); and Medium and Large differed significantly (difference = 8.88, t(61.66) = 2.49, p = .046).

Each pair's degrees of freedom, such as 49.94, come from its two groups alone, and each p is multiplied by 3. Each difference is the first group's mean minus the second's, and t has the same sign: the means are Small 75.33, Medium 73.68 and Large 64.79, so Small averaged 75.33 − 73.68 ≈ 1.65 points above Medium. By hand for Medium and Large: the unadjusted p is about .0155, and 3 × .0155 ≈ .046.

## Engage

The goal of this activity is to design a study so that this test is the right one. Work in pairs, on paper. A school wants to know whether small, medium or large sections lead to different final scores. Plan the study:

1. **Who goes where?** The school can place students in sections. Describe how you would do it so that a difference in scores could be blamed on section size. What would go wrong if students chose their own section?
2. **Independence:** Each section has one teacher. Why might students in the same section have similar scores for reasons that aren't about size? What could you change in the design to reduce that problem?
3. **Spreads:** Give one reason the large section's scores might be much more spread out than the small one's. Does that reason point to this test or to one that assumes equal spreads?
4. **Comparisons:** With three sizes there are 3 pairs. How many would there be with five sizes? What happens to the Bonferroni correction, and to your chance of detecting a real difference?
5. **Decide in advance:** Write the one sentence you would record before collecting data, naming the test and the correction.

Then discuss: with only 12 students in the small section, how confident can you be about its spread? What would you change about the section sizes if you could?

## Wrap up

Pairwise Welch's t-tests give each pair its own spread and degrees of freedom, and Bonferroni's correction accounts for the number of pairs. A well-designed study, with students placed at random, is what lets the result say something about the sections themselves. Which parts of a study's design does no test correct for?

Next: [Comparing Each Pair of Related Means Separately: Pairwise Paired t-tests](../Pairwise/CompareRelatedMeansEachPairSeparately.md).

## References

1. Welch, B. L. (1947). [The generalization of "Student's" problem when several different population variances are involved](https://doi.org/10.1093/biomet/34.1-2.28). *Biometrika, 34*(1–2), 28–35.
2. Satterthwaite, F. E. (1946). [An approximate distribution of estimates of variance components](https://doi.org/10.2307/3002019). *Biometrics Bulletin, 2*(6), 110–114.
3. Dunn, O. J. (1961). [Multiple comparisons among means](https://doi.org/10.1080/01621459.1961.10482090). *Journal of the American Statistical Association, 56*(293), 52–64.
4. Games, P. A., & Howell, J. F. (1976). [Pairwise multiple comparison procedures with unequal n's and/or variances: A Monte Carlo study](https://doi.org/10.3102/10769986001002113). *Journal of Educational Statistics, 1*(2), 113–125.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Pairwise/CompareMeansEachPairSeparatelyUnequalVariancesExample.quorum`, data `StudentChoices/Data/UnevenSpread.csv`. The page's code is that example's `Run` action without its class, with `return test:Run()` split into two lines.
- **Output:** the quoted sentence is copied from the StudentChoices log ([55/79]), re-checked against the log regenerated 2026-11-30 20:39: each pair now has its difference, and Small–Medium's t is +0.64 (both fixed 2026-11-30). The page's text no longer tells students to distrust the sign. It matches R's reference (`References/Pairwise/CompareMeansEachPairSeparatelyUnequalVariancesExample.txt`, pairwise Welch t-tests): |t| = 2.490, 3.110, 0.641; df = 61.66, 49.94, 33.70; Bonferroni p = .0464, .0093, 1. The hand calculation uses R's unadjusted p (0.015466).
- **Sign of t and missing differences:** fixed 2026-11-30. The signs now follow the pair order and agree with the Games-Howell run ([54/79]); the differences (1.65, 10.53, 8.88) match the CSV means.
- **Library check:**
  - `ModelDesign:AddCategoricalInput` `Statistics/Decisions/ModelDesign.quorum:428`, `AddNumericalOutput` `:238`, `GetPairwiseTest` `:1645`.
  - `PreparedTest:TestEachPairSeparately` `Statistics/Decisions/PreparedTest.quorum:209`, `AssumeEqualVariances` `:394`, `Run` `:441`.
  - `TestResult:GetFormalSummary` `Results/TestResult.quorum:336`.
  - Result class `Results/Pairwise/CompareMeansEachPairSeparatelyUnequalVariancesResult.quorum`: report name "Welch's t-tests" (`:60`).
- **The comparison with Games-Howell** ("usually gives smaller p-values"): on this data, Games-Howell p = .799, .009, .040 ([54/79]) vs Bonferroni 1.000, .009, .046. The word "usually" is a general statement about Bonferroni being conservative relative to studentized-range methods for all pairs, not a cited result.
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): all four DOIs resolve, and the authors, year, title, journal, volume and issue match. Crossref gives only the first page for [2]; its last page (114) is from memory.
- **To verify (written from memory):** nothing beyond the reference pages above.
- **Engage answers:**
  1. Randomly assign students to sections (for example, by drawing names), ideally stratified by prior achievement. If students chose, stronger or more motivated students might pick small sections, so size and student would be confounded.
  2. Students share a teacher, a time of day and each other, so their scores are not fully independent; one teacher per size confounds teacher with size. Use several sections of each size with different teachers, or rotate teachers; a multilevel analysis would be the full answer (beyond this page).
  3. Larger sections mix more kinds of students, or a teacher can give less individual help, so some fall behind while others don't. That points to a test that doesn't assume equal spreads, like this one (decided in advance).
  4. Five sizes: 5 × 4 / 2 = 10 pairs. Each p is multiplied by 10, so each test is harder to pass and real but small differences are more likely to be missed.
  5. For example: "We will compare all pairs of section sizes with Welch's t-tests and a Bonferroni correction for three comparisons."
  - Discussion: 12 students give an imprecise SD; more balanced and larger sections would help.
- **Second pass (2026-12-01):** removed the goal's "a sign that needs care", left over from before the sign fix ([55/79] now prints t with the sign of the difference). Updated stale line numbers.
- **Data table (2026-12-01):** the page now shows UnevenSpread.csv (77 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
- **Options renamed (2026-12-01):** `UseStrictUnfittedApproach` became `TestEachPairSeparately`; the overview, code and code table now use the new name, and the overview says "test" and "test each pair separately" rather than "approach".
