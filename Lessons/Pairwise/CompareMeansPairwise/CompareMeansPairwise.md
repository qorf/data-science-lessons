# Comparing Pairs of Means: Tukey's HSD

## Overview

An analysis of variance (ANOVA) can say that several groups' averages are not all the same, but not which ones differ. **Pairwise comparisons** answer that: they compare every pair of groups, with a correction for making many comparisons at once. Unless told otherwise, Quorum compares pairs of means with **Tukey's honestly significant difference (HSD) test**, which assumes the groups are equally spread out.

### Goals

- Name the test both ways: comparing pairs of means, and Tukey's honestly significant difference (HSD) test.
- Explain why testing many pairs needs a correction.
- Run the comparisons on a data set with a model design, and read the formal summary pair by pair.
- Decide what the output tells a reader, and what it leaves out.

## Warm up

A school tries four teaching methods. Four groups make six pairs. If each pair is tested on its own at the usual .05 level, how likely is at least one false alarm somewhere among the six? What could you do about it?

### Vocabulary

```csv
Term,Definition
Pairwise comparison,"A test of one pair of groups, done for every pair."
Multiple comparisons,"Running many tests at once, which makes at least one false alarm more likely."
Family-wise error rate,"The chance of at least one false alarm among all the comparisons together."
Adjusted p-value,"A p-value corrected for the number of comparisons, so it can be judged against .05 as usual."
Studentized range,"The gap between the largest and smallest of several means, divided by their standard error."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
GetPairwiseTest,PreparedTest test = design:GetPairwiseTest(frame),"Makes a test that compares every pair of groups, ready to run."
Run,TestResult result = test:Run(),"Runs the pairwise comparisons that fit the design and the data, and returns the result."
GetFormalSummary,output result:GetFormalSummary(),"Gives the comparisons as a write-up in the style of the American Psychological Association (APA)."
```

## Explore

### What the Test Is

The test compares pairs of means. Its technical name is **Tukey's honestly significant difference (HSD) test**. With k groups there are k(k − 1)/2 pairs, and each test run at .05 adds its own chance of a false alarm. John Tukey worked on comparing individual means after an ANOVA from 1949 [1], and set out the HSD test in a 1953 manuscript that circulated for decades before it was published [2]. Instead of a separate cut-off for each pair, it judges every pair against the **studentized range**: how far apart the largest and smallest means would be by chance alone. That keeps the chance of any false alarm, across all pairs together, at .05. Clyde Kramer extended it to groups of unequal sizes in 1956 [3], so the version for unequal sizes is often called Tukey-Kramer.

### The Equations

For groups i and j, with means x̄ᵢ and x̄ⱼ and sizes nᵢ and nⱼ, and the ANOVA's mean squared error (MSE) (the variance within groups, pooled across all of them):

<math display="block">
  <mi>q</mi><mo>=</mo>
  <mfrac>
    <mrow><msub><mover><mi>x</mi><mo>¯</mo></mover><mi>i</mi></msub><mo>−</mo><msub><mover><mi>x</mi><mo>¯</mo></mover><mi>j</mi></msub></mrow>
    <msqrt>
      <mfrac><mi>MSE</mi><mn>2</mn></mfrac>
      <mo>(</mo>
      <mfrac><mn>1</mn><msub><mi>n</mi><mi>i</mi></msub></mfrac>
      <mo>+</mo>
      <mfrac><mn>1</mn><msub><mi>n</mi><mi>j</mi></msub></mfrac>
      <mo>)</mo>
    </msqrt>
  </mfrac>
</math>

The p-value for q comes from the studentized range distribution for k groups and N − k degrees of freedom, where N is the number of people. Quorum's output reports the same comparison as t = q / √2, the difference divided by its ordinary standard error.

### Running It

The data set TeachingMethods is imaginary: 80 students, 20 taught by each of four methods (Lecture, Discussion, Project and Online), with a `score` for each. The code below asks for the pairwise comparisons directly.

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

> **Block editor:** starting program:

```quorum
use Libraries.Compute.Statistics.DataFrame
use Libraries.Compute.Statistics.Decisions.ModelDesign
use Libraries.Compute.Statistics.Decisions.PreparedTest
use Libraries.Compute.Statistics.Decisions.Results.TestResult

DataFrame frame
frame:Load("TeachingMethods.csv")
ModelDesign design
design:AddCategoricalInput("method")
design:AddNumericalOutput("score")
PreparedTest test = design:GetPairwiseTest(frame)
TestResult result = test:Run()
output result:GetFormalSummary()
```

Its output reports each of the six pairs in turn:

> Pairwise comparisons with Tukey's HSD showed that Lecture and Discussion differed significantly (difference = -7.45, t(76) = -2.84, p = .029); Lecture and Project differed significantly (difference = -9.41, t(76) = -3.59, p = .003); Lecture and Online did not differ significantly (difference = 1.77, t(76) = 0.67, p = .907); Discussion and Project did not differ significantly (difference = -1.97, t(76) = -0.75, p = .877); Discussion and Online differed significantly (difference = 9.22, t(76) = 3.51, p = .004); and Project and Online differed significantly (difference = 11.18, t(76) = 4.26, p < .001).

Each difference is the first group's mean minus the second's, so Lecture averaged 7.45 points below Discussion. The 76 is N − k = 80 − 4, and each p is already adjusted for the six comparisons. By hand: the means are 70.35 and 77.80, MSE is 68.93, so the standard error is √(68.93 × 2/20) ≈ 2.63 and t ≈ −7.45 / 2.63 ≈ −2.84.

## Engage

The goal of this activity is to read pairwise output critically. Work in pairs, on paper or with index cards. Use the full formal summary from Running It (all six pairs):

1. Write each pair on a card and sort the cards into "differed" and "did not differ". Then put the four methods in order by mean. Do the "differed" cards agree with that order?
2. This run asked only for the pairwise comparisons. Which checks of the data, such as whether each group is roughly normal or whether the spreads are similar, appear in the output? What would you want checked before trusting Tukey's HSD?
3. Lecture and Discussion have p = .029. Is that a large difference in practice? What number, missing here, would help a reader judge its size?
4. The output says "significantly" when p < .05. That cut-off is a convention. Would your conclusions change at .01?
5. The students in this imaginary study could have been assigned to methods at random, or could have chosen their method. Which would let you say a method caused higher scores?

Then discuss: the comparisons say which pairs differ, but not by how much they might differ in the wider population. What would a confidence interval for each difference add?

## Wrap up

Tukey's HSD compares every pair of means while keeping the chance of any false alarm, across all pairs, at .05. Quorum uses it by default for pairs of means when the groups' spreads are treated as equal. Why is running six ordinary t-tests at .05 not the same thing?

Next: [Comparing Chosen Pairs of Means: Estimated Marginal Means](../Pairwise/CompareMeansForChosenPairs.md).

## References

1. Tukey, J. W. (1949). [Comparing individual means in the analysis of variance](https://doi.org/10.2307/3001913). *Biometrics, 5*(2), 99–114.
2. Tukey, J. W. (1994). The problem of multiple comparisons. In H. I. Braun (Ed.), *The collected works of John W. Tukey: Vol. 8. Multiple comparisons, 1948–1983*. Chapman & Hall. (Manuscript written 1953.)
3. Kramer, C. Y. (1956). [Extension of multiple range tests to group means with unequal numbers of replications](https://doi.org/10.2307/3001469). *Biometrics, 12*(3), 307–310.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Pairwise/CompareMeansPairwiseExample.quorum`, data `StudentChoices/Data/TeachingMethods.csv` (Data README row: 80 rows, four methods, 20 each). The page's code is that example's `Run` action without its class, with `return test:Run()` split into `TestResult result = test:Run()` and `output result:GetFormalSummary()`.
- **Output:** the quoted sentence (all six pairs) is copied from the StudentChoices log ([51/79]), re-checked against the log regenerated 2026-11-30 20:39 (unchanged). It used to stop after three pairs with "…", which kept it from matching the log word for word; it is now quoted whole. It matches R's reference (`References/Pairwise/CompareMeansPairwiseExample.txt`, `TukeyHSD`): adjusted p = .0291, .0033, .9066, .8771, .0041, .00033. R prints the difference the other way round (second minus first); the sizes agree. R's `TukeyHSD` does not print t; the t values match the strict page's R reference (emmeans t = 2.838, 3.586, …), which uses the same standard error.
- **Hand calculation** from the CSV: means Lecture 70.35, Discussion 77.80, Project 79.765, Online 68.58 (SD 10.13, 7.51, 9.08, 5.87); pooled MSE 68.932; SE 2.6255; t = −2.838.
- **The output's "t":** the formal summary reports t(76), not Tukey's q; q = |t|·√2 (here 4.01). This is how the library labels it (`GetStatisticSymbol` returns "t"); the page explains it in one sentence.
- **Library check:**
  - `ModelDesign:AddCategoricalInput` `Statistics/Decisions/ModelDesign.quorum:428`, `AddNumericalOutput` `:238`, `GetPairwiseTest` `:1645`.
  - `PreparedTest:Run` `Statistics/Decisions/PreparedTest.quorum:441`.
  - `TestResult:GetFormalSummary` `Results/TestResult.quorum:336`.
  - Result class `Results/Pairwise/CompareMeansPairwiseResult.quorum`: report name "Tukey's HSD" (`:58`), statistic symbol "t" (`:53`); its comment says the default correction (`CorrectForEveryPair`) with equal variances leads here. The sentence is built by `ComparePairwiseResult:ReportTest` (`Results/Pairwise/ComparePairwiseResult.quorum:68`).
- **No checks in the output:** a run made with `GetPairwiseTest` alone reports only the pairwise sentence (Log [51/79] has no normality or variance checks). The checks appear when the pairwise comparisons follow an ANOVA (`CompareSeveralMeans` page). Engage item 2 relies on this.
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): [1] and [3] resolve, and the authors, year, title, journal, volume and issue match. Crossref gives only first pages; the last pages (114, 310) are from memory. [2] has no DOI or link I could check: the book's editor (Braun), volume number, title and publisher are from memory.
- **To verify (written from memory):** that the HSD test was set out in Tukey's 1953 unpublished manuscript, published in 1994 in the Collected Works vol. 8; that Kramer's 1956 extension is why it is called Tukey-Kramer.
- **Engage answers:**
  1. Differed: Lecture–Discussion, Lecture–Project, Discussion–Online, Project–Online. Did not: Lecture–Online, Discussion–Project. Order by mean: Project 79.77, Discussion 77.80, Lecture 70.35, Online 68.58; the methods form two clusters (Project and Discussion high; Lecture and Online low), and every cross-cluster pair differs. Yes, they agree.
  2. None appear. Normality within groups and similar spreads (Tukey assumes equal variances); independence of students. The SDs range from 5.87 to 10.13, which is worth a look; the `CompareSeveralMeans` page runs the checks.
  3. An effect size (such as Cohen's d, about 7.45 / 8.30 ≈ 0.9) or a confidence interval for the difference.
  4. At .01, only Lecture–Project (.003), Discussion–Online (.004) and Project–Online (< .001) remain; Lecture–Discussion (.029) would not.
  5. Random assignment. If students chose, motivation or prior skill could explain the differences.
- **Second pass (2026-12-01):** updated stale line numbers.
- **Data table (2026-12-01):** the page now shows TeachingMethods.csv (80 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
- **Options renamed (2026-12-01):** the page's code sets no option, so only the review notes changed: the result class's comment now names the default `CorrectForEveryPair` (the old lenient fitted name is gone), and `Run`'s line number is current.
