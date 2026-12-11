# Comparing Several Ranked Means: the Kruskal-Wallis Test

## Overview

A **Kruskal-Wallis test** asks whether values in three or more groups tend to rank differently. Like the Mann-Whitney U test, it puts every value in one order and compares the groups' ranks. Quorum runs it when a design has a ranked output and one categorical input with three or more groups, or a numerical output when the test is set to compare ranks. Afterward, Quorum compares each pair of groups with **Nemenyi's test**.

### Goals

- Name the test both ways: comparing several ranked means, and the Kruskal-Wallis H test, followed by Nemenyi's test.
- Read H as how far the groups' average ranks spread apart.
- Run the test and its pairwise comparisons, and read the formal summary.
- Write a listener that picks out the numbers you need from each step.

## Warm up

Patients at three clinics rate their visit from 1 to 5. If one clinic is better, how would you expect its patients' ratings to sit when everyone's ratings are put in one line? And if the overall test says the clinics differ, what question would you ask next?

### Vocabulary

```csv
Term,Definition
Mean rank,"The average of a group's ranks when all the values are ranked together."
Tie,"Two or more equal values; each gets the average of the ranks they share."
H statistic,"A measure of how far the groups' mean ranks are from each other, compared with chance."
Pairwise comparison,"A test of one pair of groups, run after an overall test, with p-values adjusted because many pairs are tested."
Listener,"An object whose actions are called with each result in a test's sequence."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
TestResultListener,class RankReport is TestResultListener,"Makes a class that can receive each result in a test's sequence."
VisitCompareSeveralRankedMeans,action VisitCompareSeveralRankedMeans(CompareSeveralRankedMeansResult result),"Is called with the Kruskal-Wallis result; override it to use the result's numbers."
VisitCompareRankedMeansPairwise,action VisitCompareRankedMeansPairwise(CompareRankedMeansPairwiseResult result),"Is called with Nemenyi's pairwise result."
VisitSequence,result:VisitSequence(report),"Sends each result in the sequence, in the order it ran, to the listener."
GetPairs,Array<PairwiseComparison> pairs = result:GetPairs(),"Returns each pair of groups compared, with its numbers."
```

## Explore

### What the Test Is

The test compares several groups by ranks. Its technical name is the **Kruskal-Wallis H test**, or the Kruskal-Wallis one-way analysis of variance (ANOVA) by ranks. William Kruskal and W. Allen Wallis published it in 1952, extending the two-group rank-sum test to any number of groups [1]. A significant H says only that some groups differ. To find which ones, Quorum runs **Nemenyi's test**, which Peter Nemenyi described in 1963 [2]; it compares each pair of groups' mean ranks while keeping the chance of any false alarm across all the pairs near 5%.

### The Equations

Rank all N values together. For each group i, with nᵢ values and rank sum Rᵢ:

<math display="block">
  <mi>H</mi><mo>=</mo>
  <mfrac><mn>12</mn><mrow><mi>N</mi><mo>(</mo><mi>N</mi><mo>+</mo><mn>1</mn><mo>)</mo></mrow></mfrac>
  <munder><mo>∑</mo><mi>i</mi></munder>
  <mfrac><msubsup><mi>R</mi><mi>i</mi><mn>2</mn></msubsup><msub><mi>n</mi><mi>i</mi></msub></mfrac>
  <mo>−</mo><mn>3</mn><mo>(</mo><mi>N</mi><mo>+</mo><mn>1</mn><mo>)</mo>
</math>

If every group's mean rank were the same, H would be 0. H is compared with a chi-squared distribution with one fewer degrees of freedom than the number of groups. With many ties, as in ratings from 1 to 5, Quorum divides H by a tie correction, which makes it larger. The effect size is epsilon squared:

<math display="block">
  <msup><mi>ε</mi><mn>2</mn></msup><mo>=</mo><mfrac><mi>H</mi><mrow><mi>N</mi><mo>−</mo><mn>1</mn></mrow></mfrac>
</math>

### Running It

The data set SatisfactionRatings is imaginary: 90 patients, 30 at each of three clinics, rate their visit from 1 to 5. The rating is ranked, so the design says so and no option is needed.

<details>
<summary>The data: SatisfactionRatings.csv, 90 rows, columns patient, clinic, rating and returns</summary>
<div role="region" aria-label="SatisfactionRatings data table" tabindex="0" style="max-height: 20em; overflow: auto;">
<table>
<caption>SatisfactionRatings.csv (imaginary): 90 rows</caption>
<thead><tr><th scope="col">patient</th><th scope="col">clinic</th><th scope="col">rating</th><th scope="col">returns</th></tr></thead>
<tbody>
<tr><td>C01</td><td>North</td><td>5</td><td>3</td></tr>
<tr><td>C02</td><td>North</td><td>3</td><td>4</td></tr>
<tr><td>C03</td><td>North</td><td>4</td><td>2</td></tr>
<tr><td>C04</td><td>North</td><td>5</td><td>4</td></tr>
<tr><td>C05</td><td>North</td><td>4</td><td>4</td></tr>
<tr><td>C06</td><td>North</td><td>4</td><td>6</td></tr>
<tr><td>C07</td><td>North</td><td>4</td><td>5</td></tr>
<tr><td>C08</td><td>North</td><td>3</td><td>2</td></tr>
<tr><td>C09</td><td>North</td><td>4</td><td>5</td></tr>
<tr><td>C10</td><td>North</td><td>4</td><td>3</td></tr>
<tr><td>C11</td><td>North</td><td>3</td><td>2</td></tr>
<tr><td>C12</td><td>North</td><td>2</td><td>1</td></tr>
<tr><td>C13</td><td>North</td><td>4</td><td>5</td></tr>
<tr><td>C14</td><td>North</td><td>2</td><td>2</td></tr>
<tr><td>C15</td><td>North</td><td>4</td><td>5</td></tr>
<tr><td>C16</td><td>North</td><td>3</td><td>3</td></tr>
<tr><td>C17</td><td>North</td><td>5</td><td>3</td></tr>
<tr><td>C18</td><td>North</td><td>3</td><td>1</td></tr>
<tr><td>C19</td><td>North</td><td>5</td><td>4</td></tr>
<tr><td>C20</td><td>North</td><td>5</td><td>6</td></tr>
<tr><td>C21</td><td>North</td><td>2</td><td>3</td></tr>
<tr><td>C22</td><td>North</td><td>5</td><td>5</td></tr>
<tr><td>C23</td><td>North</td><td>4</td><td>4</td></tr>
<tr><td>C24</td><td>North</td><td>5</td><td>5</td></tr>
<tr><td>C25</td><td>North</td><td>3</td><td>3</td></tr>
<tr><td>C26</td><td>North</td><td>3</td><td>1</td></tr>
<tr><td>C27</td><td>North</td><td>3</td><td>4</td></tr>
<tr><td>C28</td><td>North</td><td>3</td><td>1</td></tr>
<tr><td>C29</td><td>North</td><td>4</td><td>2</td></tr>
<tr><td>C30</td><td>North</td><td>3</td><td>2</td></tr>
<tr><td>C31</td><td>East</td><td>1</td><td>0</td></tr>
<tr><td>C32</td><td>East</td><td>1</td><td>0</td></tr>
<tr><td>C33</td><td>East</td><td>2</td><td>3</td></tr>
<tr><td>C34</td><td>East</td><td>3</td><td>4</td></tr>
<tr><td>C35</td><td>East</td><td>2</td><td>2</td></tr>
<tr><td>C36</td><td>East</td><td>2</td><td>1</td></tr>
<tr><td>C37</td><td>East</td><td>2</td><td>2</td></tr>
<tr><td>C38</td><td>East</td><td>2</td><td>3</td></tr>
<tr><td>C39</td><td>East</td><td>1</td><td>0</td></tr>
<tr><td>C40</td><td>East</td><td>4</td><td>2</td></tr>
<tr><td>C41</td><td>East</td><td>5</td><td>1</td></tr>
<tr><td>C42</td><td>East</td><td>3</td><td>1</td></tr>
<tr><td>C43</td><td>East</td><td>5</td><td>4</td></tr>
<tr><td>C44</td><td>East</td><td>2</td><td>0</td></tr>
<tr><td>C45</td><td>East</td><td>3</td><td>1</td></tr>
<tr><td>C46</td><td>East</td><td>3</td><td>3</td></tr>
<tr><td>C47</td><td>East</td><td>1</td><td>0</td></tr>
<tr><td>C48</td><td>East</td><td>4</td><td>4</td></tr>
<tr><td>C49</td><td>East</td><td>3</td><td>3</td></tr>
<tr><td>C50</td><td>East</td><td>3</td><td>2</td></tr>
<tr><td>C51</td><td>East</td><td>3</td><td>5</td></tr>
<tr><td>C52</td><td>East</td><td>3</td><td>1</td></tr>
<tr><td>C53</td><td>East</td><td>5</td><td>4</td></tr>
<tr><td>C54</td><td>East</td><td>3</td><td>4</td></tr>
<tr><td>C55</td><td>East</td><td>1</td><td>2</td></tr>
<tr><td>C56</td><td>East</td><td>3</td><td>3</td></tr>
<tr><td>C57</td><td>East</td><td>3</td><td>2</td></tr>
<tr><td>C58</td><td>East</td><td>3</td><td>1</td></tr>
<tr><td>C59</td><td>East</td><td>2</td><td>1</td></tr>
<tr><td>C60</td><td>East</td><td>2</td><td>2</td></tr>
<tr><td>C61</td><td>West</td><td>1</td><td>2</td></tr>
<tr><td>C62</td><td>West</td><td>1</td><td>2</td></tr>
<tr><td>C63</td><td>West</td><td>3</td><td>1</td></tr>
<tr><td>C64</td><td>West</td><td>3</td><td>1</td></tr>
<tr><td>C65</td><td>West</td><td>4</td><td>3</td></tr>
<tr><td>C66</td><td>West</td><td>5</td><td>4</td></tr>
<tr><td>C67</td><td>West</td><td>2</td><td>2</td></tr>
<tr><td>C68</td><td>West</td><td>2</td><td>2</td></tr>
<tr><td>C69</td><td>West</td><td>3</td><td>4</td></tr>
<tr><td>C70</td><td>West</td><td>5</td><td>5</td></tr>
<tr><td>C71</td><td>West</td><td>3</td><td>1</td></tr>
<tr><td>C72</td><td>West</td><td>3</td><td>2</td></tr>
<tr><td>C73</td><td>West</td><td>4</td><td>2</td></tr>
<tr><td>C74</td><td>West</td><td>4</td><td>4</td></tr>
<tr><td>C75</td><td>West</td><td>1</td><td>1</td></tr>
<tr><td>C76</td><td>West</td><td>3</td><td>3</td></tr>
<tr><td>C77</td><td>West</td><td>3</td><td>2</td></tr>
<tr><td>C78</td><td>West</td><td>3</td><td>1</td></tr>
<tr><td>C79</td><td>West</td><td>1</td><td>1</td></tr>
<tr><td>C80</td><td>West</td><td>2</td><td>0</td></tr>
<tr><td>C81</td><td>West</td><td>5</td><td>5</td></tr>
<tr><td>C82</td><td>West</td><td>5</td><td>6</td></tr>
<tr><td>C83</td><td>West</td><td>3</td><td>2</td></tr>
<tr><td>C84</td><td>West</td><td>1</td><td>0</td></tr>
<tr><td>C85</td><td>West</td><td>1</td><td>0</td></tr>
<tr><td>C86</td><td>West</td><td>3</td><td>4</td></tr>
<tr><td>C87</td><td>West</td><td>1</td><td>0</td></tr>
<tr><td>C88</td><td>West</td><td>3</td><td>3</td></tr>
<tr><td>C89</td><td>West</td><td>4</td><td>5</td></tr>
<tr><td>C90</td><td>West</td><td>4</td><td>2</td></tr>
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
frame:Load("SatisfactionRatings.csv")
ModelDesign design
design:AddCategoricalInput("clinic")
design:AddRankedOutput("rating")
TestResult result = design:Run(frame)
output result:GetFormalSummary()
```

Its output reports each clinic's median and interquartile range, then the test and the pairs:

> The ranks of rating differed significantly across the groups, H(2) = 12.48, p = .002, ε² = .14.
>
> Pairwise comparisons with Nemenyi's test showed that North and East differed significantly (difference = 22.07, p = .003); North and West differed significantly (difference = 16.73, p = .037); and East and West did not differ significantly (difference = -5.33, p = .716).

Here 2 is the degrees of freedom, ε² is epsilon squared, and each difference is between two clinics' mean ranks. By hand: ε² = 12.48 / 89 ≈ .14.

The formal summary is written for people. A program can instead pick out the numbers it needs with a listener. The class `RankReport` below is a `TestResultListener`, and the program's steps go in a `Main` class. Quorum calls the listener's `VisitCompareSeveralRankedMeans` action with the Kruskal-Wallis result, then its `VisitCompareRankedMeansPairwise` action with Nemenyi's result.

A Quorum file holds one class, so this program has two files: `Main.quorum` and `RankReport.quorum`.

> **Block editor:** starting program, `Main.quorum`:

```quorum
use Libraries.Compute.Statistics.DataFrame
use Libraries.Compute.Statistics.Decisions.ModelDesign
use Libraries.Compute.Statistics.Decisions.Results.TestResult

class Main
    action Main
        DataFrame frame
        frame:Load("SatisfactionRatings.csv")
        ModelDesign design
        design:AddCategoricalInput("clinic")
        design:AddRankedOutput("rating")
        TestResult result = design:Run(frame)
        RankReport report
        result:VisitSequence(report)
    end
end
```

> **Block editor:** a second file in the same program, `RankReport.quorum`:

```quorum
use Libraries.Compute.Statistics.Decisions.TestResultListener
use Libraries.Compute.Statistics.Decisions.Results.Ranks.CompareSeveralRankedMeansResult
use Libraries.Compute.Statistics.Decisions.Results.Pairwise.CompareRankedMeansPairwiseResult
use Libraries.Compute.Statistics.Decisions.Results.Parts.PairwiseComparison
use Libraries.Containers.Array

class RankReport is TestResultListener
    action VisitCompareSeveralRankedMeans(CompareSeveralRankedMeansResult result)
        output "H = " + result:GetStatistic() + ", p = " + result:GetModelSignificance()
        output "epsilon squared = " + result:GetEpsilonSquared()
    end

    action VisitCompareRankedMeansPairwise(CompareRankedMeansPairwiseResult result)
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

Run it and compare its numbers with the formal summary's. The listener's numbers are not rounded.

## Engage

The goal of this activity is to change the listener so it reports what a decision needs. Work in pairs in the block editor, and write your answers on paper or index cards.

1. Quorum runs Nemenyi's pairs whether or not the Kruskal-Wallis test is significant. Change `VisitCompareRankedMeansPairwise` so it outputs only the pairs whose adjusted p-value is below .05. Then discuss: if H were not significant, should a reader trust a significant pair? Why might researchers disagree?
2. Change `VisitCompareSeveralRankedMeans` to also output `result:GetEtaSquared()`, a second effect size. Run it and compare it with epsilon squared. Which would you report, and would it change anyone's decision about the clinics?
3. Add an output of `result:GetTieCorrectionSum()`. Ratings from 1 to 5 have many ties. Without running anything, predict whether this number would be larger or smaller for a data set of exact scores with few ties, and explain why it matters more for ratings.
4. A clinic manager asks only, "Is our clinic worse than the others?" Which numbers from the listener answer that, and which would you leave out?

## Wrap up

The Kruskal-Wallis test compares three or more independent groups by ranks, and Nemenyi's test then says which pairs differ. A listener lets a program pick out each step's numbers. Why is a significant overall test not enough on its own, and why is a single significant pair not enough either?

Next: [Comparing Several Related Ranked Means: the Friedman Test](../Ranks/CompareSeveralRelatedRankedMeans.md).

## References

1. Kruskal, W. H., & Wallis, W. A. (1952). [Use of ranks in one-criterion variance analysis](https://doi.org/10.1080/01621459.1952.10483441). *Journal of the American Statistical Association, 47*(260), 583–621.
2. Nemenyi, P. B. (1963). *Distribution-free multiple comparisons* [Doctoral dissertation, Princeton University].

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Ranks/CompareSeveralRankedMeansExample.quorum`, data `StudentChoices/Data/SatisfactionRatings.csv`. The first program is that example's `Run` action without its class. The listener program is mine, built on the same design; one program with `class Main` and the listener class `RankReport` (the user's choice, 2026-11-30).
- **Output:**
  - The two quoted paragraphs are copied from the StudentChoices log [24/79]. They match R (`References/Ranks/CompareSeveralRankedMeansExample.txt`: tie-corrected H = 12.4751, df = 2, p = 0.00195, epsilon squared = 0.14017; Nemenyi adjusted p North–East 0.00325, North–West 0.0371, East–West 0.7156). The same pairs appear alone in [57/79].
  - No listener output is shown, since none is in the log. "The listener's numbers are not rounded" rests on the log's key numbers, which print the same getters unrounded (for example H = 12.475114475117937).
  - Hand calculation: 12.4751 / 89 = 0.14017.
- **Library check:**
  - `ModelDesign:AddCategoricalInput` at `Statistics/Decisions/ModelDesign.quorum:428`, `AddRankedOutput` at `:764`, `Run(DataFrame)` at `:1741`.
  - `TestResultListener` at `Statistics/Decisions/TestResultListener.quorum:95`; `VisitCompareSeveralRankedMeans` at `:165`, `VisitCompareRankedMeansPairwise` at `:265`.
  - `TestResult:VisitSequence` at `Results/TestResult.quorum:124`, `GetFormalSummary` at `:336`, `GetModelSignificance` at `:576`, `GetStatistic` at `:586`.
  - `CompareSeveralRankedMeansResult` at `Results/Ranks/CompareSeveralRankedMeansResult.quorum:47`: `GetEpsilonSquared` `:66`, `GetEtaSquared` `:75`, `GetTieCorrectionSum` `:84`.
  - `CompareRankedMeansPairwiseResult` at `Results/Pairwise/CompareRankedMeansPairwiseResult.quorum:49`, a `ComparePairwiseResult`: `GetPairs` at `Results/Pairwise/ComparePairwiseResult.quorum:27`.
  - `PairwiseComparison` at `Results/Parts/PairwiseComparison.quorum:25`: `GetFirst` `:93`, `GetSecond` `:98`, `GetAdjustedProbability` `:128`.
  - The sequence: `TestRunner.quorum:848–851` (in `AddSequence`) adds only the pairwise step after a ranked comparison, no checks before. `PreparedTest.quorum:86` says the pairs run "whether or not the comparison is significant".
  - Not compiled: I haven't run the listener program.
- **Library surprise:** in `Results/Pairwise/ComparePairwiseResult.quorum`, the class declaration sits on line 14 at the end of the comment (`...). */ class`). It compiles, judging by the log, but it may be a formatting slip.
- **References:** [1] checked with `Tools/checkdoi.py` (Crossref, 2026-11-30); the authors, year, title, journal, volume, issue and pages match. [2] is a dissertation with no DOI, and I found no stable link; it is cited without one. The university, Princeton, is from memory.
- **To verify (from memory):** Nemenyi's first name and the 1963 date; that Nemenyi's test keeps the family-wise error rate near 5% (the standard description); the eta squared Quorum computes, which I haven't checked against a formula; that the tie correction "makes H larger" (dividing by a number below 1, which is the standard correction, so H grows).
- **Engage kind:** change the listener. **Answers:**
  1. Add `if pair:GetAdjustedProbability() < 0.05` around the output. Some researchers read pairs only after a significant overall test (a gatekeeping approach); others note that Nemenyi's test already controls the error rate across pairs, so it can stand alone. Both views are held.
  2. Answers vary by output; neither would change the decision, since both are small to moderate and the same pairs differ.
  3. Smaller (closer to no correction) for exact scores, since few of them tie; heavy ties shrink the rank variation, so the correction matters more for ratings.
  4. The pairs involving that clinic, each with its adjusted p and the direction of the difference; leave out H's unrounded digits.
- **Second pass (2026-12-01):** Engage 3 now asks for a prediction about "a data set of exact scores with few ties" instead of TutoringScores (which has two groups, so the chooser runs Mann-Whitney and the listener's Kruskal-Wallis action would never be called); the code table's `VisitSequence` example now uses `report`, as the program does; stale `path:line` citations updated.
- **Data table (2026-12-01):** the page now shows SatisfactionRatings.csv (90 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
