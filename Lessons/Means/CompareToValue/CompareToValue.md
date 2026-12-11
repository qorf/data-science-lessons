# Comparing a Mean to a Value: the One-Sample t-test

## Overview

A **one-sample t-test** asks whether a group's average differs from a fixed value by more than chance would explain. Quorum runs it when a design has one numerical output, no inputs, and a value to compare with, set with `SetComparisonValue` (0 if it isn't set).

### Goals

- Name the test both ways: comparing a mean to a value, and the one-sample t-test.
- Read the t statistic as the distance between a mean and a value, measured in standard errors.
- Run the test with a comparison value, and read its formal summary.
- Notice when skewed data makes the mean a poor summary, and what to try instead.

## Warm up

A health guide says students should sleep 8 hours a night. Forty students average 7.45 hours. Is that far enough below 8 to say these students sleep less than the guide says? Would your answer change if only 4 students had been asked?

### Vocabulary

```csv
Term,Definition
Mean,"The average: add the values and divide by how many there are."
Standard deviation,"How spread out the values are around their mean."
Standard error,"How much a sample's mean would vary from sample to sample: the standard deviation divided by the square root of the sample size."
Comparison value,"The fixed value the mean is tested against, such as 8 hours."
t statistic,"The difference between the mean and the comparison value divided by the standard error."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
AddNumericalOutput,"design:AddNumericalOutput(""hours"")","Names the column being measured."
SetComparisonValue,design:SetComparisonValue(8),"Sets the fixed value the mean is compared with."
Run,TestResult result = design:Run(frame),"Chooses the test that fits the design and the data, runs it, and returns the result."
GetFormalSummary,output result:GetFormalSummary(),"Gives the result as a write-up in the style of the American Psychological Association (APA)."
```

## Explore

### What the Test Is

The test compares one mean with a fixed value. Its technical name is the **one-sample t-test**. It is the problem William Sealy Gosset, publishing as "Student", set out to solve in 1908: how far the mean of a small sample can stray from the true mean when the spread also has to be estimated from the sample [1]. Because the test is built on the mean, a few extreme values can pull it far from a typical value. Frank Wilcoxon's 1945 rank-based tests [2] are the usual alternative when that happens; the ranked version of this test has its own page.

### The Equations

For a sample mean x̄, a comparison value μ₀, a standard deviation s, and a sample size n:

<math display="block">
  <mi>t</mi><mo>=</mo>
  <mfrac>
    <mrow><mover><mi>x</mi><mo>¯</mo></mover><mo>−</mo><msub><mi>μ</mi><mn>0</mn></msub></mrow>
    <mrow><mi>s</mi><mo>/</mo><msqrt><mi>n</mi></msqrt></mrow>
  </mfrac>
  <mo>,</mo><mspace width="1em"/>
  <mi>df</mi><mo>=</mo><mi>n</mi><mo>−</mo><mn>1</mn>
</math>

Cohen's d gives the same distance in standard deviations rather than standard errors, so it doesn't grow with the sample size:

<math display="block">
  <mi>d</mi><mo>=</mo>
  <mfrac>
    <mrow><mover><mi>x</mi><mo>¯</mo></mover><mo>−</mo><msub><mi>μ</mi><mn>0</mn></msub></mrow>
    <mi>s</mi>
  </mfrac>
</math>

### Running It

The data set SleepHours is imaginary: the nightly `hours` of sleep of 40 students. The design has an output and a comparison value, and no input.

<details>
<summary>The data: SleepHours.csv, 40 rows, columns student and hours</summary>
<div role="region" aria-label="SleepHours data table" tabindex="0" style="max-height: 20em; overflow: auto;">
<table>
<caption>SleepHours.csv (imaginary): 40 rows</caption>
<thead><tr><th scope="col">student</th><th scope="col">hours</th></tr></thead>
<tbody>
<tr><td>S01</td><td>6.4</td></tr>
<tr><td>S02</td><td>6.1</td></tr>
<tr><td>S03</td><td>8.1</td></tr>
<tr><td>S04</td><td>6.8</td></tr>
<tr><td>S05</td><td>7.8</td></tr>
<tr><td>S06</td><td>7.3</td></tr>
<tr><td>S07</td><td>6.1</td></tr>
<tr><td>S08</td><td>6.8</td></tr>
<tr><td>S09</td><td>6.9</td></tr>
<tr><td>S10</td><td>7.3</td></tr>
<tr><td>S11</td><td>7.3</td></tr>
<tr><td>S12</td><td>7.9</td></tr>
<tr><td>S13</td><td>8</td></tr>
<tr><td>S14</td><td>7.6</td></tr>
<tr><td>S15</td><td>8.8</td></tr>
<tr><td>S16</td><td>7.6</td></tr>
<tr><td>S17</td><td>8.1</td></tr>
<tr><td>S18</td><td>6.7</td></tr>
<tr><td>S19</td><td>6</td></tr>
<tr><td>S20</td><td>7.1</td></tr>
<tr><td>S21</td><td>7.5</td></tr>
<tr><td>S22</td><td>6.8</td></tr>
<tr><td>S23</td><td>5.9</td></tr>
<tr><td>S24</td><td>9.2</td></tr>
<tr><td>S25</td><td>6.2</td></tr>
<tr><td>S26</td><td>6.7</td></tr>
<tr><td>S27</td><td>8</td></tr>
<tr><td>S28</td><td>7.1</td></tr>
<tr><td>S29</td><td>9</td></tr>
<tr><td>S30</td><td>6.9</td></tr>
<tr><td>S31</td><td>7.1</td></tr>
<tr><td>S32</td><td>8.3</td></tr>
<tr><td>S33</td><td>7.1</td></tr>
<tr><td>S34</td><td>9.1</td></tr>
<tr><td>S35</td><td>7.7</td></tr>
<tr><td>S36</td><td>8.8</td></tr>
<tr><td>S37</td><td>7.7</td></tr>
<tr><td>S38</td><td>8.9</td></tr>
<tr><td>S39</td><td>6.8</td></tr>
<tr><td>S40</td><td>8.6</td></tr>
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
frame:Load("SleepHours.csv")
ModelDesign design
design:AddNumericalOutput("hours")
design:SetComparisonValue(8)
TestResult result = design:Run(frame)
output result:GetFormalSummary()
```

Its output begins with a check of whether the hours are roughly normal, then reports the test:

> The mean of hours (M = 7.45) was significantly lower than 8.00, t(39) = 3.78, p < .001, mean difference = 0.55, 95% CI [0.25, 0.84], d = 0.60, 95% CI [0.26, 0.93].

Here M is the mean, 39 is the degrees of freedom (40 − 1), CI is a confidence interval, and d is Cohen's d. The summary gives the size of t and says the direction in words ("lower"); some tools print t = −3.78 instead. By hand: the standard error is 0.916 / √40 ≈ 0.145, so t ≈ 0.548 / 0.145 ≈ 3.78.

## Engage

The goal of this activity is to find out what happens when the data are skewed. Work in pairs, in the block editor, and write your predictions on paper first.

The data set WaitTimes is imaginary: 50 waits, in `minutes`, at a help desk. Most waits are short, but two are very long. The question is whether the typical wait is 6 minutes.

<details>
<summary>The data: WaitTimes.csv, 50 rows, columns ticket and minutes</summary>
<div role="region" aria-label="WaitTimes data table" tabindex="0" style="max-height: 20em; overflow: auto;">
<table>
<caption>WaitTimes.csv (imaginary): 50 rows</caption>
<thead><tr><th scope="col">ticket</th><th scope="col">minutes</th></tr></thead>
<tbody>
<tr><td>T01</td><td>4.4</td></tr>
<tr><td>T02</td><td>1.3</td></tr>
<tr><td>T03</td><td>2</td></tr>
<tr><td>T04</td><td>14.6</td></tr>
<tr><td>T05</td><td>17.4</td></tr>
<tr><td>T06</td><td>10.6</td></tr>
<tr><td>T07</td><td>3.5</td></tr>
<tr><td>T08</td><td>4.2</td></tr>
<tr><td>T09</td><td>3.3</td></tr>
<tr><td>T10</td><td>1.4</td></tr>
<tr><td>T11</td><td>4.3</td></tr>
<tr><td>T12</td><td>3.3</td></tr>
<tr><td>T13</td><td>3.2</td></tr>
<tr><td>T14</td><td>1.5</td></tr>
<tr><td>T15</td><td>4.6</td></tr>
<tr><td>T16</td><td>5.7</td></tr>
<tr><td>T17</td><td>3.5</td></tr>
<tr><td>T18</td><td>5.6</td></tr>
<tr><td>T19</td><td>3.2</td></tr>
<tr><td>T20</td><td>4.5</td></tr>
<tr><td>T21</td><td>3.2</td></tr>
<tr><td>T22</td><td>3.4</td></tr>
<tr><td>T23</td><td>4.4</td></tr>
<tr><td>T24</td><td>3.7</td></tr>
<tr><td>T25</td><td>6.3</td></tr>
<tr><td>T26</td><td>0.5</td></tr>
<tr><td>T27</td><td>4.9</td></tr>
<tr><td>T28</td><td>7.7</td></tr>
<tr><td>T29</td><td>4.3</td></tr>
<tr><td>T30</td><td>8.6</td></tr>
<tr><td>T31</td><td>85.5</td></tr>
<tr><td>T32</td><td>2.6</td></tr>
<tr><td>T33</td><td>62</td></tr>
<tr><td>T34</td><td>2.7</td></tr>
<tr><td>T35</td><td>11.5</td></tr>
<tr><td>T36</td><td>9.3</td></tr>
<tr><td>T37</td><td>11.9</td></tr>
<tr><td>T38</td><td>5.3</td></tr>
<tr><td>T39</td><td>2.7</td></tr>
<tr><td>T40</td><td>6.1</td></tr>
<tr><td>T41</td><td>6.2</td></tr>
<tr><td>T42</td><td>2.1</td></tr>
<tr><td>T43</td><td>5.4</td></tr>
<tr><td>T44</td><td>9.1</td></tr>
<tr><td>T45</td><td>2.4</td></tr>
<tr><td>T46</td><td>2.7</td></tr>
<tr><td>T47</td><td>4.1</td></tr>
<tr><td>T48</td><td>1.7</td></tr>
<tr><td>T49</td><td>2.4</td></tr>
<tr><td>T50</td><td>2.4</td></tr>
</tbody>
</table>
</div>
</details>

1. Change the starting program in three steps: load `WaitTimes.csv`, name `minutes` as the output, and set the comparison value to 6.
2. Before running it, predict: which test will Quorum choose? Will the normality check pass? Will the test find a difference from 6?
3. Run it. Read the "Choice" text with `output result:GetChoice():ToText()`. Did the shape of the data change which test ran?
4. The output gives the mean. The median of these waits is 4.25 minutes. Which number better describes a typical wait, and why are they so far apart?

Then discuss:
- The normality check failed, but the t-test still ran. Is its answer wrong, or only answering a question nobody asked (about the mean, when you care about the typical wait)?
- The ranked version of this test, on its own page, finds that the waits tend to fall below 6 (p = .043) when this test finds no difference (p = .391). The p < .05 cut-off is a convention. What would you report so that a reader can judge both answers?

## Wrap up

A one-sample t-test compares a mean with a fixed value, measuring the distance in standard errors. It works well when the mean describes the data well. When would you choose a different summary than the mean before testing anything?

Next: [Comparing Two Means: Welch's t-test](../Means/CompareTwoMeans.md).

## References

1. Student [W. S. Gosset]. (1908). [The probable error of a mean](https://doi.org/10.2307/2331554). *Biometrika, 6*(1), 1–25.
2. Wilcoxon, F. (1945). [Individual comparisons by ranking methods](https://doi.org/10.2307/3001968). *Biometrics Bulletin, 1*(6), 80–83.

---

## Review notes (not part of the page)

- **Source examples:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Means/CompareToValueExample.quorum` (data `StudentChoices/Data/SleepHours.csv`) and the boundary `CompareToValueSkewedExample.quorum` (data `WaitTimes.csv`), used in Engage. The page's code is `CompareToValueExample`'s `Run` action without its class, as a top-level program.
- **Output:** the quoted sentence is copied from the StudentChoices log ([1/79]), re-checked against the log regenerated 2026-11-30 20:39 (unchanged). It matches R's reference (`References/Means/CompareToValueExample.txt`: t = −3.780, df = 39, p = 0.00052, mean difference = −0.548, d = −0.598). The formal summary prints |t| with the direction in words; R and the key numbers in the log print the negative t. I checked the hand calculation from the CSV: mean 7.4525, SD 0.9160, standard error 0.1448, t = −3.7804.
- **Log oddity:** `mean difference = NaN` in the key numbers for [1/79] and [2/79] was fixed 2026-11-30; the 2026-11-30 20:39 log gives −0.5475 for [1], matching R.
- **Engage numbers:** [2/79] (WaitTimes): Shapiro-Wilk W = .39, p < .001; "did not differ significantly from 6.00, t(49) = 0.87, p = .391"; R agrees (t = 0.866, p = 0.391; mean 7.744, median 4.25). The ranked test's p = .043 and its direction ("tended to fall significantly below 6.00", worded so since the fix of 2026-11-30) are from Log [20/79] (`CompareRanksToValueSkewedExample`).
- **Library check:**
  - `ModelDesign:AddNumericalOutput` at `Statistics/Decisions/ModelDesign.quorum:238`, `SetComparisonValue` at `:1211`, `Run(DataFrame)` at `:1741`.
  - `TestResult:GetFormalSummary` at `Results/TestResult.quorum:336`, `GetChoice` at `:267`; `TestChoice:ToText` at `Statistics/Decisions/TestChoice.quorum:100`.
  - The result class is `CompareToMeanResult` (`Results/Means/CompareToMeanResult.quorum:44`), "the result of the one-sample t-test".
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): both DOIs resolve, and authors, year, title, journal, volume and issue match. Crossref gives only first pages for [1] and [2]; their last pages (25, 83) are from memory.
- **To verify (from memory):** that the one-sample case is the problem Gosset's 1908 paper set out to solve (the paper's z is the mean's deviation divided by the sample standard deviation; the modern t form came later).
- **Engage answers:**
  2–3. The same one-sample t-test: the Choice text says the design (one numerical output, a comparison value) decides it; the data's shape doesn't. The normality check fails (W = .39, p < .001); the test finds no difference (p = .391).
  4. The median: two very long waits pull the mean (7.74) above 6 while most waits are below it.
  - Discussion: the t-test answers a question about the mean; with these data the mean isn't a typical wait. Reporting the median, the mean, both tests and the skew lets a reader judge.
- **Second pass (2026-12-01):** the overview now says the comparison value is 0 unless set (`ModelDesign.quorum:1211`). Updated stale line numbers.
- **Data table (2026-12-01):** the page now shows SleepHours.csv (40 rows), WaitTimes.csv (50 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
