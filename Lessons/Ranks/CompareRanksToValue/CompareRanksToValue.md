# Comparing Ranks to a Value: the One-Sample Wilcoxon Signed-Rank Test

## Overview

A **one-sample Wilcoxon signed-rank test** asks whether values tend to fall above or below a chosen value, using ranks instead of the values themselves. Quorum runs it when a design has one ranked output, such as a rating from 1 to 5, and a value to compare it with. It also runs it for a numerical output when the test is set to compare ranks, which helps when a few extreme values would pull a mean far from the typical value.

### Goals

- Name the test both ways: comparing ranks to a value, and the one-sample Wilcoxon signed-rank test.
- Read z as how far the signed ranks lean to one side of the value, in units of their own uncertainty.
- Run the test on a data set with a model design, and read its formal summary.
- Notice which values the test leaves out, and decide what a reader needs to know about them.

## Warm up

Patients rate a clinic from 1 (very poor) to 5 (very good). The middle of the scale is 3. Is it fair to average the ratings, as if the step from 1 to 2 were the same size as the step from 4 to 5? What could you say about the ratings without averaging them?

### Vocabulary

```csv
Term,Definition
Ranked variable,"A variable whose values have an order, such as a rating from 1 to 5, where the steps between values may not be equal."
Rank,"A value's place when all the values are put in order: 1 for the smallest, 2 for the next, and so on."
Signed rank,"The rank of a value's distance from the comparison value, marked plus if the value is above it and minus if below."
Median,"The middle value when the values are put in order."
Rosenthal's r,"An effect size for a rank test: z divided by the square root of the number of values used."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
AddRankedOutput,"design:AddRankedOutput(""rating"")","Names the column being measured, and says its values are ranked."
SetComparisonValue,design:SetComparisonValue(3),"Sets the value the output is compared with."
Run,TestResult result = design:Run(frame),"Chooses the test that fits the design and the data, runs it, and returns the result."
GetFormalSummary,output result:GetFormalSummary(),"Gives the result as a write-up in the style of the American Psychological Association (APA)."
```

## Explore

### What the Test Is

The test compares ranks to a value. Its technical name is the **one-sample Wilcoxon signed-rank test**. Frank Wilcoxon introduced it in 1945, in a short paper that also gave the rank-sum test for two groups [1]. His idea was to subtract the comparison value from each value, rank the distances, and give each rank the sign of its difference. A value equal to the comparison value has no sign, so Wilcoxon's approach leaves it out. John Pratt showed in 1959 that leaving these zeros out can change the answer, and proposed a way to keep them [2]. Quorum, like R, leaves them out.

### The Equations

For n values that differ from the comparison value, add the ranks of the values above it to get W⁺. If the values were equally likely to fall on either side, W⁺ would be near half the total of all the ranks:

<math display="block">
  <mi>z</mi><mo>=</mo>
  <mfrac>
    <mrow><msup><mi>W</mi><mo>+</mo></msup><mo>−</mo><mfrac><mrow><mi>n</mi><mo>(</mo><mi>n</mi><mo>+</mo><mn>1</mn><mo>)</mo></mrow><mn>4</mn></mfrac></mrow>
    <msqrt>
      <mfrac><mrow><mi>n</mi><mo>(</mo><mi>n</mi><mo>+</mo><mn>1</mn><mo>)</mo><mo>(</mo><mn>2</mn><mi>n</mi><mo>+</mo><mn>1</mn><mo>)</mo></mrow><mn>24</mn></mfrac>
    </msqrt>
  </mfrac>
</math>

The top is how far W⁺ is from what an even split would give; the bottom is how much W⁺ would vary by chance. Quorum also corrects the bottom for tied ranks and shifts the top by one half, a continuity correction. The effect size is Rosenthal's r [3]:

<math display="block">
  <mi>r</mi><mo>=</mo><mfrac><mrow><mo>|</mo><mi>z</mi><mo>|</mo></mrow><msqrt><mi>n</mi></msqrt></mfrac>
</math>

### Running It

The data set SatisfactionRatings is imaginary: 90 patients rate one of three clinics from 1 to 5. The code below says the rating is ranked and compares it with 3.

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
design:AddRankedOutput("rating")
design:SetComparisonValue(3)
TestResult result = design:Run(frame)
output result:GetFormalSummary()
```

Its output reports the median (Mdn) and interquartile range (IQR) of the ratings, then the test:

> Values of rating did not tend to fall significantly above or below 3.00, z = 0.56, p = .577, r = .07; the 33 values equal to 3.00 were left out, leaving n = 57.

Here z is the statistic above and r is Rosenthal's r. The first paragraph of the formal summary gives N = 90, the whole sample; the sentence above says the test used only the 57 ratings that weren't exactly 3. By hand: r = 0.56 / √57 ≈ 0.56 / 7.55 ≈ .07.

## Engage

The goal of this activity is to read rank test output critically. Work in pairs, on paper or with index cards.

The imaginary data set WaitTimes holds 50 help-desk waits in minutes. Most are short, but two are 62 and 85.5 minutes. Quorum's tests of whether the typical wait is 6 minutes gave these two sentences. The first is the one-sample t-test, which compares the mean; the second is the signed-rank test, with the test set to compare ranks:

> The mean of minutes (M = 7.74) did not differ significantly from 6.00, t(49) = 0.87, p = .391, mean difference = 1.74, 95% CI [-2.30, 5.79], d = 0.12, 95% CI [-0.16, 0.40].

> Values of minutes tended to fall significantly below 6.00, z = 2.02, p = .043, r = .29.

Before the t-test, a Shapiro-Wilk check found the waits far from normal (W = .39, p < .001). In the first sentence, M is a mean, CI is a confidence interval and d is Cohen's d. The median wait was 4.25 minutes, and 36 of the 50 waits were under 6.

1. Which check ran before each test? Which test's assumptions fit these waits better, and why?
2. The two tests disagree. Which question does each one answer: the average wait, or which side of 6 the waits tend to fall on? Which question would a help-desk manager care about?
3. The signed-rank test gave p = .043. The cut-off of .05 is a convention, not a law of nature. How would you describe a result this close to it?
4. Go back to the clinic ratings, where 33 of 90 ratings were exactly 3 and were left out. What should a write-up say about them, and why might it matter to a reader?

## Wrap up

The one-sample Wilcoxon signed-rank test compares a ranked output with a value by ranking each value's distance from it. It leaves out values equal to the comparison value. When would you choose it over the one-sample t-test, and what would you tell a reader that the p-value doesn't?

Next: [Comparing Two Ranked Means: the Mann-Whitney U Test](../Ranks/CompareTwoRankedMeans.md).

## References

1. Wilcoxon, F. (1945). [Individual comparisons by ranking methods](https://doi.org/10.2307/3001968). *Biometrics Bulletin, 1*(6), 80–83.
2. Pratt, J. W. (1959). [Remarks on zeros and ties in the Wilcoxon signed rank procedures](https://doi.org/10.1080/01621459.1959.10501526). *Journal of the American Statistical Association, 54*(287), 655–667.
3. Fritz, C. O., Morris, P. E., & Richler, J. J. (2012). [Effect size estimates: Current use, calculations, and interpretation](https://doi.org/10.1037/a0024338). *Journal of Experimental Psychology: General, 141*(1), 2–18.

---

## Review notes (not part of the page)

- **Source examples:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Ranks/CompareRanksToValueExample.quorum` (data `StudentChoices/Data/SatisfactionRatings.csv`) and, for Engage, `CompareRanksToValueSkewedExample.quorum` (data `WaitTimes.csv`). The page's code is the first example's `Run` action without its class, as a top-level program.
- **Output:**
  - The Running It sentence is copied from the StudentChoices log [19/79], re-checked against the log regenerated 2026-11-30 20:39: it now says "Values of rating did not tend to fall significantly above or below" and names the 33 values left out (both fixed 2026-11-30), so the page no longer has to point out the N = 90 problem. It matches R (`References/Ranks/CompareRanksToValueExample.txt`: |z| = 0.5579, p = 0.5769, with continuity correction; 33 zeros left out, n used = 57). Rosenthal's r in the log, 0.07390, equals 0.5579 / √57, so r uses the 57, not N = 90.
  - Engage's t-test sentence and the Shapiro-Wilk numbers are from [2/79]; the signed-rank sentence and Mdn = 4.25 are from [20/79], re-checked against the 2026-11-30 20:39 log (it now gives the direction, "below 6.00"). [20/79] matches R (|z| = 2.0226, p = 0.0431, with continuity correction); R agrees on the direction (V = 427.5, below its expected 637.5, per the fixes plan). The data README gives the same t-test p (0.39) and Wilcoxon p (0.043).
  - I counted from the CSVs: ratings 1–5 occur 12, 14, 33, 17, 14 times; 36 of 50 waits are under 6, none equal; the two longest are 85.5 and 62.
  - No hand calculation of z: with 33 tied ratings, the tie correction matters (the uncorrected standard deviation, 125.9, gives z ≈ 0.54, not 0.56).
- **Library check:**
  - `ModelDesign:AddRankedOutput` at `Statistics/Decisions/ModelDesign.quorum:764`, `SetComparisonValue` at `:1211`, `Run(DataFrame)` at `:1741`.
  - `TestResult:GetFormalSummary` at `Results/TestResult.quorum:336`.
  - The result class is `CompareToRankedMeanResult` (`Results/Ranks/CompareToRankedMeanResult.quorum:44`, a `CompareSignedRanksResult`); its comment says z is "continuity and tie corrected". Rosenthal's r is |z| / sqrt(n) (`GetRosenthalR`, `Results/Ranks/CompareSignedRanksResult.quorum:138–139`).
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): all three DOIs resolve and the authors, year, title, journal, volume and issue match. Crossref gives only the first page for [1]; its last page (83) is from memory.
- **To verify (from memory):** that Wilcoxon's 1945 paper gave both the signed-rank and rank-sum tests (I'm confident); that Pratt proposed a way to keep zeros (his title says it treats zeros and ties; the method is from memory). That R drops zeros is from the R reference file.
- **Wording:** the "median did not differ" wording was fixed 2026-11-30; the sentence now says which side the values tend to fall on.
- **Engage kind:** read the output critically. **Answers:**
  1. The t-test ran Shapiro-Wilk first; the signed-rank test runs no checks. The signed-rank test fits better: the waits are far from normal and two extreme waits pull the mean up.
  2. The t-test asks about the mean (7.74, pulled up by two waits); the signed-rank test asks which side of 6 the waits tend to fall on. A manager probably cares about the typical wait, though the long waits matter too and deserve their own mention.
  3. Report the exact p, the effect size and the medians; say it is just under the conventional cut-off, and that a slightly different sample could fall on the other side.
  4. Report how many were left out (33 of 90) and why: over a third of patients chose the middle, which the test ignores; a reader might otherwise think 90 ratings were compared.
- **Second pass (2026-12-01):** updated the stale `path:line` citations in the library check (ModelDesign, `CompareSignedRanksResult`); the page text is unchanged.
- **Data table (2026-12-01):** the page now shows SatisfactionRatings.csv (90 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
