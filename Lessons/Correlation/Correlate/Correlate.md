# Correlation: Pearson's r

## Overview

A **correlation** asks how closely two numerical variables rise and fall together. Quorum runs one when a design has one numerical output and one numerical input. Unless told otherwise, Quorum computes **Pearson's r**, which measures how close the points come to a straight line.

### Goals

- Name the test both ways: correlating, and Pearson's product-moment correlation.
- Read r as a number from −1 to 1 that measures how well a straight line fits.
- Run the test on a data set with a model design, and read its formal summary.
- Decide when a single unusual point or a curve makes r misleading.

## Warm up

Students who study more hours tend to score higher on an exam, but not always. How would you put a number on "tend to"? What would a perfect relation be, and what would no relation be?

### Vocabulary

```csv
Term,Definition
Correlation,"How closely two variables rise and fall together."
Pearson's r,"A number from −1 to 1: 1 is a perfect rising line, −1 a perfect falling line, and 0 no straight-line relation."
Linear,"Following a straight line."
Outlier,"A value far from all the others."
p-value,"If the variables really weren't related, how often a correlation at least this strong would happen by chance."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
AddNumericalInput,"design:AddNumericalInput(""hours"")","Names a numerical column that may explain the output."
AddNumericalOutput,"design:AddNumericalOutput(""exam"")","Names the numerical column being measured."
Run,TestResult result = design:Run(frame),"Chooses the test that fits the design and the data, runs it, and returns the result."
GetFormalSummary,output result:GetFormalSummary(),"Gives the result as a write-up in the style of the American Psychological Association (APA)."
```

## Explore

### What the Test Is

The test correlates two variables. Its technical name is **Pearson's product-moment correlation**, written r. Francis Galton introduced the idea of "co-relation" while measuring the sizes of body parts, in a paper he read in 1888 and published in 1889 [1]. Karl Pearson gave the formula used today in 1895 [2]. Ronald Fisher worked out how r varies from sample to sample in 1915, which is what makes a p-value for it possible [3]. Frank Anscombe later showed that very different sets of points can share the same r, so r should never be read without examining the data [4].

### The Equations

For n pairs of values xᵢ and yᵢ, with means x̄ and ȳ:

<math display="block">
  <mi>r</mi><mo>=</mo>
  <mfrac>
    <mrow><mo>∑</mo><mo>(</mo><msub><mi>x</mi><mi>i</mi></msub><mo>−</mo><mover><mi>x</mi><mo>¯</mo></mover><mo>)</mo><mo>(</mo><msub><mi>y</mi><mi>i</mi></msub><mo>−</mo><mover><mi>y</mi><mo>¯</mo></mover><mo>)</mo></mrow>
    <msqrt>
      <mo>∑</mo><msup><mrow><mo>(</mo><msub><mi>x</mi><mi>i</mi></msub><mo>−</mo><mover><mi>x</mi><mo>¯</mo></mover><mo>)</mo></mrow><mn>2</mn></msup>
      <mo>∑</mo><msup><mrow><mo>(</mo><msub><mi>y</mi><mi>i</mi></msub><mo>−</mo><mover><mi>y</mi><mo>¯</mo></mover><mo>)</mo></mrow><mn>2</mn></msup>
    </msqrt>
  </mfrac>
</math>

The top adds up how far each pair is from the means, in the same direction or in opposite directions. The bottom scales that sum so r stays between −1 and 1. To test whether r differs from 0, it becomes a t statistic with n − 2 degrees of freedom:

<math display="block">
  <mi>t</mi><mo>=</mo>
  <mfrac>
    <mrow><mi>r</mi><msqrt><mi>n</mi><mo>−</mo><mn>2</mn></msqrt></mrow>
    <msqrt><mn>1</mn><mo>−</mo><msup><mi>r</mi><mn>2</mn></msup></msqrt>
  </mfrac>
</math>

### Running It

The data set StudyHabits is imaginary: 60 students, with the `hours` each studied and their `exam` score. The code below names each column's role and asks Quorum to run the test that fits.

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
design:AddNumericalOutput("exam")
TestResult result = design:Run(frame)
output result:GetFormalSummary()
```

Its output begins with each variable's mean (M) and standard deviation (SD), then reports the test:

> exam and hours were significantly positively correlated, r(58) = .72, p < .001, 95% CI [.58, .83].

Here the 58 in parentheses is the degrees of freedom (60 students minus 2), and CI is a confidence interval. By hand: t = .724 × √58 / √(1 − .724²) ≈ 5.51 / 0.69 ≈ 7.99. No check runs before a correlation: nothing tests whether the relation is a straight line or whether one point is pulling it.

## Engage

The goal of this activity is to find out what r cannot tell you. Work in pairs, in the block editor. Two other imaginary data sets come with the lessons:

- **OneOutlier:** columns `x` and `y`. Twenty-nine points have no clear relation, and one point is far from the rest.
- **CurvedRelation:** columns `day` and `size`. Size always grows from day to day, faster and faster.

Steps:

<details>
<summary>The data: OneOutlier.csv, 30 rows, columns x and y</summary>
<div role="region" aria-label="OneOutlier data table" tabindex="0" style="max-height: 20em; overflow: auto;">
<table>
<caption>OneOutlier.csv (imaginary): 30 rows</caption>
<thead><tr><th scope="col">x</th><th scope="col">y</th></tr></thead>
<tbody>
<tr><td>12.8</td><td>51.2</td></tr>
<tr><td>9.8</td><td>47.4</td></tr>
<tr><td>7.8</td><td>46</td></tr>
<tr><td>10.3</td><td>45.9</td></tr>
<tr><td>7.6</td><td>47.8</td></tr>
<tr><td>12.4</td><td>42.1</td></tr>
<tr><td>14.8</td><td>47.8</td></tr>
<tr><td>12.4</td><td>52.3</td></tr>
<tr><td>9.8</td><td>39.8</td></tr>
<tr><td>11.2</td><td>49</td></tr>
<tr><td>12.6</td><td>54.6</td></tr>
<tr><td>10.6</td><td>48.3</td></tr>
<tr><td>10.3</td><td>48.2</td></tr>
<tr><td>8.3</td><td>55.5</td></tr>
<tr><td>9.6</td><td>55.7</td></tr>
<tr><td>11.5</td><td>65.1</td></tr>
<tr><td>6.9</td><td>53.8</td></tr>
<tr><td>10.4</td><td>47</td></tr>
<tr><td>10.6</td><td>57.9</td></tr>
<tr><td>9.3</td><td>48</td></tr>
<tr><td>9.9</td><td>52.9</td></tr>
<tr><td>6.3</td><td>45.2</td></tr>
<tr><td>7.9</td><td>55.6</td></tr>
<tr><td>11.1</td><td>50.6</td></tr>
<tr><td>8.2</td><td>51.4</td></tr>
<tr><td>4.1</td><td>45.1</td></tr>
<tr><td>7.6</td><td>38.7</td></tr>
<tr><td>11.7</td><td>57</td></tr>
<tr><td>9.2</td><td>52.1</td></tr>
<tr><td>25</td><td>85</td></tr>
</tbody>
</table>
</div>
</details>

<details>
<summary>The data: CurvedRelation.csv, 40 rows, columns day and size</summary>
<div role="region" aria-label="CurvedRelation data table" tabindex="0" style="max-height: 20em; overflow: auto;">
<table>
<caption>CurvedRelation.csv (imaginary): 40 rows</caption>
<thead><tr><th scope="col">day</th><th scope="col">size</th></tr></thead>
<tbody>
<tr><td>1</td><td>1.3</td></tr>
<tr><td>2</td><td>1.8</td></tr>
<tr><td>3</td><td>1.4</td></tr>
<tr><td>4</td><td>2</td></tr>
<tr><td>5</td><td>2</td></tr>
<tr><td>6</td><td>2.8</td></tr>
<tr><td>7</td><td>2.9</td></tr>
<tr><td>8</td><td>4</td></tr>
<tr><td>9</td><td>4.8</td></tr>
<tr><td>10</td><td>5.5</td></tr>
<tr><td>11</td><td>6.8</td></tr>
<tr><td>12</td><td>7.3</td></tr>
<tr><td>13</td><td>8.9</td></tr>
<tr><td>14</td><td>9.9</td></tr>
<tr><td>15</td><td>12.1</td></tr>
<tr><td>16</td><td>14.3</td></tr>
<tr><td>17</td><td>17</td></tr>
<tr><td>18</td><td>20.3</td></tr>
<tr><td>19</td><td>23.1</td></tr>
<tr><td>20</td><td>27.5</td></tr>
<tr><td>21</td><td>33.5</td></tr>
<tr><td>22</td><td>39.1</td></tr>
<tr><td>23</td><td>46.1</td></tr>
<tr><td>24</td><td>55</td></tr>
<tr><td>25</td><td>64.7</td></tr>
<tr><td>26</td><td>76.1</td></tr>
<tr><td>27</td><td>90.7</td></tr>
<tr><td>28</td><td>106.5</td></tr>
<tr><td>29</td><td>125.9</td></tr>
<tr><td>30</td><td>148.4</td></tr>
<tr><td>31</td><td>175.5</td></tr>
<tr><td>32</td><td>207.1</td></tr>
<tr><td>33</td><td>244.9</td></tr>
<tr><td>34</td><td>289.2</td></tr>
<tr><td>35</td><td>341.6</td></tr>
<tr><td>36</td><td>403.6</td></tr>
<tr><td>37</td><td>476.4</td></tr>
<tr><td>38</td><td>563.1</td></tr>
<tr><td>39</td><td>664.5</td></tr>
<tr><td>40</td><td>785.7</td></tr>
</tbody>
</table>
</div>
</details>

1. Before running anything, predict for each data set: which test will Quorum choose, and will r be large or small?
2. Change the starting program to load `OneOutlier.csv`, with `x` as the input and `y` as the output. Run it and write down r and p.
3. Do the same with `CurvedRelation.csv`, with `day` as the input and `size` as the output.
4. Add `output result:GetChoice():ToText()` at the end and run again. Read the reason Quorum gives for its choice. Did the shape of the data play any part in it?

Then discuss:
- With the one far point removed, the other 29 points give r = .22 and p = .25. What does that say about the r you found in step 2?
- In step 3, size rises every single day. Is r = .80 a fair summary of a relation that never once goes down?
- The output says "significant" when p < .05. That cut-off is a convention, not a law of nature. What would you draw or examine before trusting any r?

## Wrap up

Pearson's r measures how closely two numerical variables follow a straight line. Quorum chooses it for one numerical input and one numerical output, and checks nothing about the shape of the data first. What can r tell you about two variables, and what can't it tell you about why they move together?

Next: [Ranked Correlation: Spearman's Rank Correlation](../Correlation/CorrelateRanked.md).

## References

1. Galton, F. (1889). [Co-relations and their measurement, chiefly from anthropometric data](https://doi.org/10.1098/rspl.1888.0082). *Proceedings of the Royal Society of London, 45*(273–279), 135–145.
2. Pearson, K. (1895). [Note on regression and inheritance in the case of two parents](https://doi.org/10.1098/rspl.1895.0041). *Proceedings of the Royal Society of London, 58*(347–352), 240–242.
3. Fisher, R. A. (1915). [Frequency distribution of the values of the correlation coefficient in samples from an indefinitely large population](https://doi.org/10.2307/2331838). *Biometrika, 10*(4), 507–521.
4. Anscombe, F. J. (1973). [Graphs in statistical analysis](https://doi.org/10.1080/00031305.1973.10478966). *The American Statistician, 27*(1), 17–21.

---

## Review notes (not part of the page)

- **Source examples:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Correlation/CorrelateExample.quorum` (data `StudentChoices/Data/StudyHabits.csv`), and for Engage `CorrelateWithOutlierExample.quorum` (`OneOutlier.csv`) and `CorrelateCurvedExample.quorum` (`CurvedRelation.csv`). The page's code is `CorrelateExample`'s `Run` action as a top-level program.
- **Output:** the quoted sentence is copied from the StudentChoices log ([26/79]). It matches R (`References/Correlation/CorrelateExample.txt`: r = 0.7238, t = 7.989, df = 58, p = 6.4e-11). The confidence interval is not in the R file; I checked it by hand with Fisher's z transformation (atanh(.7238) ± 1.96/√57 gives [.575, .826]), the approach `Statistics/Analysis/EffectSizeInterval.quorum:143–181` describes. Hand calculation of t from the log's r: 7.989.
- **Library check:**
  - `ModelDesign:AddNumericalInput` `:179`, `AddNumericalOutput` `:238`, `Run(DataFrame)` `:1741` (`Statistics/Decisions/ModelDesign.quorum`).
  - `TestResult:GetFormalSummary` `Results/TestResult.quorum:336`; `GetChoice` `:267`, returning a `TestChoice` whose `ToText` is at `Decisions/TestChoice.quorum:100`.
  - The result class is `CorrelateResult` (`Results/Correlation/CorrelateResult.quorum:42`), reported as "Pearson's r". The choice text is set at `TestChooser.quorum:533`.
  - The Log shows no check before the correlation ([26/79], [29/79], [31/79]); the page says so.
- **Engage answers:**
  1. Quorum chooses Pearson's correlation for both: the choice depends only on the roles and kinds of the columns, not on the data's shape (Log [29/79] and [31/79], Choice "correlate (Pearson)").
  2. OneOutlier: r(28) = .68, p < .001 (Log [31/79]). Without the far point, R gives r = .22, p = .25 (`References/Correlation/CorrelateWithOutlierExample.txt`). One point makes the whole result. The block editor has no step for removing a row on this page, so that number is given to students.
  3. CurvedRelation: r(38) = .80, p < .001 (Log [29/79]). r understates a relation that always rises, because it measures a straight line; Spearman's rho is 1.00 (next page).
  4. The Choice text names only the variables' roles and kinds.
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): every DOI resolves; authors, year, title, journal, volume and issue copied from Crossref. Crossref gives Galton's year as 1889 (volume 45 covers 1888–1889; the paper is often cited as 1888, the year it was read, so the text gives both years) and the issue as "273–279"; Pearson 1895's issue as "347–352". Crossref gives only the first page for [3]; its last page (521) is from memory.
- **To verify (written from memory):** Galton's 1888 work as "measuring the sizes of body parts" (the title says anthropometric data); Pearson's 1895 note as the source of the formula used today (some histories credit Pearson 1896, *Phil. Trans. A, 187*, 253–318, DOI 10.1098/rsta.1896.0007, also checked); Fisher 1915 as the sampling distribution of r.
- **Not decided:** whether to cite Fisher's z (Fisher 1921, *Metron*, no DOI found) for the confidence interval.
- **Second pass (2026-12-01):** What the Test Is now says Galton's paper was read in 1888 and published in 1889, matching the reference's year; stale `path:line` citations updated (ModelDesign, TestChooser).
- **Data table (2026-12-01):** the page now shows StudyHabits.csv (60 rows), CurvedRelation.csv (40 rows), OneOutlier.csv (30 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
