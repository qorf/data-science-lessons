# Comparing Means Across Factors: Factorial Analysis of Variance

## Overview

A **factorial analysis of variance (ANOVA)** asks about two or more categorical inputs at once: whether each one affects the output, and whether the effect of one depends on the other. Quorum runs it when a design has one numerical output and two or more categorical inputs. `AddInputInteraction` names the interaction in the design; the factorial test includes every interaction and each input's own effect whether or not it is called.

### Goals

- Name the test both ways: comparing means across factors, and the factorial (two-way) ANOVA.
- Tell a main effect from an interaction.
- Run the test with an interaction, and read its formal summary.
- Report an interaction to a general reader without losing accuracy.

## Warm up

A teacher tries written and spoken feedback, given immediately, a day later, or not at all. Suppose spoken feedback helps a lot when it comes right away and not at all when it's delayed. Could you answer "Does spoken feedback help?" with a single yes or no?

### Vocabulary

```csv
Term,Definition
Factor,"A categorical input in an experiment, such as feedback type or timing."
Cell,"One combination of the factors' levels, such as spoken feedback given immediately."
Main effect,"The effect of one factor, averaged over the levels of the others."
Interaction,"When the effect of one factor depends on the level of another."
Effect size,"How much of the variation in the output goes with an effect, such as eta squared."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
AddCategoricalInput,"ModelVariable feedback = design:AddCategoricalInput(""feedback"")","Names a categorical input and keeps it in a variable, so it can be used again."
AddInputInteraction,"design:AddInputInteraction(feedback, timing)","Names the interaction of two inputs in the design. The factorial test includes it either way."
AddNumericalOutput,"design:AddNumericalOutput(""score"")","Names the column being measured."
GetFormalSummary,output result:GetFormalSummary(),"Gives the result as a write-up in the style of the American Psychological Association (APA)."
```

## Explore

### What the Test Is

The test compares means across two or more factors. Its technical name is the **factorial analysis of variance**, or factorial ANOVA; with two factors, a two-way ANOVA. Ronald Fisher and William Mackenzie analyzed one of the first such experiments in 1923, crossing potato varieties with fertilizer treatments [1]. Frank Yates worked out how to analyze factorial designs when the cells have unequal numbers [2]. With unequal cells, different ways of splitting the sums of squares (called Types I, II and III) can give different answers; Quorum uses Type II. For each effect Quorum reports partial eta squared, one of the effect sizes Stephen Olejnik and James Algina compare across designs [3].

### The Equations

Each effect, whether a main effect or the interaction, is tested against the same error, the variation within cells. A mean square (MS) is a sum of squares (SS) divided by its degrees of freedom (df):

<math display="block">
  <msub><mi>F</mi><mtext>effect</mtext></msub><mo>=</mo>
  <mfrac>
    <mrow><msub><mi>SS</mi><mtext>effect</mtext></msub><mo>/</mo><msub><mi>df</mi><mtext>effect</mtext></msub></mrow>
    <mrow><msub><mi>SS</mi><mtext>error</mtext></msub><mo>/</mo><msub><mi>df</mi><mtext>error</mtext></msub></mrow>
  </mfrac>
</math>

For factors with a and b levels, the main effects have a − 1 and b − 1 degrees of freedom and the interaction (a − 1)(b − 1). The effect size compares an effect's sum of squares with itself plus the error:

<math display="block">
  <msubsup><mi>η</mi><mi>p</mi><mn>2</mn></msubsup><mo>=</mo>
  <mfrac>
    <msub><mi>SS</mi><mtext>effect</mtext></msub>
    <mrow><msub><mi>SS</mi><mtext>effect</mtext></msub><mo>+</mo><msub><mi>SS</mi><mtext>error</mtext></msub></mrow>
  </mfrac>
</math>

This is partial eta squared, which the output gives as ηp², with a confidence interval.

### Running It

The data set FeedbackStudy is imaginary: 60 students, 10 in each of six cells, crossing `feedback` (Written or Spoken) with `timing` (Immediate, Delayed or None), with a `score` for each.

<details>
<summary>The data: FeedbackStudy.csv, 60 rows, columns student, feedback, timing and score</summary>
<div role="region" aria-label="FeedbackStudy data table" tabindex="0" style="max-height: 20em; overflow: auto;">
<table>
<caption>FeedbackStudy.csv (imaginary): 60 rows</caption>
<thead><tr><th scope="col">student</th><th scope="col">feedback</th><th scope="col">timing</th><th scope="col">score</th></tr></thead>
<tbody>
<tr><td>S01</td><td>Written</td><td>Immediate</td><td>66.7</td></tr>
<tr><td>S02</td><td>Written</td><td>Immediate</td><td>72.3</td></tr>
<tr><td>S03</td><td>Written</td><td>Immediate</td><td>79.4</td></tr>
<tr><td>S04</td><td>Written</td><td>Immediate</td><td>67.6</td></tr>
<tr><td>S05</td><td>Written</td><td>Immediate</td><td>74.5</td></tr>
<tr><td>S06</td><td>Written</td><td>Immediate</td><td>78.8</td></tr>
<tr><td>S07</td><td>Written</td><td>Immediate</td><td>61.3</td></tr>
<tr><td>S08</td><td>Written</td><td>Immediate</td><td>79.9</td></tr>
<tr><td>S09</td><td>Written</td><td>Immediate</td><td>54.2</td></tr>
<tr><td>S10</td><td>Written</td><td>Immediate</td><td>67.4</td></tr>
<tr><td>S11</td><td>Written</td><td>Delayed</td><td>69.3</td></tr>
<tr><td>S12</td><td>Written</td><td>Delayed</td><td>62.2</td></tr>
<tr><td>S13</td><td>Written</td><td>Delayed</td><td>72.9</td></tr>
<tr><td>S14</td><td>Written</td><td>Delayed</td><td>73.2</td></tr>
<tr><td>S15</td><td>Written</td><td>Delayed</td><td>75.5</td></tr>
<tr><td>S16</td><td>Written</td><td>Delayed</td><td>65.4</td></tr>
<tr><td>S17</td><td>Written</td><td>Delayed</td><td>62.1</td></tr>
<tr><td>S18</td><td>Written</td><td>Delayed</td><td>63.7</td></tr>
<tr><td>S19</td><td>Written</td><td>Delayed</td><td>54.5</td></tr>
<tr><td>S20</td><td>Written</td><td>Delayed</td><td>64.3</td></tr>
<tr><td>S21</td><td>Written</td><td>None</td><td>58.9</td></tr>
<tr><td>S22</td><td>Written</td><td>None</td><td>60.5</td></tr>
<tr><td>S23</td><td>Written</td><td>None</td><td>67.1</td></tr>
<tr><td>S24</td><td>Written</td><td>None</td><td>68</td></tr>
<tr><td>S25</td><td>Written</td><td>None</td><td>60.5</td></tr>
<tr><td>S26</td><td>Written</td><td>None</td><td>77.8</td></tr>
<tr><td>S27</td><td>Written</td><td>None</td><td>73.1</td></tr>
<tr><td>S28</td><td>Written</td><td>None</td><td>61.3</td></tr>
<tr><td>S29</td><td>Written</td><td>None</td><td>65.7</td></tr>
<tr><td>S30</td><td>Written</td><td>None</td><td>71.6</td></tr>
<tr><td>S31</td><td>Spoken</td><td>Immediate</td><td>89.1</td></tr>
<tr><td>S32</td><td>Spoken</td><td>Immediate</td><td>77.4</td></tr>
<tr><td>S33</td><td>Spoken</td><td>Immediate</td><td>82.6</td></tr>
<tr><td>S34</td><td>Spoken</td><td>Immediate</td><td>85.3</td></tr>
<tr><td>S35</td><td>Spoken</td><td>Immediate</td><td>77.9</td></tr>
<tr><td>S36</td><td>Spoken</td><td>Immediate</td><td>80.7</td></tr>
<tr><td>S37</td><td>Spoken</td><td>Immediate</td><td>95.8</td></tr>
<tr><td>S38</td><td>Spoken</td><td>Immediate</td><td>75.9</td></tr>
<tr><td>S39</td><td>Spoken</td><td>Immediate</td><td>67.7</td></tr>
<tr><td>S40</td><td>Spoken</td><td>Immediate</td><td>71.5</td></tr>
<tr><td>S41</td><td>Spoken</td><td>Delayed</td><td>58.4</td></tr>
<tr><td>S42</td><td>Spoken</td><td>Delayed</td><td>55.1</td></tr>
<tr><td>S43</td><td>Spoken</td><td>Delayed</td><td>68.2</td></tr>
<tr><td>S44</td><td>Spoken</td><td>Delayed</td><td>66</td></tr>
<tr><td>S45</td><td>Spoken</td><td>Delayed</td><td>57.6</td></tr>
<tr><td>S46</td><td>Spoken</td><td>Delayed</td><td>63.1</td></tr>
<tr><td>S47</td><td>Spoken</td><td>Delayed</td><td>69.4</td></tr>
<tr><td>S48</td><td>Spoken</td><td>Delayed</td><td>77</td></tr>
<tr><td>S49</td><td>Spoken</td><td>Delayed</td><td>69.4</td></tr>
<tr><td>S50</td><td>Spoken</td><td>Delayed</td><td>72.2</td></tr>
<tr><td>S51</td><td>Spoken</td><td>None</td><td>72</td></tr>
<tr><td>S52</td><td>Spoken</td><td>None</td><td>67.6</td></tr>
<tr><td>S53</td><td>Spoken</td><td>None</td><td>64.9</td></tr>
<tr><td>S54</td><td>Spoken</td><td>None</td><td>70.8</td></tr>
<tr><td>S55</td><td>Spoken</td><td>None</td><td>63.2</td></tr>
<tr><td>S56</td><td>Spoken</td><td>None</td><td>63.8</td></tr>
<tr><td>S57</td><td>Spoken</td><td>None</td><td>71</td></tr>
<tr><td>S58</td><td>Spoken</td><td>None</td><td>64</td></tr>
<tr><td>S59</td><td>Spoken</td><td>None</td><td>63.7</td></tr>
<tr><td>S60</td><td>Spoken</td><td>None</td><td>67.8</td></tr>
</tbody>
</table>
</div>
</details>

> **Block editor:** starting program:

```quorum
use Libraries.Compute.Statistics.DataFrame
use Libraries.Compute.Statistics.Decisions.ModelDesign
use Libraries.Compute.Statistics.Decisions.Variables.ModelVariable
use Libraries.Compute.Statistics.Decisions.Results.TestResult

DataFrame frame
frame:Load("FeedbackStudy.csv")
ModelDesign design
ModelVariable feedback = design:AddCategoricalInput("feedback")
ModelVariable timing = design:AddCategoricalInput("timing")
design:AddInputInteraction(feedback, timing)
design:AddNumericalOutput("score")
TestResult result = design:Run(frame)
output result:GetFormalSummary()
```

Its output gives each cell's mean, a check of the spreads, a sentence for each effect, and pairwise comparisons. Two of the effect sentences are:

> The effect of timing on score was significant, F(2, 54) = 11.53, MSE = 46.85, p < .001, ηp² = .30, 95% CI [.10, .45]. The feedback × timing interaction was significant, F(2, 54) = 3.81, MSE = 46.85, p = .028, ηp² = .12, 95% CI [.00, .27].

Here 2 and 54 are the degrees of freedom (54 = 60 − 6 cells), MSE is the mean square error, ηp² is partial eta squared, an effect's variation as a share of itself plus the error variation [3], and CI is a confidence interval for it. By hand: timing's sum of squares is 1079.97 with 2 degrees of freedom, so its mean square is 539.98, and F ≈ 539.98 / 46.85 ≈ 11.53.

## Engage

The goal of this activity is to report a factorial result to a general reader without losing accuracy. Work in pairs, on paper.

Here are the cell means from the output:

```csv
Feedback,Immediate,Delayed,None
Spoken,80.39,65.64,66.88
Written,70.21,66.31,66.45
```

The formal summary also says the effect of feedback was not significant, F(1, 54) = 3.52, p = .066, ηp² = .06, 95% CI [.00, .21].

1. Run the starting program and find the three effect sentences.
2. Write a short paragraph, four sentences at most, for a school newsletter. No F, p or η symbols. It must still be accurate about which differences the study found, and it must say the data are imaginary.
3. Swap paragraphs with another pair. Check theirs for each of these mistakes:
   - saying spoken feedback is better in general;
   - saying feedback type "had no effect" because its main effect wasn't significant;
   - saying more than the data show about why, or about other students.

Then discuss:
- The main effect of feedback averages over timing. Why can a main effect be misleading when there is an interaction?
- The p < .05 cut-off is a convention: p = .066 and p = .028 are not very different. How would you describe both without making one sound certain and the other sound like nothing?

## Wrap up

A factorial ANOVA tests each factor's effect and their interaction in one analysis. When there is an interaction, the main effects alone tell only part of the story. How would you show the interaction so a reader could understand it at once?

Next: [Comparing Several Related Means: Repeated Measures Analysis of Variance](../Means/CompareSeveralRelatedMeans.md).

## References

1. Fisher, R. A., & Mackenzie, W. A. (1923). [Studies in crop variation. II. The manurial response of different potato varieties](https://doi.org/10.1017/S0021859600003592). *The Journal of Agricultural Science, 13*(3), 311–320.
2. Yates, F. (1934). [The analysis of multiple classifications with unequal numbers in the different classes](https://doi.org/10.1080/01621459.1934.10502686). *Journal of the American Statistical Association, 29*(185), 51–66.
3. Olejnik, S., & Algina, J. (2003). [Generalized eta and omega squared statistics: Measures of effect size for some common research designs](https://doi.org/10.1037/1082-989X.8.4.434). *Psychological Methods, 8*(4), 434–447.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Means/CompareMeansAcrossFactorsExample.quorum`, data `StudentChoices/Data/FeedbackStudy.csv`. The page's code is its `Run` action without its class.
- **Equation note:** the sentence after the equation used to say partial η² equals the ηG² in the output; now the output prints ηp² itself, so the sentence says so.
- **Output:** the quoted sentences, the feedback sentence and the cell means are copied from the StudentChoices log ([10/79]), re-checked against the log regenerated 2026-11-30 20:39: the effect sentences now print ηp² with a 95% CI in place of ηG² (fixed 2026-11-30), and the page's text was updated. The effect order (feedback, timing, interaction) is unchanged. They match R (`References/Means/CompareMeansAcrossFactorsExample.txt`, Type III, balanced so Types II and III agree: feedback F = 3.515, p = 0.0662; timing F = 11.527, p = 6.78e-05, SS = 1079.966; interaction F = 3.807, p = 0.0284). The log's ηp² values (.06, .30, .12) equal R's partial eta squared (0.061, 0.299, 0.124). The CIs aren't in the R file; they match a noncentral-F interval I computed in base R ([.000, .210], [.097, .452], [.000, .274]). Hand calculation: R's SS and the log's MSE.
- **Library check:**
  - `ModelDesign:AddCategoricalInput` at `Statistics/Decisions/ModelDesign.quorum:428` (returns `CategoricalVariable`; the example stores it as `ModelVariable`), `AddInputInteraction(ModelVariable, ModelVariable)` at `:876`, `AddNumericalOutput` at `:238`, `Run(DataFrame)` at `:1741`.
  - `TestResult:GetFormalSummary` at `Results/TestResult.quorum:336`.
  - The result class is `CompareMeansAcrossFactorsResult` (`Results/Means/CompareMeansAcrossFactorsResult.quorum:61`): Type II, as its comment and `TestRunner.quorum:1415` say.
- **Library note (not on the page):** no normality check runs before a factorial ANOVA: `TestChooser.quorum:705–707` gives no test for normality with more than one input ("Normality by group can use one categorical or repeated input for now"), and the step is skipped silently (`AddStep` at `TestRunner.quorum:891` returns at `:894` when the choice isn't supported), so the formal summary doesn't say it was left out. The Brown-Forsythe check does run, across the six cells (F(5, 54) = 1.16, p = .340).
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): all three DOIs resolve, and authors, year, title, journal, volume, issue and pages match.
- **To verify (from memory):** that [1]'s experiment crossed varieties with manure treatments (the title says "manurial response of different potato varieties"); that [2] is the right origin for the unequal-cells problem behind the sums-of-squares types; that [3] defines partial eta squared as the page describes it.
- **Engage answers:** a model paragraph: "In this imaginary study, students who got spoken feedback right away scored highest, about 80 on average. Every other combination, written or spoken, delayed or none, averaged between about 66 and 70. So timing mattered, and it mattered most for spoken feedback. Written and spoken feedback weren't clearly different overall." Mistakes to catch: "spoken is better" (only when immediate); "feedback type had no effect" (it had an effect within immediate timing, the interaction); generalizing beyond imaginary data. Discussion: the main effect averages a large difference (Immediate: 10.18, significant in Tukey p = .019) with near-zero ones; describe p = .066 as weak evidence, p = .028 as moderate.
- **Second pass (2026-12-01):** the "What the Test Is" sentence said Quorum reports generalized eta squared; since the 2026-11-30 fix it reports partial eta squared (Log [10/79]), so it now says that. The overview and the code table no longer imply `AddInputInteraction` is needed for the interaction: without an interaction the design's factorial test uses every combination of the inputs, so the interaction is included anyway (`ModelDesign.quorum:88–94`, `:850–852`). Updated stale line numbers.
- **Data table (2026-12-01):** the page now shows FeedbackStudy.csv (60 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
