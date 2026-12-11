# Comparing Several Related Means with a Control: Repeated Measures ANCOVA

## Overview

A **repeated measures analysis of covariance (ANCOVA)** asks whether people's scores change across repeated measurements, and whether groups change differently, once something measured about each person is taken into account. Quorum runs it when a design names a subject, has a repeated input (such as the session), a numerical output, and a numerical control measured once for each person. A categorical input can split the people into groups.

### Goals

- Name the test both ways: comparing several related means with a control, and the repeated measures ANCOVA.
- Tell apart effects between people (group, the control) and effects within people (session, and its interactions).
- Run the test with a model design and read its formal summary.
- Judge what the output does and doesn't tell you about whether to trust it.

## Warm up

Two groups of people practice a skill over three sessions. One group is coached; the other teaches itself. Some people arrive with years of experience and some with almost none. If the coached group improves faster, could their experience explain it?

### Vocabulary

```csv
Term,Definition
Repeated measures,"Measuring the same people more than once, such as at three sessions."
Between-subjects effect,"An effect that compares different people, such as coached versus self-taught."
Within-subjects effect,"An effect that compares the same people at different times, such as session 1 versus session 3."
Interaction,"When one input's effect depends on another's, such as one group improving faster across sessions."
Generalized eta squared,"An effect size for designs that mix between- and within-subjects effects, comparable across designs."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
SetSubjectIdentifier,"design:SetSubjectIdentifier(""person"")","Names the column that says which rows belong to the same person."
AddRepeatedInput,"design:AddRepeatedInput(""session"")","Names a categorical column whose levels each person was measured at."
AddNumericalControl,"design:AddNumericalControl(""experience"")","Names a numerical column to hold constant; here it is measured once for each person."
```

## Explore

### What the Test Is

The test compares several related means with a control. Its technical name is the **repeated measures analysis of covariance (repeated measures ANCOVA)**. It has no single inventor: it joins the repeated measures analysis of variance (ANOVA) with the covariance adjustment of the ANCOVA. Harold Delaney and Scott Maxwell's 1981 paper is a standard account of how a control variable works in repeated measures designs [1]. Bruce Schneider and colleagues caution that the adjustment can mislead when the groups differ on the control variable, as in studies where people are not randomly assigned [2]. Quorum reports generalized eta squared, the effect size Stephen Olejnik and James Algina proposed so that effects can be compared across designs [3].

### The Equations

Each effect is an F ratio: the effect's mean square over a mean square error (MSE). What changes from an ordinary ANCOVA is which error. An effect between people (group, experience) is compared with how much people differ from one another; an effect within people (session, group × session) is compared with how inconsistently people change across sessions:

<math display="block">
  <mi>F</mi><mo>=</mo>
  <mfrac>
    <msub><mi>MS</mi><mtext>effect</mtext></msub>
    <msub><mi>MS</mi><mtext>error for that effect</mtext></msub>
  </mfrac>
</math>

Because each person serves as their own comparison across sessions, the within-subjects errors are usually much smaller, which makes changes over time easier to detect. The within-subjects tests also assume sphericity: that the differences between every pair of sessions are equally variable. John Mauchly's test checks it [4].

### Running It

The data set PracticeByGroup is imaginary: 30 people, 15 coached and 15 self-taught, each with a `score` at three sessions and their years of `experience`, measured once. The code below names each column's role.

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
design:AddNumericalControl("experience")
design:AddNumericalOutput("score")
TestResult result = design:Run(frame)
output result:GetFormalSummary()
```

Its output gives each group's mean at each session, then one sentence for each effect. The question the design asks is answered by the interaction:

> The group × session interaction was significant, F(2, 54) = 12.30, MSE = 7.67, p < .001, ηG² = .08.

Here MSE is the mean square error for this within-subjects effect, and ηG² is generalized eta squared. Another sentence reports that experience was not significantly related to score, F(1, 27) = 1.35, p = .255. By hand, the more familiar partial eta squared for group can be found from its F: 10.14 × 1 / (10.14 × 1 + 27) ≈ .27, larger than the ηG² = .24 the output gives, because generalized eta squared also counts the within-person error in its denominator.

## Engage

The goal of this activity is to read the output as a skeptical reviewer would. Work in pairs, on paper or with index cards. Run the starting program, then answer from the formal summary alone:

1. Which assumption checks are reported before the test? Which checks would you expect for repeated measures, and which of them is missing from the summary?
2. Experience was not significant. Should it stay in the model? Does your answer change if the team decided to include it before collecting the data, or only after examining the results?
3. The control is measured once, before the sessions. Suppose instead it were "hours practiced between sessions," which coaching might change. What would holding it constant do to the comparison of groups?
4. The output reports ηG² = .08 for the interaction. On an index card, write what a reader still needs to know about the size of the effect that this number and the p-value don't give.
5. Were people assigned to be coached, or did they choose? The data set doesn't say. How would each answer change what the group effect can claim?

Then discuss: p < .05 is a convention for calling an effect "significant." Which sentences in this output would you still report if every p-value were just above .05?

## Wrap up

A repeated measures ANCOVA tests between-people and within-people effects with a control variable held constant, each against its own error. What can it say about why groups change differently, and what does a reader need to know before trusting it?

Next: [Comparing the Means of Several Outputs with a Control: MANCOVA](../Models/CompareMeansOfSeveralOutputsWithControl.md).

## References

1. Delaney, H. D., & Maxwell, S. E. (1981). [On using analysis of covariance in repeated measures designs](https://doi.org/10.1207/s15327906mbr1601_6). *Multivariate Behavioral Research, 16*(1), 105–123.
2. Schneider, B. A., Avivi-Reich, M., & Mozuraitis, M. (2015). [A cautionary note on the use of the analysis of covariance (ANCOVA) in classification designs with and without within-subject factors](https://doi.org/10.3389/fpsyg.2015.00474). *Frontiers in Psychology, 6*, Article 474.
3. Olejnik, S., & Algina, J. (2003). [Generalized eta and omega squared statistics: Measures of effect size for some common research designs](https://doi.org/10.1037/1082-989X.8.4.434). *Psychological Methods, 8*(4), 434–447.
4. Mauchly, J. W. (1940). [Significance test for sphericity of a normal n-variate distribution](https://doi.org/10.1214/aoms/1177731915). *The Annals of Mathematical Statistics, 11*(2), 204–209.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Models/CompareSeveralRelatedMeansWithControlExample.quorum`, data `StudentChoices/Data/PracticeByGroup.csv` (README row: a group by session interaction, p < 0.001; experience as a covariate). The page's code is that example's `Run` action without its class. I checked the CSV: 30 persons, groups Coached and SelfTaught.
- **Output:** the quoted sentence and the experience numbers are copied from the StudentChoices log ([70/79]). The F values, degrees of freedom and p-values match R's reference (`References/Models/CompareSeveralRelatedMeansWithControlExample.txt`, afex, Type II): group:session F = 12.30, p = 3.96e-05; experience F = 1.352, p = .255; group F = 10.136, partial eta squared .273. R's reference gives partial eta squared, not generalized, so the ηG² values (.08, .24) are **not checked against R**. The hand calculation of partial eta squared is mine from the logged F and degrees of freedom; it matches R's .273.
- **Sphericity:** the log's key numbers carry a Greenhouse-Geisser epsilon (0.916) for each within row, matching R; R's Mauchly W = 0.908, p = .284. The formal summary says nothing about sphericity: per `CompareMeansTableResult:ReportTest`'s comment (`Results/Means/CompareMeansTableResult.quorum:122–131`), the correction is reported only when Mauchly's test rejects. No check runs before this test in the sequence (the log has one KEY block). This is the point of Engage item 1.
- **Library check:**
  - `ModelDesign:SetSubjectIdentifier` `Statistics/Decisions/ModelDesign.quorum:1169`, `AddCategoricalInput` `:428`, `AddRepeatedInput` `:541`, `AddNumericalControl` `:283`, `AddNumericalOutput` `:238`, `Run(DataFrame)` `:1741`.
  - `TestResult:GetFormalSummary` `Results/TestResult.quorum:336`.
  - The result class is `CompareSeveralRelatedMeansWithControlResult` (`Results/Models/CompareSeveralRelatedMeansWithControlResult.quorum:57`); its comment names Type II, Mauchly, Greenhouse-Geisser, Huynh-Feldt and generalized eta squared, from RepeatedMeasuresModel. `PreparedTest:UseMixedModel` (`PreparedTest.quorum:322`) would fit a mixed model instead; not used on this page.
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): all four DOIs resolve, and authors, year, title, journal, volume and issue match. Crossref gives full page ranges for [1], [3], [4]. [2] has no issue or pages in Crossref; "Article 474" is from the DOI's article number.
- **To verify:** that Schneider et al. (2015) make the point the page attributes to them (adjustment misleading when groups differ on the covariate, in non-randomized "classification" designs); this is my reading of the title and memory of the paper.
- **Engage answers:**
  1. None is reported. Normality of residuals and sphericity would be expected; Mauchly's test was computed (R: p = .284) but the summary is silent because it didn't reject. A reader can't tell from the summary that sphericity was checked.
  2. A control chosen in advance (for a reason) should normally stay; dropping it after examining p = .255 is a data-driven choice that changes the analysis. Either way, say what was decided and when.
  3. If the control can be changed by the group (a mediator), holding it constant removes part of the coaching effect itself; the adjusted comparison then answers a different, and usually unwanted, question (Schneider et al.).
  4. The means at each session (how many points the groups diverge by), a confidence interval, and how that compares with differences that matter in practice.
  5. With random assignment, the group effect can support a causal claim; with self-selection, only that the groups differ, even with experience held constant.
- **Second pass (2026-12-01):** updated stale line numbers.
- **Data table (2026-12-01):** the page now shows PracticeByGroup.csv (90 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
