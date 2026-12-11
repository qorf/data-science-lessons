# Comparing Mixed Means: Mixed-Design Analysis of Variance

## Overview

A **mixed-design analysis of variance (ANOVA)** asks about two kinds of input at once: one that splits people into groups, and one that measures each person repeatedly. Its key question is usually the interaction: do the groups change differently over the repeated measurements? Quorum runs it when a design names each person with `SetSubjectIdentifier` and has one categorical input and one repeated input.

### Goals

- Name the test both ways: comparing mixed means, and the mixed-design (split-plot) ANOVA.
- Tell between-subjects effects from within-subjects effects, and explain why each has its own error.
- Run the test, and use a listener to report the sphericity check and the effect sizes the formal summary leaves out.
- Decide which effect size a reader needs.

## Warm up

Fifteen people practice a skill with a coach and fifteen practice on their own. Everyone is scored in three sessions. The coached group ends up ahead. Is that enough to say coaching helps people improve faster? What would you need to know about where each group started?

### Vocabulary

```csv
Term,Definition
Between-subjects factor,"A factor that splits people into groups; each person is in only one group."
Within-subjects factor,"A factor whose every level is measured on each person, such as the session."
Mixed design,"A design with at least one between-subjects and one within-subjects factor."
Interaction,"When the effect of one factor depends on the level of another; here, when the groups change differently across sessions."
Sphericity,"The assumption that the differences between every pair of repeated levels are equally spread out."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
AddCategoricalInput,"design:AddCategoricalInput(""group"")","Names the column that splits people into groups (between subjects)."
AddRepeatedInput,"design:AddRepeatedInput(""session"")","Names the column whose levels are measured on every person (within subjects)."
GetRow,"EffectTest row = result:GetRow(""group:session"")","Gets one effect's row from an ANOVA table; an interaction's name joins its inputs with a colon."
VisitSequence,result:VisitSequence(report),"Sends every step of the sequence, in the order it ran, to the listener."
```

## Explore

### What the Test Is

The test compares means across a between-subjects and a within-subjects factor. Its technical name is the **mixed-design analysis of variance**, also called the split-plot ANOVA, a name from field experiments in which whole plots of land got one treatment and parts of each plot got another. It has no single inventor; it grew out of Fisher's analysis of variance for agricultural experiments. Samuel Greenhouse and Seymour Geisser's paper on "profile data", groups of people measured repeatedly, set out how to test such designs when sphericity fails [1], and Huynh Huynh and Leonard Feldt gave a second correction for these split-plot designs [2]. John Mauchly's test is the usual check of sphericity [3].

### The Equations

For groups G, the repeated factor T and subjects S nested in groups, the between-subjects effect is tested against the variation between people within the same group:

<math display="block">
  <msub><mi>F</mi><mi>G</mi></msub><mo>=</mo>
  <mfrac><msub><mi>MS</mi><mi>G</mi></msub><msub><mi>MS</mi><mrow><mi>S</mi><mo>(</mo><mi>G</mi><mo>)</mo></mrow></msub></mfrac>
</math>

The within-subjects effect and the interaction are tested against how inconsistently people within each group change across the levels:

<math display="block">
  <msub><mi>F</mi><mi>T</mi></msub><mo>=</mo>
  <mfrac><msub><mi>MS</mi><mi>T</mi></msub><msub><mi>MS</mi><mrow><mi>T</mi><mo>×</mo><mi>S</mi><mo>(</mo><mi>G</mi><mo>)</mo></mrow></msub></mfrac>
  <mo>,</mo><mspace width="1em"/>
  <msub><mi>F</mi><mrow><mi>G</mi><mo>×</mo><mi>T</mi></mrow></msub><mo>=</mo>
  <mfrac><msub><mi>MS</mi><mrow><mi>G</mi><mo>×</mo><mi>T</mi></mrow></msub><msub><mi>MS</mi><mrow><mi>T</mi><mo>×</mo><mi>S</mi><mo>(</mo><mi>G</mi><mo>)</mo></mrow></msub></mfrac>
</math>

Each MS is a mean square: a sum of squares divided by its degrees of freedom.

### Running It

The data set PracticeByGroup is imaginary: 30 people, 15 `Coached` and 15 `SelfTaught` (the column `group`), each with a `score` in `Session1`, `Session2` and `Session3` (the column `session`). The data set also has a column of years of experience, which this design doesn't use.

<details>
<summary>The data: PracticeByGroup.csv, 90 rows, columns person, group, experience, session and score</summary>
<div role="region" aria-label="PracticeByGroup data table" tabindex="0" style="max-height: 20em; overflow: auto;">
<table>
<caption>PracticeByGroup.csv (imaginary): 90 rows</caption>
<thead><tr><th scope="col">person</th><th scope="col">group</th><th scope="col">experience</th><th scope="col">session</th><th scope="col">score</th></tr></thead>
<tbody>
<tr><td>P01</td><td>Coached</td><td>4.9</td><td>Session1</td><td>59.3</td></tr>
<tr><td>P01</td><td>Coached</td><td>4.9</td><td>Session2</td><td>63.5</td></tr>
<tr><td>P01</td><td>Coached</td><td>4.9</td><td>Session3</td><td>72.2</td></tr>
<tr><td>P02</td><td>Coached</td><td>8.4</td><td>Session1</td><td>61.3</td></tr>
<tr><td>P02</td><td>Coached</td><td>8.4</td><td>Session2</td><td>67.4</td></tr>
<tr><td>P02</td><td>Coached</td><td>8.4</td><td>Session3</td><td>72.2</td></tr>
<tr><td>P03</td><td>Coached</td><td>10</td><td>Session1</td><td>56.3</td></tr>
<tr><td>P03</td><td>Coached</td><td>10</td><td>Session2</td><td>61.2</td></tr>
<tr><td>P03</td><td>Coached</td><td>10</td><td>Session3</td><td>71.3</td></tr>
<tr><td>P04</td><td>Coached</td><td>8.9</td><td>Session1</td><td>66.3</td></tr>
<tr><td>P04</td><td>Coached</td><td>8.9</td><td>Session2</td><td>69.5</td></tr>
<tr><td>P04</td><td>Coached</td><td>8.9</td><td>Session3</td><td>80.2</td></tr>
<tr><td>P05</td><td>Coached</td><td>0.1</td><td>Session1</td><td>60.1</td></tr>
<tr><td>P05</td><td>Coached</td><td>0.1</td><td>Session2</td><td>63.7</td></tr>
<tr><td>P05</td><td>Coached</td><td>0.1</td><td>Session3</td><td>66.9</td></tr>
<tr><td>P06</td><td>Coached</td><td>5.4</td><td>Session1</td><td>49.6</td></tr>
<tr><td>P06</td><td>Coached</td><td>5.4</td><td>Session2</td><td>48.4</td></tr>
<tr><td>P06</td><td>Coached</td><td>5.4</td><td>Session3</td><td>62</td></tr>
<tr><td>P07</td><td>Coached</td><td>9.1</td><td>Session1</td><td>60.1</td></tr>
<tr><td>P07</td><td>Coached</td><td>9.1</td><td>Session2</td><td>65.7</td></tr>
<tr><td>P07</td><td>Coached</td><td>9.1</td><td>Session3</td><td>66.9</td></tr>
<tr><td>P08</td><td>Coached</td><td>7</td><td>Session1</td><td>54.9</td></tr>
<tr><td>P08</td><td>Coached</td><td>7</td><td>Session2</td><td>58.2</td></tr>
<tr><td>P08</td><td>Coached</td><td>7</td><td>Session3</td><td>66.1</td></tr>
<tr><td>P09</td><td>Coached</td><td>8.4</td><td>Session1</td><td>52.3</td></tr>
<tr><td>P09</td><td>Coached</td><td>8.4</td><td>Session2</td><td>63</td></tr>
<tr><td>P09</td><td>Coached</td><td>8.4</td><td>Session3</td><td>69.7</td></tr>
<tr><td>P10</td><td>Coached</td><td>2.1</td><td>Session1</td><td>61.5</td></tr>
<tr><td>P10</td><td>Coached</td><td>2.1</td><td>Session2</td><td>67.3</td></tr>
<tr><td>P10</td><td>Coached</td><td>2.1</td><td>Session3</td><td>73.8</td></tr>
<tr><td>P11</td><td>Coached</td><td>5.9</td><td>Session1</td><td>61</td></tr>
<tr><td>P11</td><td>Coached</td><td>5.9</td><td>Session2</td><td>64.9</td></tr>
<tr><td>P11</td><td>Coached</td><td>5.9</td><td>Session3</td><td>69.3</td></tr>
<tr><td>P12</td><td>Coached</td><td>8.3</td><td>Session1</td><td>59.9</td></tr>
<tr><td>P12</td><td>Coached</td><td>8.3</td><td>Session2</td><td>67</td></tr>
<tr><td>P12</td><td>Coached</td><td>8.3</td><td>Session3</td><td>66.7</td></tr>
<tr><td>P13</td><td>Coached</td><td>5.8</td><td>Session1</td><td>67.3</td></tr>
<tr><td>P13</td><td>Coached</td><td>5.8</td><td>Session2</td><td>70</td></tr>
<tr><td>P13</td><td>Coached</td><td>5.8</td><td>Session3</td><td>73.2</td></tr>
<tr><td>P14</td><td>Coached</td><td>4.8</td><td>Session1</td><td>49.7</td></tr>
<tr><td>P14</td><td>Coached</td><td>4.8</td><td>Session2</td><td>59.8</td></tr>
<tr><td>P14</td><td>Coached</td><td>4.8</td><td>Session3</td><td>65.4</td></tr>
<tr><td>P15</td><td>Coached</td><td>6</td><td>Session1</td><td>57.2</td></tr>
<tr><td>P15</td><td>Coached</td><td>6</td><td>Session2</td><td>67.1</td></tr>
<tr><td>P15</td><td>Coached</td><td>6</td><td>Session3</td><td>80.5</td></tr>
<tr><td>P16</td><td>SelfTaught</td><td>6.5</td><td>Session1</td><td>55.4</td></tr>
<tr><td>P16</td><td>SelfTaught</td><td>6.5</td><td>Session2</td><td>59</td></tr>
<tr><td>P16</td><td>SelfTaught</td><td>6.5</td><td>Session3</td><td>56.2</td></tr>
<tr><td>P17</td><td>SelfTaught</td><td>2.8</td><td>Session1</td><td>49.8</td></tr>
<tr><td>P17</td><td>SelfTaught</td><td>2.8</td><td>Session2</td><td>50.6</td></tr>
<tr><td>P17</td><td>SelfTaught</td><td>2.8</td><td>Session3</td><td>55.5</td></tr>
<tr><td>P18</td><td>SelfTaught</td><td>3.6</td><td>Session1</td><td>55</td></tr>
<tr><td>P18</td><td>SelfTaught</td><td>3.6</td><td>Session2</td><td>58.6</td></tr>
<tr><td>P18</td><td>SelfTaught</td><td>3.6</td><td>Session3</td><td>67.6</td></tr>
<tr><td>P19</td><td>SelfTaught</td><td>7.4</td><td>Session1</td><td>58.6</td></tr>
<tr><td>P19</td><td>SelfTaught</td><td>7.4</td><td>Session2</td><td>59.9</td></tr>
<tr><td>P19</td><td>SelfTaught</td><td>7.4</td><td>Session3</td><td>63.4</td></tr>
<tr><td>P20</td><td>SelfTaught</td><td>4.4</td><td>Session1</td><td>43.8</td></tr>
<tr><td>P20</td><td>SelfTaught</td><td>4.4</td><td>Session2</td><td>44.5</td></tr>
<tr><td>P20</td><td>SelfTaught</td><td>4.4</td><td>Session3</td><td>49.9</td></tr>
<tr><td>P21</td><td>SelfTaught</td><td>8.2</td><td>Session1</td><td>57.3</td></tr>
<tr><td>P21</td><td>SelfTaught</td><td>8.2</td><td>Session2</td><td>54.5</td></tr>
<tr><td>P21</td><td>SelfTaught</td><td>8.2</td><td>Session3</td><td>58.1</td></tr>
<tr><td>P22</td><td>SelfTaught</td><td>7.3</td><td>Session1</td><td>59.9</td></tr>
<tr><td>P22</td><td>SelfTaught</td><td>7.3</td><td>Session2</td><td>65.9</td></tr>
<tr><td>P22</td><td>SelfTaught</td><td>7.3</td><td>Session3</td><td>63.2</td></tr>
<tr><td>P23</td><td>SelfTaught</td><td>6.1</td><td>Session1</td><td>60.8</td></tr>
<tr><td>P23</td><td>SelfTaught</td><td>6.1</td><td>Session2</td><td>65</td></tr>
<tr><td>P23</td><td>SelfTaught</td><td>6.1</td><td>Session3</td><td>71.9</td></tr>
<tr><td>P24</td><td>SelfTaught</td><td>9</td><td>Session1</td><td>60.3</td></tr>
<tr><td>P24</td><td>SelfTaught</td><td>9</td><td>Session2</td><td>66.5</td></tr>
<tr><td>P24</td><td>SelfTaught</td><td>9</td><td>Session3</td><td>60.9</td></tr>
<tr><td>P25</td><td>SelfTaught</td><td>8.3</td><td>Session1</td><td>51.5</td></tr>
<tr><td>P25</td><td>SelfTaught</td><td>8.3</td><td>Session2</td><td>54.7</td></tr>
<tr><td>P25</td><td>SelfTaught</td><td>8.3</td><td>Session3</td><td>56.2</td></tr>
<tr><td>P26</td><td>SelfTaught</td><td>3.9</td><td>Session1</td><td>54.7</td></tr>
<tr><td>P26</td><td>SelfTaught</td><td>3.9</td><td>Session2</td><td>56.2</td></tr>
<tr><td>P26</td><td>SelfTaught</td><td>3.9</td><td>Session3</td><td>62</td></tr>
<tr><td>P27</td><td>SelfTaught</td><td>4.7</td><td>Session1</td><td>56.9</td></tr>
<tr><td>P27</td><td>SelfTaught</td><td>4.7</td><td>Session2</td><td>57.5</td></tr>
<tr><td>P27</td><td>SelfTaught</td><td>4.7</td><td>Session3</td><td>60.1</td></tr>
<tr><td>P28</td><td>SelfTaught</td><td>3.6</td><td>Session1</td><td>56.6</td></tr>
<tr><td>P28</td><td>SelfTaught</td><td>3.6</td><td>Session2</td><td>62</td></tr>
<tr><td>P28</td><td>SelfTaught</td><td>3.6</td><td>Session3</td><td>64.9</td></tr>
<tr><td>P29</td><td>SelfTaught</td><td>9.5</td><td>Session1</td><td>64</td></tr>
<tr><td>P29</td><td>SelfTaught</td><td>9.5</td><td>Session2</td><td>58.7</td></tr>
<tr><td>P29</td><td>SelfTaught</td><td>9.5</td><td>Session3</td><td>65.6</td></tr>
<tr><td>P30</td><td>SelfTaught</td><td>1</td><td>Session1</td><td>56.2</td></tr>
<tr><td>P30</td><td>SelfTaught</td><td>1</td><td>Session2</td><td>54.6</td></tr>
<tr><td>P30</td><td>SelfTaught</td><td>1</td><td>Session3</td><td>59.6</td></tr>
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
frame:Load("PracticeByGroup.csv")
ModelDesign design
design:SetSubjectIdentifier("person")
design:AddCategoricalInput("group")
design:AddRepeatedInput("session")
design:AddNumericalOutput("score")
TestResult result = design:Run(frame)
output result:GetFormalSummary()
```

Its output gives each group's mean in each session, a sentence for each effect, and pairwise comparisons. The interaction's sentence is:

> The group × session interaction was significant, F(2, 56) = 12.24, MSE = 7.55, p < .001, ηG² = .07.

Here MSE is the mean square error for within-subjects effects, and ηG² is generalized eta squared. By hand, the degrees of freedom: the group effect has 2 − 1 = 1 and its error 30 − 2 = 28 (people, less one for each group); the session effect and the interaction have 3 − 1 = 2, and their error 2 × 28 = 56. Quorum runs no normality check before this test, because its normality check handles only one input for now, and the formal summary mentions Mauchly's test only when it finds a problem.

**The listener.** This listener reports, for the two within-subjects effects, Mauchly's test and the Greenhouse-Geisser corrected p-value, which the formal summary leaves out when sphericity holds; then one comparison from the pairs after the test: the two groups in the last session. A listener is a class, so the program puts its steps in a `Main` class and the listener in a second file:

A Quorum file holds one class, so this program has two files: `Main.quorum` and `MixedReport.quorum`.

> **Block editor:** starting program, `Main.quorum`:

```quorum
use Libraries.Compute.Statistics.DataFrame
use Libraries.Compute.Statistics.Decisions.ModelDesign
use Libraries.Compute.Statistics.Decisions.Results.TestResult

class Main
    action Main
        DataFrame frame
        frame:Load("PracticeByGroup.csv")
        ModelDesign design
        design:SetSubjectIdentifier("person")
        design:AddCategoricalInput("group")
        design:AddRepeatedInput("session")
        design:AddNumericalOutput("score")
        TestResult result = design:Run(frame)
        MixedReport report
        result:VisitSequence(report)
    end
end
```

> **Block editor:** a second file in the same program, `MixedReport.quorum`:

```quorum
use Libraries.Compute.Statistics.Decisions.TestResultListener
use Libraries.Compute.Statistics.Decisions.Results.Means.CompareMixedMeansResult
use Libraries.Compute.Statistics.Decisions.Results.Pairwise.CompareMeansPairwiseResult
use Libraries.Compute.Statistics.Decisions.Results.Parts.EffectTest
use Libraries.Compute.Statistics.Decisions.Results.Parts.PairwiseComparison

class MixedReport is TestResultListener
    action VisitCompareMixedMeans(CompareMixedMeansResult result)
        Report(result:GetRow("session"))
        Report(result:GetRow("group:session"))
    end

    action Report(EffectTest row)
        output row:GetName() + ": Mauchly's W = " + row:GetMauchlyW() + ", p = " + row:GetSphericityProbability()
        output "    p = " + row:GetProbability() + ", Greenhouse-Geisser p = " + row:GetGreenhouseGeisserProbability()
    end

    action VisitCompareMeansPairwise(CompareMeansPairwiseResult result)
        PairwiseComparison last = result:GetPair("Coached.Session3", "SelfTaught.Session3")
        output "Session 3: difference = " + last:GetDifference() + ", adjusted p = " + last:GetAdjustedProbability()
    end
end
```

The sequence here is the ANOVA, then Tukey's comparisons.

## Engage

The goal of this activity is to change the listener to report effect sizes, and to decide which one a reader needs. Work in pairs, in the block editor, with paper for notes.

1. Change the `Report` action so it also outputs the row's partial eta squared, with `GetPartialEtaSquared`, and its generalized eta squared, with `GetGeneralizedEtaSquared`.
2. Make `VisitCompareMixedMeans` report the `group` row too. Its Mauchly's numbers won't mean anything. Why not?
3. Run it, and write the two effect sizes for each effect in a table on paper.
4. For the interaction, the two numbers are far apart. Explain in a sentence what each one compares the interaction with.

Then discuss:
- A reader wants to compare this study's interaction with another study in which coached and self-taught people were different people at each session. Which effect size should you give them, and why?
- The interaction is the answer to the research question, but its ηG² is the smallest of the three effects. Does that make it unimportant? What else in the output shows how large the difference between the groups became?
- People weren't randomly assigned here: they chose coaching or not. What can the interaction tell you, and what can't it?

## Wrap up

A mixed-design ANOVA tests a between-subjects factor, a within-subjects factor and their interaction, each against the right error. The interaction says whether the groups changed differently. Which numbers would you put in a report so a reader could judge how much faster the coached group improved?

Next: [Comparing Ranks to a Value: the One-Sample Wilcoxon Signed-Rank Test](../Ranks/CompareRanksToValue.md).

## References

1. Greenhouse, S. W., & Geisser, S. (1959). [On methods in the analysis of profile data](https://doi.org/10.1007/BF02289823). *Psychometrika, 24*(2), 95–112.
2. Huynh, H., & Feldt, L. S. (1976). [Estimation of the Box correction for degrees of freedom from sample data in randomized block and split-plot designs](https://doi.org/10.3102/10769986001001069). *Journal of Educational Statistics, 1*(1), 69–82.
3. Mauchly, J. W. (1940). [Significance test for sphericity of a normal n-variate distribution](https://doi.org/10.1214/aoms/1177731915). *The Annals of Mathematical Statistics, 11*(2), 204–209.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Means/CompareMixedMeansExample.quorum`, data `StudentChoices/Data/PracticeByGroup.csv`. The starting program is its `Run` action without its class; the listener is new for this page.
- **Output:** the quoted sentence is copied from the StudentChoices log ([13/79]). It matches R (`References/Means/CompareMixedMeansExample.txt`, afex: interaction F = 12.240, df 2 and 56, p = 3.89e-05, partial η² = 0.304). R's reference gives no ηG²; the log's ηG² (.31, .25, .07) is **not checked against R**. No listener output is shown (none is in the log). Expected from R and the log: Mauchly W = 0.903, p = 0.251 for both within rows; Greenhouse-Geisser p 6.1e-15 (session) and 7.47e-05 (interaction); Session 3 difference 9.42, adjusted p 6.4e-12.
- **Library limits, on the page:** no normality check for two inputs (`TestChooser.quorum:705–707`, skipped silently by `AddStep` at `TestRunner.quorum:891–894`); Mauchly is reported in the formal summary only when significant (`Results/Means/CompareMeansTableResult.quorum:150`).
- **Library check (listener):**
  - `TestResultListener:VisitCompareMixedMeans` at `Statistics/Decisions/TestResultListener.quorum:129`, `VisitCompareMeansPairwise` at `:241`.
  - `CompareMeansTableResult:GetRow(text)` at `Results/Means/CompareMeansTableResult.quorum:49`; row names `session`, `group`, `group:session` as in the log's key numbers.
  - `EffectTest:GetName` `Results/Parts/EffectTest.quorum:164`, `GetMauchlyW` `:276`, `GetSphericityProbability` `:281`, `GetProbability` `:207`, `GetGreenhouseGeisserProbability` `:291`, `GetPartialEtaSquared` `:212`, `GetGeneralizedEtaSquared` `:266` (Engage). For a row without sphericity, `GetMauchlyW` returns its default, 0 (`EffectTest.quorum:57`), and `HasSphericity` (`:271`) is false.
  - `ComparePairwiseResult:GetPair(text, text)` at `Results/Pairwise/ComparePairwiseResult.quorum:32` (either order; undefined if missing); `PairwiseComparison:GetDifference` `PairwiseComparison.quorum:103`, `GetAdjustedProbability` `:128`. The mixed Tukey result is `CompareMeansPairwiseResult` (`TestRunner.quorum:2602`).
  - `TestResult:VisitSequence` `Results/TestResult.quorum:124`, `GetFormalSummary` `:336`. `ModelDesign:SetSubjectIdentifier` `ModelDesign.quorum:1169`, `AddCategoricalInput` `:428`, `AddRepeatedInput` `:541`, `AddNumericalOutput` `:238`, `Run` `:1741`.
  - The result class is `CompareMixedMeansResult` (`Results/Means/CompareMixedMeansResult.quorum:50`).
- **To verify (not run):** the listener code hasn't been compiled. In particular: that `GetFirst`/`GetSecond` for the cell pairs are `Coached.Session3` and `SelfTaught.Session3` (as the log prints them); that a listener subclass may add its own helper action (`Report`). Layout: one program with `class Main` and the listener class (the user's choice, 2026-11-30).
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): all three DOIs resolve, and authors, year, title, journal, volume, issue and pages match.
- **To verify (from memory):** the origin of the name "split-plot"; that [1] treats groups measured repeatedly (its title says "profile data").
- **Engage answers (from Log [13/79] key numbers):**
  1–3. session: partial .72, ηG² .31; group: partial .28, ηG² .25; group:session: partial .30, ηG² .07.
  2. Group is between subjects: there are no repeated differences to compare, so no sphericity test (`HasSphericity` false).
  4. Partial compares the interaction with its own error only; ηG² compares it with all the variation, including the large differences between people.
  - Discussion: ηG², which is comparable across designs. No: the interaction is the question; the pairwise comparisons show the groups not differing at Session 1 (difference 2.40, p = .177) and differing by 9.42 at Session 3 (p < .001). Without random assignment, it shows the groups changed differently, not that coaching caused it (motivation, for example, could differ).
- **Second pass (2026-12-01):** updated stale line numbers. Checked ηG² from the CSV: .245, .309, .071, matching the log's .25, .31, .07 (within-subjects MSE 7.55).
- **Data table (2026-12-01):** the page now shows PracticeByGroup.csv (90 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
