# Predicting from Several Inputs: Multiple Linear Regression

## Overview

A **regression** predicts one numerical variable from others. With several inputs at once, it also says how much each input adds when the others are held fixed. Quorum runs a **multiple linear regression** when a design has one numerical output and two or more numerical inputs.

### Goals

- Name the test both ways: predicting from several inputs, and multiple linear regression by least squares.
- Read a coefficient as the change in the output for one unit of an input, with the other inputs held fixed.
- Run the test on a data set with a model design, and read its formal summary.
- Plan how to collect data so that a regression answers the question being asked.

## Warm up

A student's exam score might depend on hours studied, hours slept and practice tests taken, all at once. If students who study more also sleep less, how could you tell how much each one matters on its own?

### Vocabulary

```csv
Term,Definition
Prediction,"A value worked out from a formula, compared with the value actually measured."
Coefficient,"How much the prediction changes for one more unit of an input, with the other inputs held fixed."
Residual,"The measured value minus the predicted value."
R squared,"The share of the output's variation that the inputs together account for, from 0 to 1."
F statistic,"How much better the inputs predict than the mean alone, relative to the leftover error."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
AddNumericalInput,"design:AddNumericalInput(""sleep"")","Names a numerical column that may help predict the output. Two or more make a regression."
AddNumericalOutput,"design:AddNumericalOutput(""exam"")","Names the numerical column being predicted."
Run,TestResult result = design:Run(frame),"Chooses the test that fits the design and the data, runs it, and returns the result."
GetFormalSummary,output result:GetFormalSummary(),"Gives the result as a write-up in the style of the American Psychological Association (APA)."
```

## Explore

### What the Test Is

The test predicts one output from several inputs. Its technical name is **multiple linear regression by ordinary least squares**. Least squares chooses the line, or with several inputs the flat surface, that makes the squared residuals as small as possible. Adrien-Marie Legendre published it in 1805, and Carl Friedrich Gauss claimed to have used it earlier; Stephen Stigler examined that dispute [1]. Francis Galton gave regression its name in 1886, when he found that the children of very tall or very short parents tend to be closer to average height [2]. Udny Yule fitted several inputs at once by least squares in 1897 [3], and Ronald Fisher worked out in 1922 how the coefficients vary from sample to sample, which gives each one a t-test [4].

### The Equations

For k inputs x₁ to xₖ, the prediction ŷ is:

<math display="block">
  <mover><mi>y</mi><mo>^</mo></mover><mo>=</mo>
  <msub><mi>b</mi><mn>0</mn></msub><mo>+</mo>
  <msub><mi>b</mi><mn>1</mn></msub><msub><mi>x</mi><mn>1</mn></msub><mo>+</mo>
  <msub><mi>b</mi><mn>2</mn></msub><msub><mi>x</mi><mn>2</mn></msub><mo>+</mo><mo>⋯</mo><mo>+</mo>
  <msub><mi>b</mi><mi>k</mi></msub><msub><mi>x</mi><mi>k</mi></msub>
</math>

Here b₀ is the intercept, the prediction when every input is 0, and each other b is an input's coefficient. Least squares picks the b values that make the sum of squared residuals, ∑(y − ŷ)², as small as it can be. R² is 1 minus that sum divided by the sum of squared distances of y from its mean. The overall test, with n rows of data:

<math display="block">
  <mi>F</mi><mo>=</mo>
  <mfrac>
    <mrow><msup><mi>R</mi><mn>2</mn></msup><mo>/</mo><mi>k</mi></mrow>
    <mrow><mo>(</mo><mn>1</mn><mo>−</mo><msup><mi>R</mi><mn>2</mn></msup><mo>)</mo><mo>/</mo><mo>(</mo><mi>n</mi><mo>−</mo><mi>k</mi><mo>−</mo><mn>1</mn><mo>)</mo></mrow>
  </mfrac>
</math>

with k and n − k − 1 degrees of freedom.

### Running It

The data set StudyHabits is imaginary: 60 students, each with `hours` studied, hours of `sleep`, `practiceTests` taken and an `exam` score. The three habits are the inputs, and the exam score is the output.

<details>
<summary>The data: StudyHabits.csv, 60 rows, columns student, hours, sleep, practiceTests and exam</summary>
<div role="region" aria-label="StudyHabits data table" tabindex="0" style="max-height: 20em; overflow: auto;">
<table>
<caption>StudyHabits.csv (imaginary): 60 rows</caption>
<thead><tr><th scope="col">student</th><th scope="col">hours</th><th scope="col">sleep</th><th scope="col">practiceTests</th><th scope="col">exam</th></tr></thead>
<tbody>
<tr><td>S01</td><td>3.5</td><td>6.6</td><td>2</td><td>67</td></tr>
<tr><td>S02</td><td>16.5</td><td>6.8</td><td>3</td><td>88.4</td></tr>
<tr><td>S03</td><td>8.2</td><td>7</td><td>3</td><td>65.9</td></tr>
<tr><td>S04</td><td>4</td><td>5.4</td><td>3</td><td>62.3</td></tr>
<tr><td>S05</td><td>14.6</td><td>9.4</td><td>0</td><td>77.3</td></tr>
<tr><td>S06</td><td>10.8</td><td>5.2</td><td>2</td><td>83.9</td></tr>
<tr><td>S07</td><td>14.2</td><td>7</td><td>4</td><td>92.9</td></tr>
<tr><td>S08</td><td>10.5</td><td>8.2</td><td>4</td><td>89.8</td></tr>
<tr><td>S09</td><td>5.6</td><td>7.4</td><td>3</td><td>72.7</td></tr>
<tr><td>S10</td><td>19.1</td><td>6.5</td><td>3</td><td>89.4</td></tr>
<tr><td>S11</td><td>12.8</td><td>7</td><td>3</td><td>78.1</td></tr>
<tr><td>S12</td><td>4.8</td><td>7.3</td><td>3</td><td>69.4</td></tr>
<tr><td>S13</td><td>17.2</td><td>7.3</td><td>4</td><td>84.3</td></tr>
<tr><td>S14</td><td>2</td><td>7.6</td><td>2</td><td>70.6</td></tr>
<tr><td>S15</td><td>7.1</td><td>6.8</td><td>5</td><td>80</td></tr>
<tr><td>S16</td><td>4</td><td>6.7</td><td>2</td><td>57.6</td></tr>
<tr><td>S17</td><td>9.7</td><td>8.1</td><td>5</td><td>80.7</td></tr>
<tr><td>S18</td><td>15.9</td><td>7</td><td>2</td><td>96.7</td></tr>
<tr><td>S19</td><td>13.4</td><td>7.8</td><td>3</td><td>86.6</td></tr>
<tr><td>S20</td><td>6.1</td><td>7.6</td><td>3</td><td>73.5</td></tr>
<tr><td>S21</td><td>16.7</td><td>7.1</td><td>5</td><td>95.4</td></tr>
<tr><td>S22</td><td>10</td><td>5.9</td><td>3</td><td>72.4</td></tr>
<tr><td>S23</td><td>12.7</td><td>5.9</td><td>4</td><td>86.7</td></tr>
<tr><td>S24</td><td>10.6</td><td>6.7</td><td>1</td><td>81</td></tr>
<tr><td>S25</td><td>10.2</td><td>8.4</td><td>3</td><td>74.5</td></tr>
<tr><td>S26</td><td>9.4</td><td>5.5</td><td>3</td><td>77.2</td></tr>
<tr><td>S27</td><td>17.6</td><td>7.5</td><td>4</td><td>87.9</td></tr>
<tr><td>S28</td><td>10.9</td><td>6.3</td><td>3</td><td>77.7</td></tr>
<tr><td>S29</td><td>2.7</td><td>7.4</td><td>2</td><td>63.4</td></tr>
<tr><td>S30</td><td>12.1</td><td>7.9</td><td>2</td><td>79.4</td></tr>
<tr><td>S31</td><td>5.1</td><td>7.4</td><td>5</td><td>85</td></tr>
<tr><td>S32</td><td>18.2</td><td>6.2</td><td>2</td><td>76.5</td></tr>
<tr><td>S33</td><td>6.4</td><td>6.9</td><td>1</td><td>73.8</td></tr>
<tr><td>S34</td><td>5.9</td><td>6.2</td><td>5</td><td>59.1</td></tr>
<tr><td>S35</td><td>10.5</td><td>6.2</td><td>5</td><td>65.3</td></tr>
<tr><td>S36</td><td>3.1</td><td>8</td><td>3</td><td>69</td></tr>
<tr><td>S37</td><td>10.5</td><td>6.7</td><td>3</td><td>84.2</td></tr>
<tr><td>S38</td><td>6.6</td><td>6.2</td><td>5</td><td>71.8</td></tr>
<tr><td>S39</td><td>12.3</td><td>7.6</td><td>2</td><td>91.9</td></tr>
<tr><td>S40</td><td>5.5</td><td>8.5</td><td>3</td><td>80.2</td></tr>
<tr><td>S41</td><td>10.2</td><td>8.4</td><td>2</td><td>92.3</td></tr>
<tr><td>S42</td><td>11.7</td><td>6.4</td><td>7</td><td>90.2</td></tr>
<tr><td>S43</td><td>18.2</td><td>8.6</td><td>8</td><td>106.7</td></tr>
<tr><td>S44</td><td>3.2</td><td>7.2</td><td>2</td><td>66.8</td></tr>
<tr><td>S45</td><td>19.5</td><td>7.3</td><td>1</td><td>104.3</td></tr>
<tr><td>S46</td><td>11.3</td><td>7.5</td><td>7</td><td>80</td></tr>
<tr><td>S47</td><td>14.2</td><td>6</td><td>4</td><td>86.2</td></tr>
<tr><td>S48</td><td>5</td><td>6.5</td><td>2</td><td>84.2</td></tr>
<tr><td>S49</td><td>12</td><td>6.8</td><td>5</td><td>88.7</td></tr>
<tr><td>S50</td><td>4.1</td><td>9.5</td><td>2</td><td>81.2</td></tr>
<tr><td>S51</td><td>9.5</td><td>5.8</td><td>2</td><td>76.2</td></tr>
<tr><td>S52</td><td>18.8</td><td>7</td><td>3</td><td>89.7</td></tr>
<tr><td>S53</td><td>16.6</td><td>8.2</td><td>5</td><td>78.8</td></tr>
<tr><td>S54</td><td>10.1</td><td>7.3</td><td>4</td><td>79.9</td></tr>
<tr><td>S55</td><td>14</td><td>9.1</td><td>0</td><td>84.1</td></tr>
<tr><td>S56</td><td>15.1</td><td>7</td><td>2</td><td>85.7</td></tr>
<tr><td>S57</td><td>13.6</td><td>7.3</td><td>1</td><td>79.4</td></tr>
<tr><td>S58</td><td>7.4</td><td>6.9</td><td>2</td><td>67.3</td></tr>
<tr><td>S59</td><td>9.4</td><td>5.8</td><td>3</td><td>67.8</td></tr>
<tr><td>S60</td><td>18.7</td><td>6.8</td><td>2</td><td>95.2</td></tr>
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
frame:Load("StudyHabits.csv")
ModelDesign design
design:AddNumericalInput("hours")
design:AddNumericalInput("sleep")
design:AddNumericalInput("practiceTests")
design:AddNumericalOutput("exam")
TestResult result = design:Run(frame)
output result:GetFormalSummary()
```

Its output begins with each variable's mean (M) and standard deviation (SD), then reports the test:

> Together, hours, sleep and practiceTests significantly predicted exam, F(3, 56) = 25.67, p < .001, R² = .58, 95% CI [.38, .68], adjusted R² = .56. The coefficients were B = 1.52, SE = 0.19, 95% CI [1.14, 1.90], t(56) = 8.08, p < .001, for hours; B = 2.37, SE = 0.98, 95% CI [0.41, 4.34], t(56) = 2.42, p = .019, for sleep; and B = 0.84, SE = 0.58, 95% CI [-0.33, 2.00], t(56) = 1.44, p = .156, for practiceTests.

Here B is a coefficient, SE its standard error, and CI a confidence interval. Adjusted R² lowers R² a little for each input, since adding inputs can only raise R². By hand: F = (.579 / 3) / ((1 − .579) / 56) ≈ .193 / .0075 ≈ 25.7. The formal summary leaves out the intercept, b₀; Quorum's result holds it with the other coefficients, and here it is 44.36. With it, the prediction is exam ≈ 44.36 + 1.52 × hours + 2.37 × sleep + 0.84 × practiceTests. No check runs before the regression: nothing tests whether the residuals are normal, evenly spread, or follow a straight line.

## Engage

The goal of this activity is to design a study that a regression could answer well. Work in pairs, on paper or with index cards.

A school asks: "Does studying more raise exam scores, once sleep and practice tests are taken into account?" Plan a study to answer it. Write each decision on its own card:

1. **Measuring:** how will you measure hours studied, sleep and practice tests? What goes wrong if students report their own hours from memory?
2. **Choosing or assigning:** in the imaginary data, students chose how long to study. Could you instead assign study hours at random? What would random assignment let you claim that the regression on chosen hours can't?
3. **Independence:** regression treats each student as separate. What happens if many students study in the same group, or the data include the same student twice?
4. **Inputs:** which other variable might explain both study hours and exam scores, such as earlier grades? Would you add it as an input, and what would that change about what the hours coefficient means?
5. **Sample size:** the imaginary study has 60 students and 3 inputs. Would you want more or fewer students if you had 10 inputs? Why?
6. **Checking:** Quorum runs no check before this test. What would you examine in the residuals before trusting the result?

Then discuss:
- The output says "significant" when p < .05. That cut-off is a convention, not a law of nature. Practice tests had p = .156. Does that mean practice tests don't help?
- Suppose the hours coefficient stays at about 1.5 in your new study. How would you explain to a student what that number means for them?

## Wrap up

Multiple linear regression predicts one numerical output from several numerical inputs, and gives each input a coefficient with the others held fixed. Quorum chooses it for one numerical output and two or more numerical inputs. What can a regression tell you about each input, and what must the study's design add before it can tell you about cause?

Next: [Comparing Category Counts: the Chi-Squared Goodness-of-Fit Test](../Categories/GoodnessOfFit.md).

## References

1. Stigler, S. M. (1981). [Gauss and the invention of least squares](https://doi.org/10.1214/aos/1176345451). *The Annals of Statistics, 9*(3), 465–474.
2. Galton, F. (1886). [Regression towards mediocrity in hereditary stature](https://doi.org/10.2307/2841583). *The Journal of the Anthropological Institute of Great Britain and Ireland, 15*, 246–263.
3. Yule, G. U. (1897). [On the theory of correlation](https://doi.org/10.2307/2979746). *Journal of the Royal Statistical Society, 60*(4), 812–854.
4. Fisher, R. A. (1922). [The goodness of fit of regression formulae, and the distribution of regression coefficients](https://doi.org/10.2307/2341124). *Journal of the Royal Statistical Society, 85*(4), 597–612.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Correlation/RegressionExample.quorum`, data `StudentChoices/Data/StudyHabits.csv`. The page's code is its `Run` action as a top-level program.
- **Output:** the quoted sentences are copied from the StudentChoices log ([33/79]). They match R (`References/Correlation/RegressionExample.txt`: F = 25.668, df 3 and 56, p = 1.41e-10, R² = 0.5790, adjusted R² = 0.5564; hours 1.522, SE 0.188, t 8.078; sleep 2.373, SE 0.981, t 2.420, p 0.0188; practiceTests 0.836, SE 0.582, t 1.437, p 0.156; intercept 44.364). The confidence intervals for R² and the coefficients are not in the R file and are not checked. The intercept in the page's prediction is from the Log's key numbers (44.364), since the formal summary doesn't report it (`RegressionResult:ReportTest` skips it, `Results/Correlation/RegressionResult.quorum:131`); the page says so. It is available as `GetCoefficient("Intercept")` (`:74`).
- **No checks:** the Log shows no assumption check before the regression (no residual normality, equal spread or linearity check, and no check of how strongly the inputs are related to each other). The page says so in Running It and Engage step 6.
- **Library check:**
  - `ModelDesign:AddNumericalInput` `:179`, `AddNumericalOutput` `:238`, `Run` `:1741` (`Statistics/Decisions/ModelDesign.quorum`).
  - `TestResult:GetFormalSummary` `Results/TestResult.quorum:336`.
  - The result class is `RegressionResult` (`Results/Correlation/RegressionResult.quorum:50`), reported as "multiple linear regression" (`:199`); coefficients via `GetCoefficients` `:69`. Choice text at `TestChooser.quorum:535–536`. With only one numerical input the same design chooses Pearson's correlation instead (`TestChooser.quorum:530–533`), not a simple regression.
  - `RegressionResult` is now fitted by the library's general linear model (`Models/GeneralLinearModel.quorum`); the quoted output is unchanged by that move.
- **Engage answers:**
  1. Self-reports add error and may be biased (for example, overstating study time); error in an input tends to shrink its coefficient.
  2. Random assignment of hours would let the study claim that hours caused the change; with chosen hours, other differences between students may explain the relation.
  3. Grouped or repeated students break independence and make the p-values too small; a mixed model handles groups.
  4. Earlier grades could drive both; adding it changes the hours coefficient to "for students with the same earlier grades".
  5. More: each input costs a degree of freedom (n − k − 1) and more inputs make chance patterns easier to fit. (No specific rule of thumb is given on the page, since none was cited.)
  6. Residuals against predictions for curves and uneven spread; a normality check of the residuals; unusual points.
  - Discussion: p = .156 means the data didn't show a clear effect with the others held fixed; the interval [-0.33, 2.00] includes no effect and a sizable one.
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): every DOI resolves; authors, year, title, journal, volume and issue copied from Crossref. Crossref gives only first pages for [2], [3] and [4]; their last pages (263, 854, 612) are from memory. Crossref gives no issue for [2].
- **To verify (written from memory):** Legendre's 1805 publication and Gauss's claim (as Stigler describes them); Galton's finding about children's heights; Yule 1897 as the first multiple regression by least squares; Fisher 1922 as the source of the coefficients' t-tests. Legendre's and Gauss's own books are not cited (no stable link checked).
- **Second pass (2026-12-01):** Running It now says the formal summary leaves out the intercept and gives its value (44.36) instead of pointing to "the full output"; stale `path:line` citations updated (ModelDesign, TestChooser).
- **Data table (2026-12-01):** the page now shows StudyHabits.csv (60 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
