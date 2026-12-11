# Comparing Related Means Across Factors: Factorial Repeated Measures Analysis of Variance

## Overview

A **factorial repeated measures analysis of variance (ANOVA)** asks about two or more repeated inputs at once, when every person is measured under every combination. It tests each input's effect and their interaction. Quorum runs it when a design names each person with `SetSubjectIdentifier` and has two or more repeated inputs.

### Goals

- Name the test both ways: comparing related means across factors, and the factorial repeated measures ANOVA.
- Explain why each effect is tested against its own error.
- Run the test with two repeated inputs, and read its formal summary.
- Design a study where everyone does every condition, so that the order of conditions doesn't decide the result.

## Warm up

Twenty people each read and type, once in bright light and once in dim light: four sessions per person. If everyone does the sessions in the same order, what else besides the task and the light might change from the first session to the last?

### Vocabulary

```csv
Term,Definition
Within-subjects factor,"A factor whose every level is measured on each person."
Condition,"One combination of the factors' levels, such as typing in dim light."
Error term,"The variation an effect is compared with; here, how inconsistently people respond to that effect."
Interaction,"When the effect of one factor depends on the level of another."
Counterbalancing,"Varying the order of conditions across people so that order effects cancel out."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
SetSubjectIdentifier,"design:SetSubjectIdentifier(""person"")","Names the column that says which person each row belongs to."
AddRepeatedInput,"design:AddRepeatedInput(""task"")","Names a column whose levels are measured on every person; call it once for each repeated input."
AddNumericalOutput,"design:AddNumericalOutput(""errors"")","Names the column being measured."
GetFormalSummary,output result:GetFormalSummary(),"Gives the result as a write-up in the style of the American Psychological Association (APA)."
```

## Explore

### What the Test Is

The test compares related means across factors. Its technical name is the **factorial repeated measures analysis of variance**, also called the two-way within-subjects ANOVA when there are two factors. It has no single inventor; it extends Fisher's analysis of variance to people measured under every combination of conditions. The references here are the standard ones for its effect size. Stephen Olejnik and James Algina proposed generalized eta squared so that effect sizes from within-subjects designs can be compared with those from other designs [1], and Roger Bakeman recommended it for repeated measures designs [2].

### The Equations

For factors A and B and subjects S, each effect is tested against its own interaction with the subjects:

<math display="block">
  <msub><mi>F</mi><mi>A</mi></msub><mo>=</mo>
  <mfrac><msub><mi>MS</mi><mi>A</mi></msub><msub><mi>MS</mi><mrow><mi>A</mi><mo>×</mo><mi>S</mi></mrow></msub></mfrac>
  <mo>,</mo><mspace width="1em"/>
  <msub><mi>F</mi><mrow><mi>A</mi><mo>×</mo><mi>B</mi></mrow></msub><mo>=</mo>
  <mfrac><msub><mi>MS</mi><mrow><mi>A</mi><mo>×</mo><mi>B</mi></mrow></msub><msub><mi>MS</mi><mrow><mi>A</mi><mo>×</mo><mi>B</mi><mo>×</mo><mi>S</mi></mrow></msub></mfrac>
</math>

and the same for B. Each MS is a mean square, a sum of squares divided by its degrees of freedom; MS<sub>A×S</sub> measures how inconsistently the subjects respond to A. Generalized eta squared divides an effect's sum of squares by itself plus the subjects' sum of squares and all the error sums of squares:

<math display="block">
  <msubsup><mi>η</mi><mi>G</mi><mn>2</mn></msubsup><mo>=</mo>
  <mfrac>
    <msub><mi>SS</mi><mtext>effect</mtext></msub>
    <mrow><msub><mi>SS</mi><mtext>effect</mtext></msub><mo>+</mo><msub><mi>SS</mi><mi>S</mi></msub><mo>+</mo><msub><mi>SS</mi><mrow><mi>A</mi><mo>×</mo><mi>S</mi></mrow></msub><mo>+</mo><msub><mi>SS</mi><mrow><mi>B</mi><mo>×</mo><mi>S</mi></mrow></msub><mo>+</mo><msub><mi>SS</mi><mrow><mi>A</mi><mo>×</mo><mi>B</mi><mo>×</mo><mi>S</mi></mrow></msub></mrow>
  </mfrac>
</math>

Because the differences between people stay in the denominator, it is usually much smaller than partial eta squared.

### Running It

The data set TaskAndLighting is imaginary: 20 people, each with a count of `errors` under all four combinations of `task` (Reading or Typing) and `lighting` (Bright or Dim).

<details>
<summary>The data: TaskAndLighting.csv, 80 rows, columns person, task, lighting and errors</summary>
<div role="region" aria-label="TaskAndLighting data table" tabindex="0" style="max-height: 20em; overflow: auto;">
<table>
<caption>TaskAndLighting.csv (imaginary): 80 rows</caption>
<thead><tr><th scope="col">person</th><th scope="col">task</th><th scope="col">lighting</th><th scope="col">errors</th></tr></thead>
<tbody>
<tr><td>P01</td><td>Reading</td><td>Dim</td><td>9.2</td></tr>
<tr><td>P01</td><td>Reading</td><td>Bright</td><td>4.1</td></tr>
<tr><td>P01</td><td>Typing</td><td>Dim</td><td>16.6</td></tr>
<tr><td>P01</td><td>Typing</td><td>Bright</td><td>10.9</td></tr>
<tr><td>P02</td><td>Reading</td><td>Dim</td><td>15.7</td></tr>
<tr><td>P02</td><td>Reading</td><td>Bright</td><td>14.9</td></tr>
<tr><td>P02</td><td>Typing</td><td>Dim</td><td>17.2</td></tr>
<tr><td>P02</td><td>Typing</td><td>Bright</td><td>12.6</td></tr>
<tr><td>P03</td><td>Reading</td><td>Dim</td><td>11.3</td></tr>
<tr><td>P03</td><td>Reading</td><td>Bright</td><td>13.5</td></tr>
<tr><td>P03</td><td>Typing</td><td>Dim</td><td>17.2</td></tr>
<tr><td>P03</td><td>Typing</td><td>Bright</td><td>11.7</td></tr>
<tr><td>P04</td><td>Reading</td><td>Dim</td><td>7.7</td></tr>
<tr><td>P04</td><td>Reading</td><td>Bright</td><td>9.5</td></tr>
<tr><td>P04</td><td>Typing</td><td>Dim</td><td>16.9</td></tr>
<tr><td>P04</td><td>Typing</td><td>Bright</td><td>13</td></tr>
<tr><td>P05</td><td>Reading</td><td>Dim</td><td>17</td></tr>
<tr><td>P05</td><td>Reading</td><td>Bright</td><td>14.1</td></tr>
<tr><td>P05</td><td>Typing</td><td>Dim</td><td>20.8</td></tr>
<tr><td>P05</td><td>Typing</td><td>Bright</td><td>15.2</td></tr>
<tr><td>P06</td><td>Reading</td><td>Dim</td><td>12.8</td></tr>
<tr><td>P06</td><td>Reading</td><td>Bright</td><td>13.6</td></tr>
<tr><td>P06</td><td>Typing</td><td>Dim</td><td>16.8</td></tr>
<tr><td>P06</td><td>Typing</td><td>Bright</td><td>12.8</td></tr>
<tr><td>P07</td><td>Reading</td><td>Dim</td><td>14.2</td></tr>
<tr><td>P07</td><td>Reading</td><td>Bright</td><td>13</td></tr>
<tr><td>P07</td><td>Typing</td><td>Dim</td><td>15.1</td></tr>
<tr><td>P07</td><td>Typing</td><td>Bright</td><td>15.7</td></tr>
<tr><td>P08</td><td>Reading</td><td>Dim</td><td>10.3</td></tr>
<tr><td>P08</td><td>Reading</td><td>Bright</td><td>11.3</td></tr>
<tr><td>P08</td><td>Typing</td><td>Dim</td><td>13.6</td></tr>
<tr><td>P08</td><td>Typing</td><td>Bright</td><td>9.3</td></tr>
<tr><td>P09</td><td>Reading</td><td>Dim</td><td>13.3</td></tr>
<tr><td>P09</td><td>Reading</td><td>Bright</td><td>12</td></tr>
<tr><td>P09</td><td>Typing</td><td>Dim</td><td>17.5</td></tr>
<tr><td>P09</td><td>Typing</td><td>Bright</td><td>13.4</td></tr>
<tr><td>P10</td><td>Reading</td><td>Dim</td><td>8.5</td></tr>
<tr><td>P10</td><td>Reading</td><td>Bright</td><td>7.9</td></tr>
<tr><td>P10</td><td>Typing</td><td>Dim</td><td>17.1</td></tr>
<tr><td>P10</td><td>Typing</td><td>Bright</td><td>7.9</td></tr>
<tr><td>P11</td><td>Reading</td><td>Dim</td><td>12.8</td></tr>
<tr><td>P11</td><td>Reading</td><td>Bright</td><td>10.3</td></tr>
<tr><td>P11</td><td>Typing</td><td>Dim</td><td>18.7</td></tr>
<tr><td>P11</td><td>Typing</td><td>Bright</td><td>11.5</td></tr>
<tr><td>P12</td><td>Reading</td><td>Dim</td><td>14.2</td></tr>
<tr><td>P12</td><td>Reading</td><td>Bright</td><td>12.9</td></tr>
<tr><td>P12</td><td>Typing</td><td>Dim</td><td>19.5</td></tr>
<tr><td>P12</td><td>Typing</td><td>Bright</td><td>12.3</td></tr>
<tr><td>P13</td><td>Reading</td><td>Dim</td><td>10.5</td></tr>
<tr><td>P13</td><td>Reading</td><td>Bright</td><td>8.8</td></tr>
<tr><td>P13</td><td>Typing</td><td>Dim</td><td>14.5</td></tr>
<tr><td>P13</td><td>Typing</td><td>Bright</td><td>11.5</td></tr>
<tr><td>P14</td><td>Reading</td><td>Dim</td><td>9.3</td></tr>
<tr><td>P14</td><td>Reading</td><td>Bright</td><td>11.9</td></tr>
<tr><td>P14</td><td>Typing</td><td>Dim</td><td>17.7</td></tr>
<tr><td>P14</td><td>Typing</td><td>Bright</td><td>14.8</td></tr>
<tr><td>P15</td><td>Reading</td><td>Dim</td><td>13</td></tr>
<tr><td>P15</td><td>Reading</td><td>Bright</td><td>9.8</td></tr>
<tr><td>P15</td><td>Typing</td><td>Dim</td><td>16.1</td></tr>
<tr><td>P15</td><td>Typing</td><td>Bright</td><td>12.8</td></tr>
<tr><td>P16</td><td>Reading</td><td>Dim</td><td>7.6</td></tr>
<tr><td>P16</td><td>Reading</td><td>Bright</td><td>7.6</td></tr>
<tr><td>P16</td><td>Typing</td><td>Dim</td><td>14.7</td></tr>
<tr><td>P16</td><td>Typing</td><td>Bright</td><td>8.4</td></tr>
<tr><td>P17</td><td>Reading</td><td>Dim</td><td>14.2</td></tr>
<tr><td>P17</td><td>Reading</td><td>Bright</td><td>8.8</td></tr>
<tr><td>P17</td><td>Typing</td><td>Dim</td><td>18.4</td></tr>
<tr><td>P17</td><td>Typing</td><td>Bright</td><td>9.6</td></tr>
<tr><td>P18</td><td>Reading</td><td>Dim</td><td>13.4</td></tr>
<tr><td>P18</td><td>Reading</td><td>Bright</td><td>8.8</td></tr>
<tr><td>P18</td><td>Typing</td><td>Dim</td><td>19</td></tr>
<tr><td>P18</td><td>Typing</td><td>Bright</td><td>12.9</td></tr>
<tr><td>P19</td><td>Reading</td><td>Dim</td><td>12.8</td></tr>
<tr><td>P19</td><td>Reading</td><td>Bright</td><td>12.8</td></tr>
<tr><td>P19</td><td>Typing</td><td>Dim</td><td>21</td></tr>
<tr><td>P19</td><td>Typing</td><td>Bright</td><td>12.3</td></tr>
<tr><td>P20</td><td>Reading</td><td>Dim</td><td>17</td></tr>
<tr><td>P20</td><td>Reading</td><td>Bright</td><td>11.9</td></tr>
<tr><td>P20</td><td>Typing</td><td>Dim</td><td>20.7</td></tr>
<tr><td>P20</td><td>Typing</td><td>Bright</td><td>14.3</td></tr>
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
frame:Load("TaskAndLighting.csv")
ModelDesign design
design:SetSubjectIdentifier("person")
design:AddRepeatedInput("task")
design:AddRepeatedInput("lighting")
design:AddNumericalOutput("errors")
TestResult result = design:Run(frame)
output result:GetFormalSummary()
```

Its output gives each condition's mean, a sentence for each effect, and pairwise comparisons. The interaction's sentence is:

> The task × lighting interaction was significant, F(1, 19) = 37.31, MSE = 2.09, p < .001, ηG² = .14.

Here 1 and 19 are the degrees of freedom, (2 − 1)(2 − 1) and (2 − 1)(2 − 1)(20 − 1); MSE is the mean square of this effect's own error; and ηG² is generalized eta squared. With only two levels per factor there is just one difference to compare, so sphericity can't fail, and no correction is needed. Quorum runs no normality check before this test, because its normality check handles only one input for now.

## Engage

The goal of this activity is to design a within-subjects study whose result can be trusted. Work in pairs, on paper or with index cards.

The four conditions are Reading-Bright, Reading-Dim, Typing-Bright and Typing-Dim.

1. Suppose everyone does the conditions in that order. Name two things that could change from the first session to the fourth even if task and light had no effect.
2. Make an order plan for 20 people so that each condition comes first, second, third and fourth equally often. Write it as a table with one row for each order. How many different orders do you need at least?
3. Reading the same passage twice could be easier the second time. What would you change about the materials so that one condition can't carry over into the next?
4. This study used 20 people. A between-subjects version, where each person does only one condition, would need several times as many people for similar precision. Why? What does the within-subjects design give up in exchange?

Then discuss:
- The output has no check of normality. What could you examine yourself before trusting the result?
- The interaction's partial eta squared is .66, but ηG² is .14. Which would you report, and why might a reader be misled by the larger one?

## Wrap up

A factorial repeated measures ANOVA tests several within-subjects factors and their interaction, each against its own error. It needs fewer people, but the order of conditions has to be planned. What would you write in a methods section so a reader could trust that order didn't matter?

Next: [Comparing Mixed Means: Mixed-Design Analysis of Variance](../Means/CompareMixedMeans.md).

## References

1. Olejnik, S., & Algina, J. (2003). [Generalized eta and omega squared statistics: Measures of effect size for some common research designs](https://doi.org/10.1037/1082-989X.8.4.434). *Psychological Methods, 8*(4), 434–447.
2. Bakeman, R. (2005). [Recommended effect size statistics for repeated measures designs](https://doi.org/10.3758/BF03192707). *Behavior Research Methods, 37*(3), 379–384.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Means/CompareRelatedMeansAcrossFactorsExample.quorum`, data `StudentChoices/Data/TaskAndLighting.csv`. The page's code is its `Run` action without its class.
- **Output:** the quoted sentence is copied from the StudentChoices log ([12/79]). It matches R (`References/Means/CompareRelatedMeansAcrossFactorsExample.txt`, afex: interaction F = 37.310, df 1 and 19, p = 7.14e-06, partial η² = 0.663). R's reference doesn't give ηG²; I computed ηG² from the CSV with the page's equation: task .312, lighting .325, interaction .144, matching the log (.31, .32, .14), and the error mean squares 3.34, 3.73, 2.09, matching the log's MSE.
- **Library limits, on the page:**
  - No normality check runs with two inputs: `TestChooser.quorum:705–707` ("Normality by group can use one categorical or repeated input for now"); `AddStep` (`TestRunner.quorum:891`) returns silently at `:894`, so the formal summary doesn't say the check was left out.
  - Sphericity: the log's key numbers give Greenhouse-Geisser ε = 1.0 for every row (two levels each).
- **Library check:**
  - `ModelDesign:SetSubjectIdentifier` at `Statistics/Decisions/ModelDesign.quorum:1169`, `AddRepeatedInput` at `:541`, `AddNumericalOutput` at `:238`, `Run(DataFrame)` at `:1741`.
  - `TestResult:GetFormalSummary` at `Results/TestResult.quorum:336`.
  - The result class is `CompareSeveralRelatedMeansFactorialResult` (`Results/Means/CompareSeveralRelatedMeansFactorialResult.quorum:50`); it has no single model significance.
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): both DOIs resolve, and authors, year, title, journal, volume, issue and pages match.
- **To verify (from memory):** the summaries of [1] and [2] as given.
- **Engage answers:**
  1. Practice (getting better at the tasks), fatigue or boredom, the time of day, eye strain building up.
  2. At least four orders, a Latin square, each used by 5 people: e.g. RB RD TB TD / RD TD RB TB / TB RB TD RD / TD TB RD RB (each condition once in each position; a balanced Latin square also balances which condition follows which).
  3. Different but matched passages and typing texts for each condition, assigned so each text appears equally often in each condition.
  4. Each person serves as their own comparison, removing differences between people from the error. The trade-off: order and carryover effects, and more time per person.
  - Discussion: examine each condition's distribution, or the residuals, for skew and outliers. Partial η² leaves out the differences between people, so it comes out larger than effects from between-subjects studies; ηG² is comparable across designs ([1], [2]).
- **Second pass (2026-12-01):** defined MS in words after the equations. Updated stale line numbers.
- **Data table (2026-12-01):** the page now shows TaskAndLighting.csv (80 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
