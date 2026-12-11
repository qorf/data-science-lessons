# Comparing Related Means of Several Outputs: Multivariate Repeated Measures

## Overview

Sometimes the same people are measured on several outputs at several times, such as accuracy and speed at three practice sessions. A **multivariate repeated measures analysis of variance** asks whether the outputs, taken together, change over the repeated measurements. Quorum runs it when a design has two or more numerical outputs, a subject identifier and one repeated input, with no categorical input.

### Goals

- Name the test both ways: comparing related means of several outputs, and the one-way multivariate repeated measures analysis of variance.
- Explain why measuring the same people again changes which variation the test compares against.
- Run the test with a subject identifier and a repeated input, and read its formal summary.
- Predict what the system chooses when a design adds groups as well, and explain its answer.

## Warm up

Twenty people practice a task three times, and each time their accuracy and their speed are measured. Accuracy might rise while speed stays the same, or both might rise. Why would it matter that the same 20 people are measured every time?

### Vocabulary

```csv
Term,Definition
Subject,"One person (or thing) measured several times; the subject identifier column names them."
Repeated input,"An input whose levels are measured on the same subjects, such as time."
Within-subjects,"Comparing a subject with themselves, so differences between people drop out."
Multivariate sphericity,"An assumption that the outputs vary together in the same way across every comparison of times."
Pillai's trace,"A MANOVA statistic, from 0 up to the smaller of the number of outputs and the number of times minus one, reporting how much of the outputs' variation an effect explains."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
SetSubjectIdentifier,"design:SetSubjectIdentifier(""person"")","Names the column that says which subject each row belongs to."
AddRepeatedInput,"design:AddRepeatedInput(""time"")","Names an input whose levels are measured on the same subjects."
AddNumericalOutput,"design:AddNumericalOutput(""accuracy"")","Names a column being measured; call it once for each output."
GetFormalSummary,output result:GetFormalSummary(),"Gives the result as a write-up in the style of the American Psychological Association (APA)."
```

## Explore

### What the Test Is

The test compares the means of several outputs across repeated measurements of the same subjects. Its technical name is the **one-way multivariate repeated measures analysis of variance**. It has no single inventor; Ralph O'Brien and Mary Kaiser's primer is a standard reference for analyzing repeated measures with MANOVA [1]. There are two common versions when there are several outputs. Quorum's version treats each person as a block and compares the time effect with the variation left within persons, which is what R does with a MANOVA that has an error term for each person. D. Roland Thomas described this approach in 1983 [2], and Robert Boik showed in 1988 that it is valid only under **multivariate sphericity** [3]. Quorum doesn't check that assumption. The other version, the **doubly multivariate** analysis, tests the differences between times directly and doesn't need the assumption, at the cost of fewer degrees of freedom [3].

### The Equations

The analysis builds a matrix **H** of the variation between the times' means and a matrix **E** of the variation within persons, after each person's own average is taken out. Pillai's trace adds up the eigenvalues λᵢ of **HE**⁻¹, each turned into a share:

<math display="block">
  <mi>V</mi><mo>=</mo>
  <munder><mo>∑</mo><mi>i</mi></munder>
  <mfrac>
    <msub><mi>λ</mi><mi>i</mi></msub>
    <mrow><mn>1</mn><mo>+</mo><msub><mi>λ</mi><mi>i</mi></msub></mrow>
  </mfrac>
</math>

Each eigenvalue measures one direction in which the outputs change over time, relative to how much they vary within persons. With s = min(p, t − 1), for p outputs and t times, V becomes an F statistic with df₁ and df₂ degrees of freedom:

<math display="block">
  <mi>F</mi><mo>=</mo>
  <mfrac><mi>V</mi><mrow><mi>s</mi><mo>−</mo><mi>V</mi></mrow></mfrac>
  <mo>×</mo>
  <mfrac><msub><mi>df</mi><mn>2</mn></msub><msub><mi>df</mi><mn>1</mn></msub></mfrac>
</math>

### Running It

The data set OutcomesOverTime is imaginary: 20 people, each measured at three times (`Time1`, `Time2`, `Time3`) on `accuracy` and `speed`, one row for each person at each time. It also has a `group` column, which this design leaves out.

<details>
<summary>The data: OutcomesOverTime.csv, 60 rows, columns person, group, time, accuracy and speed</summary>
<div role="region" aria-label="OutcomesOverTime data table" tabindex="0" style="max-height: 20em; overflow: auto;">
<table>
<caption>OutcomesOverTime.csv (imaginary): 60 rows</caption>
<thead><tr><th scope="col">person</th><th scope="col">group</th><th scope="col">time</th><th scope="col">accuracy</th><th scope="col">speed</th></tr></thead>
<tbody>
<tr><td>P01</td><td>Trained</td><td>Time1</td><td>66.6</td><td>45.5</td></tr>
<tr><td>P01</td><td>Trained</td><td>Time2</td><td>71.9</td><td>41.5</td></tr>
<tr><td>P01</td><td>Trained</td><td>Time3</td><td>79.3</td><td>53</td></tr>
<tr><td>P02</td><td>Trained</td><td>Time1</td><td>65.7</td><td>41.9</td></tr>
<tr><td>P02</td><td>Trained</td><td>Time2</td><td>73.8</td><td>39.4</td></tr>
<tr><td>P02</td><td>Trained</td><td>Time3</td><td>77.8</td><td>45.6</td></tr>
<tr><td>P03</td><td>Trained</td><td>Time1</td><td>62.8</td><td>34.1</td></tr>
<tr><td>P03</td><td>Trained</td><td>Time2</td><td>62.1</td><td>40.5</td></tr>
<tr><td>P03</td><td>Trained</td><td>Time3</td><td>70.8</td><td>43.9</td></tr>
<tr><td>P04</td><td>Trained</td><td>Time1</td><td>46.8</td><td>41.3</td></tr>
<tr><td>P04</td><td>Trained</td><td>Time2</td><td>51.6</td><td>47.7</td></tr>
<tr><td>P04</td><td>Trained</td><td>Time3</td><td>59.4</td><td>52.9</td></tr>
<tr><td>P05</td><td>Trained</td><td>Time1</td><td>68.4</td><td>49.6</td></tr>
<tr><td>P05</td><td>Trained</td><td>Time2</td><td>78.5</td><td>50.1</td></tr>
<tr><td>P05</td><td>Trained</td><td>Time3</td><td>87.6</td><td>55.9</td></tr>
<tr><td>P06</td><td>Trained</td><td>Time1</td><td>55.1</td><td>46.8</td></tr>
<tr><td>P06</td><td>Trained</td><td>Time2</td><td>70.1</td><td>41.7</td></tr>
<tr><td>P06</td><td>Trained</td><td>Time3</td><td>72.9</td><td>52.2</td></tr>
<tr><td>P07</td><td>Trained</td><td>Time1</td><td>61.1</td><td>35.1</td></tr>
<tr><td>P07</td><td>Trained</td><td>Time2</td><td>60.7</td><td>38</td></tr>
<tr><td>P07</td><td>Trained</td><td>Time3</td><td>64.6</td><td>41.4</td></tr>
<tr><td>P08</td><td>Trained</td><td>Time1</td><td>72.3</td><td>36.9</td></tr>
<tr><td>P08</td><td>Trained</td><td>Time2</td><td>74.4</td><td>38.7</td></tr>
<tr><td>P08</td><td>Trained</td><td>Time3</td><td>81.2</td><td>49.6</td></tr>
<tr><td>P09</td><td>Trained</td><td>Time1</td><td>48.6</td><td>42.8</td></tr>
<tr><td>P09</td><td>Trained</td><td>Time2</td><td>60.2</td><td>48</td></tr>
<tr><td>P09</td><td>Trained</td><td>Time3</td><td>61.1</td><td>54.7</td></tr>
<tr><td>P10</td><td>Trained</td><td>Time1</td><td>57.1</td><td>48.8</td></tr>
<tr><td>P10</td><td>Trained</td><td>Time2</td><td>61.1</td><td>41.4</td></tr>
<tr><td>P10</td><td>Trained</td><td>Time3</td><td>71.3</td><td>56.2</td></tr>
<tr><td>P11</td><td>Untrained</td><td>Time1</td><td>67.2</td><td>40.4</td></tr>
<tr><td>P11</td><td>Untrained</td><td>Time2</td><td>67.7</td><td>42</td></tr>
<tr><td>P11</td><td>Untrained</td><td>Time3</td><td>73.5</td><td>40</td></tr>
<tr><td>P12</td><td>Untrained</td><td>Time1</td><td>68.9</td><td>34.5</td></tr>
<tr><td>P12</td><td>Untrained</td><td>Time2</td><td>73.4</td><td>42.2</td></tr>
<tr><td>P12</td><td>Untrained</td><td>Time3</td><td>74.2</td><td>40.6</td></tr>
<tr><td>P13</td><td>Untrained</td><td>Time1</td><td>66.8</td><td>44.3</td></tr>
<tr><td>P13</td><td>Untrained</td><td>Time2</td><td>70.8</td><td>40.7</td></tr>
<tr><td>P13</td><td>Untrained</td><td>Time3</td><td>70.7</td><td>41.1</td></tr>
<tr><td>P14</td><td>Untrained</td><td>Time1</td><td>58.1</td><td>49.1</td></tr>
<tr><td>P14</td><td>Untrained</td><td>Time2</td><td>61</td><td>44.4</td></tr>
<tr><td>P14</td><td>Untrained</td><td>Time3</td><td>59.3</td><td>44.7</td></tr>
<tr><td>P15</td><td>Untrained</td><td>Time1</td><td>50.8</td><td>35.2</td></tr>
<tr><td>P15</td><td>Untrained</td><td>Time2</td><td>59.9</td><td>43.4</td></tr>
<tr><td>P15</td><td>Untrained</td><td>Time3</td><td>62.8</td><td>46.6</td></tr>
<tr><td>P16</td><td>Untrained</td><td>Time1</td><td>56</td><td>31.4</td></tr>
<tr><td>P16</td><td>Untrained</td><td>Time2</td><td>58</td><td>37.3</td></tr>
<tr><td>P16</td><td>Untrained</td><td>Time3</td><td>60</td><td>34.1</td></tr>
<tr><td>P17</td><td>Untrained</td><td>Time1</td><td>57.1</td><td>38.7</td></tr>
<tr><td>P17</td><td>Untrained</td><td>Time2</td><td>63.2</td><td>44.1</td></tr>
<tr><td>P17</td><td>Untrained</td><td>Time3</td><td>62.1</td><td>44.8</td></tr>
<tr><td>P18</td><td>Untrained</td><td>Time1</td><td>64.3</td><td>37.4</td></tr>
<tr><td>P18</td><td>Untrained</td><td>Time2</td><td>64.1</td><td>43.5</td></tr>
<tr><td>P18</td><td>Untrained</td><td>Time3</td><td>64</td><td>42.1</td></tr>
<tr><td>P19</td><td>Untrained</td><td>Time1</td><td>46.6</td><td>37.8</td></tr>
<tr><td>P19</td><td>Untrained</td><td>Time2</td><td>45.3</td><td>43.1</td></tr>
<tr><td>P19</td><td>Untrained</td><td>Time3</td><td>48.4</td><td>38.4</td></tr>
<tr><td>P20</td><td>Untrained</td><td>Time1</td><td>69.3</td><td>34.9</td></tr>
<tr><td>P20</td><td>Untrained</td><td>Time2</td><td>73.1</td><td>35.2</td></tr>
<tr><td>P20</td><td>Untrained</td><td>Time3</td><td>74.1</td><td>42.5</td></tr>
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
frame:Load("OutcomesOverTime.csv")
ModelDesign design
design:SetSubjectIdentifier("person")
design:AddRepeatedInput("time")
design:AddNumericalOutput("accuracy")
design:AddNumericalOutput("speed")
TestResult result = design:Run(frame)
output result:GetFormalSummary()
```

The output lists each output's mean at each time, then reports the test:

> The effect of time on the outputs together was significant by Pillai's trace, V = 0.70, F(4, 76) = 10.30, p < .001.

Here V is Pillai's trace, and F(4, 76) is the F statistic with 4 and 76 degrees of freedom. By hand: s = min(2, 2) = 2, so F ≈ 0.703 / (2 − 0.703) × 76 / 4 ≈ 10.30. Both outputs rose on average: accuracy from 60.48 to 68.76, and speed from 40.33 to 46.02.

## Engage

The goal of this activity is to predict what the system chooses when a design changes, and to explain its choice. Work in pairs, in the block editor, starting from the program above.

1. The data set's `group` column says whether each person was trained. Before changing anything, predict: if the design adds `group` as a categorical input, what test will the system choose? Write your prediction down.
2. Add one step after `SetSubjectIdentifier`: `design:AddCategoricalInput("group")`. Run it.
3. Compare the output with your prediction. Using the words of the output's explanation, say why the system made the choice it did.
4. The output suggests other ways to answer the question. For each one, write the question it answers, and what it can't answer that the original question asked.
5. Remove the step you added. Discuss: in the program without `group`, half the people were trained and half weren't. Does leaving `group` out change what the time effect means?

## Wrap up

A multivariate repeated measures analysis tests whether several outputs change together over repeated measurements of the same people. Quorum's version assumes multivariate sphericity, and it has no test yet for designs with groups as well. What would you report alongside the result so that a reader knows which version ran?

Next: [Summarizing Many Variables: Principal Component Analysis](../Components/PrincipalComponentAnalysis.md).

## References

1. O'Brien, R. G., & Kaiser, M. K. (1985). [MANOVA method for analyzing repeated measures designs: An extensive primer](https://doi.org/10.1037/0033-2909.97.2.316). *Psychological Bulletin, 97*(2), 316–333.
2. Thomas, D. R. (1983). [Univariate repeated measures techniques applied to multivariate data](https://doi.org/10.1007/BF02293686). *Psychometrika, 48*(3), 451–464.
3. Boik, R. J. (1988). [The mixed model for multivariate repeated measures: Validity conditions and an approximate test](https://doi.org/10.1007/BF02294401). *Psychometrika, 53*(4), 469–486.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Multivariate/CompareRelatedMeansOfSeveralOutputsExample.quorum`, data `StudentChoices/Data/OutcomesOverTime.csv` (README row 34: 20 people in two groups at three times). The page's code is that example's `Run` action without its class, with `OutcomesOverTime.csv` as the path. The Engage change is quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Choices/NoTestMultivariateMixedExample.quorum`.
- **Output:** the quoted sentence is copied from the StudentChoices log ([17/79]). Hand calculation: V = 0.702867, s = 2, df1 = 4, df2 = 76: 0.702867 / 1.297133 × 19 = 10.295. The means are from the same log entry.
- **Mismatch with R, an important one.** R's reference (`References/Multivariate/CompareRelatedMeansOfSeveralOutputsExample.txt`) gives two analyses:
  - the doubly multivariate test (Hotelling's T² on the four differences from Time1): Pillai = 0.757, F(4, 16) = 12.48, p = 8.5e-05;
  - the "multivariate mixed-model approach (manova with Error(person); assumes multivariate sphericity)": Pillai = 0.70287, F(4, 76) = 10.295, p = 1.03e-06.
  - Quorum's numbers match the second exactly, so Quorum runs the multivariate mixed model. It runs no check of multivariate sphericity, and the formal summary doesn't say which version ran. The page states this, since a student comparing with SPSS or a textbook's doubly multivariate result would get different degrees of freedom. The library team may want to name the version in the formal summary, add a check, or switch the default.
- **Known limit shown on the page:** a multivariate mixed design has no test. The Engage task leads students into it; the output there is the "Choice" text in the StudentChoices log [18/79]: "Several outputs compared across groups and repeated measurements together (a multivariate mixed design) aren't in the standard library yet; compare them across the groups or across the repeated measurements alone, or test each output with a mixed ANOVA." The stop is at `TestChooser.quorum:581–583`.
- **Library check:**
  - `ModelDesign:SetSubjectIdentifier` `:1169`, `AddRepeatedInput` `:541`, `AddNumericalOutput` `:238`, `AddCategoricalInput` `:428`, `Run` `:1741`.
  - `TestResult:GetFormalSummary` `Results/TestResult.quorum:336`.
  - Result class `CompareRelatedMeansOfSeveralOutputsResult` (`Results/Multivariate/CompareRelatedMeansOfSeveralOutputsResult.quorum:46`), built at `TestRunner.quorum:1835–1836`; its class comment calls it the "one-way repeated measures MANOVA" and gives Pillai's trace as the model significance.
  - The Pillai F formula is the library's (`quorum-language/.../Statistics/Tests/CompareMeans.quorum:1568–1571`).
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): all three DOIs resolve; authors, year, title, journal, volume, issue and full page ranges match.
- **To verify (from memory):**
  - That Thomas (1983) introduced the multivariate mixed model and that Boik (1988) gives multivariate sphericity as its validity condition and compares it with the doubly multivariate approach. The titles support this; the content claims are from memory.
  - The given names Ralph, Mary, Roland and Robert.
  - That O'Brien and Kaiser's primer covers several outputs (it is cited only as the standard reference for the MANOVA approach to repeated measures).
- **Engage kind:** change the code.
- **Engage answers:**
  1–3. The system chooses no test. The Choice text says a multivariate mixed design (several outputs, groups and repeated measurements together) isn't in the library yet.
  4. (a) Across the repeated measurements alone (this page's design): does the pair of outputs change over time, ignoring group; it can't say whether the change differs by group. (b) Across the groups alone (for example one time, or each person's average): do groups differ; it can't say anything about change over time. (c) A mixed ANOVA for each output: answers the group-by-time question, but for one output at a time, with more tests and no joint test.
  5. Yes: the time effect is now averaged over trained and untrained people. The data README says change is faster in one group, so the average change describes neither group exactly.
- **Second pass (2026-12-01):** the vocabulary gave Pillai's trace a range of "up to the number of comparisons"; its maximum is s = min(outputs, times − 1). Updated stale line numbers.
- **Data table (2026-12-01):** the page now shows OutcomesOverTime.csv (60 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
