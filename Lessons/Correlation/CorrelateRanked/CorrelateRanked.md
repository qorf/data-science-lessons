# Ranked Correlation: Spearman's Rank Correlation

## Overview

A **rank correlation** asks whether two variables rise and fall together in order, without caring by how much. Quorum runs one when a design has a ranked variable, such as a rating from 1 to 5, with a numerical or ranked one, or when a correlation is told to use ranks. Quorum computes **Spearman's rho**, which is Pearson's r worked out on the ranks instead of the values.

### Goals

- Name the test both ways: ranked correlation, and Spearman's rank correlation.
- Explain how replacing values with ranks changes what a correlation measures.
- Run the test on a data set with a model design, and read its formal summary.
- Argue for Spearman's or Pearson's correlation for a described study.

## Warm up

Patients rate a clinic from 1 to 5, and the clinic counts how many times each patient comes back. Is a rating of 4 exactly one step more than a 3, the same as 2 is to 1? If not, what can you still say about the ratings?

### Vocabulary

```csv
Term,Definition
Rank,"A value's place in order: 1 for the smallest, 2 for the next, and so on."
Tie,"Two or more equal values; each gets the average of the ranks they share."
Ordinal,"Values that have an order but not equal steps, such as a 1 to 5 rating."
Monotonic,"Always moving the same way: when one variable rises, the other never falls."
Spearman's rho,"A number from −1 to 1 measuring how well the orders of two variables agree."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
AddRankedInput,"design:AddRankedInput(""rating"")","Names a column whose values have an order but not equal steps."
GetPreparedTest,PreparedTest test = design:GetPreparedTest(frame),"Gets the test the design leads to, ready to set options before it runs."
Nonparametric,test:Nonparametric(true),"Asks the test to use ranks instead of the values."
Run,TestResult result = test:Run(),"Runs the test with its options and returns the result."
```

## Explore

### What the Test Is

The test correlates ranks. Its technical name is **Spearman's rank correlation coefficient**, written ρ (rho) or rs. Charles Spearman, a psychologist, published it in 1904 in a paper on how to measure the association between two things [1]. Because it uses only order, rho is the same for any relation that always rises, straight or curved, and a single extreme value counts only as the largest rank. A simulation study by de Winter, Gosling and Potter compared the two coefficients and found that which one does better depends on the data: Pearson's on normal data, Spearman's with heavy tails or outliers [2].

### The Equations

Each variable's values are replaced by their ranks. When there are no ties, with dᵢ the difference between a pair's two ranks and n the number of pairs:

<math display="block">
  <msub><mi>r</mi><mi>s</mi></msub><mo>=</mo><mn>1</mn><mo>−</mo>
  <mfrac>
    <mrow><mn>6</mn><mo>∑</mo><msubsup><mi>d</mi><mi>i</mi><mn>2</mn></msubsup></mrow>
    <mrow><mi>n</mi><mo>(</mo><msup><mi>n</mi><mn>2</mn></msup><mo>−</mo><mn>1</mn><mo>)</mo></mrow>
  </mfrac>
</math>

With ties, as in a 1 to 5 rating, rs is Pearson's r computed on the ranks. Quorum tests it the same way as Pearson's r, with n − 2 degrees of freedom:

<math display="block">
  <mi>t</mi><mo>=</mo>
  <mfrac>
    <mrow><msub><mi>r</mi><mi>s</mi></msub><msqrt><mi>n</mi><mo>−</mo><mn>2</mn></msqrt></mrow>
    <msqrt><mn>1</mn><mo>−</mo><msubsup><mi>r</mi><mi>s</mi><mn>2</mn></msubsup></msqrt>
  </mfrac>
</math>

### Running It

The data set SatisfactionRatings is imaginary: 90 patients, each with a `rating` from 1 to 5 and the number of `returns` they made. Because the rating is ranked, the design names it with `AddRankedInput`.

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
design:AddRankedInput("rating")
design:AddNumericalOutput("returns")
TestResult result = design:Run(frame)
output result:GetFormalSummary()
```

Its output begins with each variable's median (Mdn) and interquartile range (IQR), the spread of the middle half of the values, then reports the test:

> returns and rating were significantly positively correlated, rs(88) = .68, p < .001, 95% CI [.54, .79].

Here 88 is the degrees of freedom (90 patients minus 2), and CI is a confidence interval, worked out with Bonett and Wright's approach for rank correlations [3]. By hand: t = .681 × √88 / √(1 − .681²) ≈ 6.39 / 0.73 ≈ 8.72.

## Engage

The goal of this activity is to argue for one of two tests. Work in pairs, on paper or with index cards.

First, try the two tests on the same data in the block editor. These steps replace the last two lines of the starting program, so a numerical input is correlated by ranks:

```quorum
use Libraries.Compute.Statistics.Decisions.PreparedTest

PreparedTest test = design:GetPreparedTest(frame)
test:Nonparametric(true)
TestResult result = test:Run()
output result:GetFormalSummary()
```

(The `use` line goes with the others at the top.) Load `CurvedRelation.csv` with `day` as a numerical input and `size` as the output, and run it with and without the `Nonparametric` step. Then do the same with `OneOutlier.csv`, `x` and `y`. Both data sets are imaginary: one always rises but curves, and the other has one point far from the rest. Write down r and rs each time.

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

Then, for each study below, argue for Pearson's r or Spearman's rho, and write one sentence of reasons:

1. Height and arm span of 50 adults, both measured in centimeters.
2. Finishing place in a race (1st, 2nd, 3rd...) and weekly training hours.
3. Income and years of schooling, where a few people earn many times more than everyone else.
4. A plant's height each day for a month, as it grows faster and faster.
5. Two judges each rank the same 12 essays from best to worst.

Then discuss:
- When would you rather know "how close to a straight line" than "how well the orders agree"?
- Choosing whichever test gives the smaller p-value after running both is a known problem. Why? When should the choice be made?

## Wrap up

Spearman's rho correlates the orders of two variables rather than their values. Quorum chooses it when a variable is ranked, or when a correlation is told to use ranks. What does rho keep from the data, and what does it throw away?

Next: [Correlating Each Pair: Pearson's r for Several Variables](../Correlation/CorrelateEachPair.md).

## References

1. Spearman, C. (1904). [The proof and measurement of association between two things](https://doi.org/10.2307/1412159). *The American Journal of Psychology, 15*(1), 72–101.
2. de Winter, J. C. F., Gosling, S. D., & Potter, J. (2016). [Comparing the Pearson and Spearman correlation coefficients across distributions and sample sizes: A tutorial using simulations and empirical data](https://doi.org/10.1037/met0000079). *Psychological Methods, 21*(3), 273–290.
3. Bonett, D. G., & Wright, T. A. (2000). [Sample size requirements for estimating Pearson, Kendall and Spearman correlations](https://doi.org/10.1007/BF02294183). *Psychometrika, 65*(1), 23–28.

---

## Review notes (not part of the page)

- **Source examples:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Correlation/CorrelateRankedExample.quorum` (data `StudentChoices/Data/SatisfactionRatings.csv`); for Engage `CorrelateCurvedRankedExample.quorum` and `CorrelateWithOutlierRankedExample.quorum` (the `GetPreparedTest` / `Nonparametric(true)` / `test:Run()` code), with their Pearson counterparts `CorrelateCurvedExample` and `CorrelateWithOutlierExample`.
- **Output:** the quoted sentence is copied from the StudentChoices log ([28/79]). It matches R (`References/Correlation/CorrelateRankedExample.txt`: rho = 0.6810, p = 1.52e-13, t approximation). R reports its S statistic (38757.2) rather than t; Quorum reports t = 8.723 (Log key numbers), and the p-values agree. The confidence interval is not in the R file; by hand with Fisher's z and Bonett and Wright's standard error √((1 + rs²/2)/(n − 3)) [3], I get [.535, .787], matching [.54, .79]. The library describes it at `Statistics/Analysis/EffectSizeInterval.quorum:143–181`.
- **Library check:**
  - `ModelDesign:AddRankedInput` `:713`, `AddNumericalInput` `:179`, `AddNumericalOutput` `:238`, `GetPreparedTest` `:1540`, `Run` `:1741` (`Statistics/Decisions/ModelDesign.quorum`).
  - `PreparedTest:Nonparametric` `:415`, `Run` `:441` (`Statistics/Decisions/PreparedTest.quorum`).
  - `TestResult:GetFormalSummary` `Results/TestResult.quorum:336`.
  - The result class is `CorrelateRankedResult` (`Results/Correlation/CorrelateRankedResult.quorum:41`), reported as "Spearman's rho"; its comment says the p-value uses the t approximation R uses with ties. Choice text at `TestChooser.quorum:540` (ranked input) and `:510` (numerical with Nonparametric).
- **Engage answers (code part, from the StudentChoices log):**
  - CurvedRelation: Pearson r(38) = .80 ([29/79]); Spearman rs(38) = 1.00, 95% CI [1.00, 1.00] ([30/79]; R rho = 0.99977).
  - OneOutlier: Pearson r(28) = .68, p < .001 ([31/79]); Spearman rs(28) = .33, p = .074 ([32/79]; R p = 0.0737).
- **Engage answers (studies):**
  1. Pearson: equal-step measurements, likely close to a straight line.
  2. Spearman: places are ranks without equal steps.
  3. Spearman is safer: a few extreme incomes would pull r.
  4. Spearman if the question is "does it keep growing"; r would understate a curved but always-rising relation.
  5. Spearman: the data are ranks. (Kendall's tau is another option the library doesn't offer here; don't raise it unless students do.)
  - Discussion: choosing after seeing both p-values inflates the chance of a false positive; the test should be chosen from the design and the kind of data before running.
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): every DOI resolves; authors, year, title, journal, volume and issue copied from Crossref. Crossref gives only the first page for [1]; the last page (101) is from memory.
- **To verify (written from memory):** Spearman as a psychologist; the summary of de Winter et al.'s findings (normal data favoring Pearson, heavy tails or outliers favoring Spearman) is my reading of the paper's abstract from memory.
- **Second pass (2026-12-01):** updated the stale `path:line` citations in the library check (ModelDesign, PreparedTest, TestChooser); the page text is unchanged.
- **Data table (2026-12-01):** the page now shows SatisfactionRatings.csv (90 rows), CurvedRelation.csv (40 rows), OneOutlier.csv (30 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
