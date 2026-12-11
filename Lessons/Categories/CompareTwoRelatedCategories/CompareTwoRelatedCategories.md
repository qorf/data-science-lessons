# Comparing Two Related Categories: McNemar's Test

## Overview

**McNemar's test** asks whether a yes-or-no result changes between two measurements of the same people by more than chance would explain. Quorum runs it when a design has one categorical output with two categories, measured twice on each person: a repeated input with two levels and a subject identifier naming the person.

### Goals

- Name the test both ways: comparing two related categories, and McNemar's test.
- Explain why only the people who changed affect the test.
- Run the test on long-form data with a model design, and read its formal summary.
- Choose between McNemar's test and the chi-squared test of independence for a described study.

## Warm up

Fifty people take a skills check before training and again after it. Before, 18 pass; after, 32 pass. Some people who passed before might fail after. Which people tell you the most about whether the training made a difference: those who passed both times, those who failed both times, or those who changed?

### Vocabulary

```csv
Term,Definition
Related measurements,"Measurements taken on the same people, so each person's two answers are linked."
Subject identifier,"The column naming who each row belongs to, such as person."
Long form,"Data with one row for each person at each measurement, rather than one row for each person."
Discordant pair,"A person whose category changed between the two measurements, such as Fail then Pass."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
SetSubjectIdentifier,"design:SetSubjectIdentifier(""person"")","Names the column that says which person each row belongs to."
AddRepeatedInput,"design:AddRepeatedInput(""time"")","Names the column that says which measurement each row is, such as Before or After."
AddCategoricalOutput,"design:AddCategoricalOutput(""result"")","Names the column of categories being counted."
```

## Explore

### What the Test Is

The test compares two related measurements of a category. Its technical name is **McNemar's test**, sometimes called McNemar's test of symmetry or the test of correlated proportions. The psychologist Quinn McNemar published it in 1947 to compare two percentages measured on the same people, where ordinary tests that assume independent groups give the wrong answer [1]. A year later Allen Edwards proposed subtracting 1 from the difference before squaring, a continuity correction [2]. A 2013 comparison by Morten Fagerland and colleagues found that the version without that correction usually performs well, and that the corrected version tends to be too cautious [3]. Quorum uses the version without the correction.

### The Equations

Arrange the people in a two-by-two table of before and after. Let b be the number who changed one way (Fail then Pass) and c the number who changed the other way (Pass then Fail):

<math display="block">
  <msup><mi>χ</mi><mn>2</mn></msup><mo>=</mo>
  <mfrac>
    <msup><mrow><mo>(</mo><mi>b</mi><mo>−</mo><mi>c</mi><mo>)</mo></mrow><mn>2</mn></msup>
    <mrow><mi>b</mi><mo>+</mo><mi>c</mi></mrow>
  </mfrac>
</math>

It has 1 degree of freedom. The people who passed both times or failed both times don't appear: they say nothing about change. If change in either direction were equally likely, b and c would be close, and χ² would be small.

### Running It

The data set SkillsCheck is imaginary: 50 people, each measured `Before` and `After` training, in long form, with a `result` of Pass or Fail.

<details>
<summary>The data: SkillsCheck.csv, 100 rows, columns person, time, result and confidence</summary>
<div role="region" aria-label="SkillsCheck data table" tabindex="0" style="max-height: 20em; overflow: auto;">
<table>
<caption>SkillsCheck.csv (imaginary): 100 rows</caption>
<thead><tr><th scope="col">person</th><th scope="col">time</th><th scope="col">result</th><th scope="col">confidence</th></tr></thead>
<tbody>
<tr><td>P01</td><td>Before</td><td>Fail</td><td>Low</td></tr>
<tr><td>P01</td><td>After</td><td>Pass</td><td>Low</td></tr>
<tr><td>P02</td><td>Before</td><td>Pass</td><td>Low</td></tr>
<tr><td>P02</td><td>After</td><td>Fail</td><td>Low</td></tr>
<tr><td>P03</td><td>Before</td><td>Fail</td><td>Low</td></tr>
<tr><td>P03</td><td>After</td><td>Pass</td><td>Low</td></tr>
<tr><td>P04</td><td>Before</td><td>Fail</td><td>High</td></tr>
<tr><td>P04</td><td>After</td><td>Pass</td><td>High</td></tr>
<tr><td>P05</td><td>Before</td><td>Pass</td><td>Low</td></tr>
<tr><td>P05</td><td>After</td><td>Pass</td><td>Medium</td></tr>
<tr><td>P06</td><td>Before</td><td>Fail</td><td>Medium</td></tr>
<tr><td>P06</td><td>After</td><td>Fail</td><td>Medium</td></tr>
<tr><td>P07</td><td>Before</td><td>Fail</td><td>Medium</td></tr>
<tr><td>P07</td><td>After</td><td>Pass</td><td>High</td></tr>
<tr><td>P08</td><td>Before</td><td>Fail</td><td>Medium</td></tr>
<tr><td>P08</td><td>After</td><td>Fail</td><td>High</td></tr>
<tr><td>P09</td><td>Before</td><td>Pass</td><td>Low</td></tr>
<tr><td>P09</td><td>After</td><td>Pass</td><td>Medium</td></tr>
<tr><td>P10</td><td>Before</td><td>Fail</td><td>Medium</td></tr>
<tr><td>P10</td><td>After</td><td>Fail</td><td>High</td></tr>
<tr><td>P11</td><td>Before</td><td>Fail</td><td>Low</td></tr>
<tr><td>P11</td><td>After</td><td>Fail</td><td>Low</td></tr>
<tr><td>P12</td><td>Before</td><td>Pass</td><td>Medium</td></tr>
<tr><td>P12</td><td>After</td><td>Pass</td><td>High</td></tr>
<tr><td>P13</td><td>Before</td><td>Pass</td><td>Medium</td></tr>
<tr><td>P13</td><td>After</td><td>Pass</td><td>Medium</td></tr>
<tr><td>P14</td><td>Before</td><td>Fail</td><td>High</td></tr>
<tr><td>P14</td><td>After</td><td>Pass</td><td>High</td></tr>
<tr><td>P15</td><td>Before</td><td>Fail</td><td>Medium</td></tr>
<tr><td>P15</td><td>After</td><td>Fail</td><td>Medium</td></tr>
<tr><td>P16</td><td>Before</td><td>Fail</td><td>High</td></tr>
<tr><td>P16</td><td>After</td><td>Pass</td><td>High</td></tr>
<tr><td>P17</td><td>Before</td><td>Pass</td><td>Low</td></tr>
<tr><td>P17</td><td>After</td><td>Pass</td><td>Medium</td></tr>
<tr><td>P18</td><td>Before</td><td>Fail</td><td>Low</td></tr>
<tr><td>P18</td><td>After</td><td>Pass</td><td>Low</td></tr>
<tr><td>P19</td><td>Before</td><td>Pass</td><td>Low</td></tr>
<tr><td>P19</td><td>After</td><td>Pass</td><td>Medium</td></tr>
<tr><td>P20</td><td>Before</td><td>Fail</td><td>Medium</td></tr>
<tr><td>P20</td><td>After</td><td>Pass</td><td>Low</td></tr>
<tr><td>P21</td><td>Before</td><td>Fail</td><td>High</td></tr>
<tr><td>P21</td><td>After</td><td>Pass</td><td>High</td></tr>
<tr><td>P22</td><td>Before</td><td>Pass</td><td>High</td></tr>
<tr><td>P22</td><td>After</td><td>Pass</td><td>Medium</td></tr>
<tr><td>P23</td><td>Before</td><td>Fail</td><td>Low</td></tr>
<tr><td>P23</td><td>After</td><td>Fail</td><td>Low</td></tr>
<tr><td>P24</td><td>Before</td><td>Fail</td><td>Medium</td></tr>
<tr><td>P24</td><td>After</td><td>Fail</td><td>Low</td></tr>
<tr><td>P25</td><td>Before</td><td>Fail</td><td>Medium</td></tr>
<tr><td>P25</td><td>After</td><td>Fail</td><td>High</td></tr>
<tr><td>P26</td><td>Before</td><td>Fail</td><td>Medium</td></tr>
<tr><td>P26</td><td>After</td><td>Pass</td><td>High</td></tr>
<tr><td>P27</td><td>Before</td><td>Pass</td><td>High</td></tr>
<tr><td>P27</td><td>After</td><td>Pass</td><td>High</td></tr>
<tr><td>P28</td><td>Before</td><td>Fail</td><td>High</td></tr>
<tr><td>P28</td><td>After</td><td>Fail</td><td>High</td></tr>
<tr><td>P29</td><td>Before</td><td>Pass</td><td>Medium</td></tr>
<tr><td>P29</td><td>After</td><td>Fail</td><td>Low</td></tr>
<tr><td>P30</td><td>Before</td><td>Fail</td><td>Low</td></tr>
<tr><td>P30</td><td>After</td><td>Pass</td><td>Low</td></tr>
<tr><td>P31</td><td>Before</td><td>Pass</td><td>Low</td></tr>
<tr><td>P31</td><td>After</td><td>Pass</td><td>Low</td></tr>
<tr><td>P32</td><td>Before</td><td>Pass</td><td>Low</td></tr>
<tr><td>P32</td><td>After</td><td>Pass</td><td>Low</td></tr>
<tr><td>P33</td><td>Before</td><td>Pass</td><td>Low</td></tr>
<tr><td>P33</td><td>After</td><td>Pass</td><td>Low</td></tr>
<tr><td>P34</td><td>Before</td><td>Fail</td><td>High</td></tr>
<tr><td>P34</td><td>After</td><td>Pass</td><td>High</td></tr>
<tr><td>P35</td><td>Before</td><td>Fail</td><td>Medium</td></tr>
<tr><td>P35</td><td>After</td><td>Fail</td><td>Medium</td></tr>
<tr><td>P36</td><td>Before</td><td>Pass</td><td>Low</td></tr>
<tr><td>P36</td><td>After</td><td>Pass</td><td>Low</td></tr>
<tr><td>P37</td><td>Before</td><td>Pass</td><td>Low</td></tr>
<tr><td>P37</td><td>After</td><td>Pass</td><td>Low</td></tr>
<tr><td>P38</td><td>Before</td><td>Fail</td><td>Medium</td></tr>
<tr><td>P38</td><td>After</td><td>Pass</td><td>Medium</td></tr>
<tr><td>P39</td><td>Before</td><td>Pass</td><td>Low</td></tr>
<tr><td>P39</td><td>After</td><td>Pass</td><td>Medium</td></tr>
<tr><td>P40</td><td>Before</td><td>Fail</td><td>Low</td></tr>
<tr><td>P40</td><td>After</td><td>Pass</td><td>High</td></tr>
<tr><td>P41</td><td>Before</td><td>Fail</td><td>Low</td></tr>
<tr><td>P41</td><td>After</td><td>Fail</td><td>Low</td></tr>
<tr><td>P42</td><td>Before</td><td>Fail</td><td>Medium</td></tr>
<tr><td>P42</td><td>After</td><td>Fail</td><td>Medium</td></tr>
<tr><td>P43</td><td>Before</td><td>Fail</td><td>Low</td></tr>
<tr><td>P43</td><td>After</td><td>Pass</td><td>Low</td></tr>
<tr><td>P44</td><td>Before</td><td>Fail</td><td>High</td></tr>
<tr><td>P44</td><td>After</td><td>Fail</td><td>High</td></tr>
<tr><td>P45</td><td>Before</td><td>Pass</td><td>Low</td></tr>
<tr><td>P45</td><td>After</td><td>Fail</td><td>Medium</td></tr>
<tr><td>P46</td><td>Before</td><td>Fail</td><td>Medium</td></tr>
<tr><td>P46</td><td>After</td><td>Fail</td><td>High</td></tr>
<tr><td>P47</td><td>Before</td><td>Fail</td><td>Medium</td></tr>
<tr><td>P47</td><td>After</td><td>Pass</td><td>High</td></tr>
<tr><td>P48</td><td>Before</td><td>Fail</td><td>High</td></tr>
<tr><td>P48</td><td>After</td><td>Fail</td><td>High</td></tr>
<tr><td>P49</td><td>Before</td><td>Fail</td><td>Low</td></tr>
<tr><td>P49</td><td>After</td><td>Pass</td><td>Medium</td></tr>
<tr><td>P50</td><td>Before</td><td>Pass</td><td>Medium</td></tr>
<tr><td>P50</td><td>After</td><td>Pass</td><td>High</td></tr>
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
frame:Load("SkillsCheck.csv")
ModelDesign design
design:SetSubjectIdentifier("person")
design:AddRepeatedInput("time")
design:AddCategoricalOutput("result")
TestResult result = design:Run(frame)
output result:GetFormalSummary()
```

Its output explains that each person was measured twice with two categories, gives the counts at each time, then reports the test:

> The categories of result changed significantly across the measurements, χ²(1) = 9.80, p = .002.

Here χ² is chi-squared with its degrees of freedom in parentheses. By hand: 17 people went from Fail to Pass and 3 from Pass to Fail, so χ² = (17 − 3)² / (17 + 3) = 196 / 20 = 9.80. Other programs often apply the continuity correction by default, which gives a smaller value for the same data (8.45, p = .004); a report should say which version it used.

## Engage

The goal of this activity is to choose between McNemar's test and its independent-groups neighbor, the chi-squared test of independence. Work in pairs, on paper or with index cards. For each study, decide which test fits and write one sentence saying why:

1. Fifty people take a skills check before and after training, and each result is Pass or Fail.
2. Fifty people are trained and fifty different people aren't; each takes the skills check once.
3. Each of 40 patients has two treatments, one on each arm, and each arm either heals or doesn't.
4. A survey asks 200 voters in March and a different 200 voters in May whether they support a plan.
5. The same 200 voters are asked in March and again in May.

Then try this: someone runs the chi-squared test of independence on study 1 by treating Before and After as two separate groups of 50. Write down two things wrong with that. Use the Warm up's question about who changed.

Then discuss:
- In study 1, the people who passed both times are left out of the calculation. Does that make you trust the result more or less?
- Without a group that wasn't trained, can study 1 show that the training caused the change? What else might explain it?

## Wrap up

McNemar's test compares two related yes-or-no measurements by counting only the people who changed, and which way. Why does measuring the same people twice call for a different test than measuring two separate groups?

Next: [Comparing Related Categories with Several Levels: the McNemar-Bowker Test](../Categories/CompareTwoRelatedCategoriesSeveralLevels.md).

## References

1. McNemar, Q. (1947). [Note on the sampling error of the difference between correlated proportions or percentages](https://doi.org/10.1007/BF02295996). *Psychometrika, 12*(2), 153–157.
2. Edwards, A. L. (1948). [Note on the "correction for continuity" in testing the significance of the difference between correlated proportions](https://doi.org/10.1007/BF02289261). *Psychometrika, 13*(3), 185–187.
3. Fagerland, M. W., Lydersen, S., & Laake, P. (2013). [The McNemar test for binary matched-pairs data: Mid-p and asymptotic are better than exact conditional](https://doi.org/10.1186/1471-2288-13-91). *BMC Medical Research Methodology, 13*(1), 91.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Categories/CompareTwoRelatedCategoriesExample.quorum`, data `StudentChoices/Data/SkillsCheck.csv`. The page's code is that example's `Run` action without its class, as a top-level program, with the path changed to `SkillsCheck.csv`.
- **Output:** the quoted sentence is copied from the StudentChoices log ([38/79]). It matches R's reference **without** the continuity correction (`References/Categories/CompareTwoRelatedCategoriesExample.txt`: chi-squared = 9.80, df = 1, p = 0.00175). R's default `mcnemar.test` (with the correction) gives chi-squared = 8.45, p = 0.00365; the page quotes those R numbers as "other programs". Note the data README's row says "McNemar p = 0.004", which is the corrected value, while Quorum reports p = .002: a reader checking against the README would trip, so the page explains it. I counted the before-and-after table from the CSV: Fail→Pass 17, Pass→Fail 3, Fail→Fail 15, Pass→Pass 15.
- **Library check:**
  - `ModelDesign:SetSubjectIdentifier` `:1169`, `AddRepeatedInput` `:541`, `AddCategoricalOutput` `:479`, `Run(DataFrame)` `:1741` (`Statistics/Decisions/ModelDesign.quorum`).
  - `TestResult:GetFormalSummary` `Results/TestResult.quorum:336`.
  - The result class is `CompareTwoRelatedCategoriesResult` (`Results/Categories/CompareTwoRelatedCategoriesResult.quorum:44`), whose comment gives the statistic "(b - c)^2 / (b + c), with 1 degree of freedom", with no continuity correction; it comes from the standard library's `CompareCounts:CompareSeveralRelatedCounts`. The data decide between McNemar, McNemar-Bowker and Cochran's Q (`TestRunner.quorum:2384–2404`, `CountsResults`, and the "Choice" text in the Log).
  - The Log's key numbers also give Cohen's g = 0.35 (17 / 20 − 0.5); the formal summary doesn't report it, so the page doesn't mention it.
- **No assumption checks** run before this test, and there are no pairwise comparisons (two measurements).
- **Engage kind:** Choose between two tests.
- **Engage answers:**
  1. McNemar: the same people twice.
  2. Chi-squared test of independence: different people in each group.
  3. McNemar: each patient gives a linked pair.
  4. Chi-squared test of independence: different voters.
  5. McNemar: the same voters.
  - Treating study 1 as two groups: (a) it treats 100 rows as 100 independent people when there are only 50, so the p-value is wrong; (b) it ignores who changed, using only the totals (18 vs 32), so it throws away the pairing that the Warm up shows carries the information.
  - Leaving out the unchanged: they carry no information about the direction of change; the test is about change, so it shouldn't affect trust, but the result says nothing about how many people were unaffected.
  - Cause: no; practice with the check, time passing, or other events could explain it. A comparison group trained at random would help.
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): every DOI resolves, and the authors, year, title, journal, volume, issue and pages match for [1] and [2]. [3] has no page numbers in Crossref; the article number 91 is from memory.
- **To verify (written from memory):**
  - McNemar as a psychologist.
  - Edwards (1948) as the source of the continuity correction for McNemar's test.
  - Fagerland et al.'s finding, summarized here as "the version without the correction usually performs well, and the corrected version tends to be too cautious".
- **Second pass (2026-12-01):** stale line numbers updated (ModelDesign; the McNemar, McNemar-Bowker and Cochran's Q dispatch is now `TestRunner.quorum:2384–2404`).
- **Data table (2026-12-01):** the page now shows SkillsCheck.csv (100 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
