# Comparing Related Categories with Several Levels: the McNemar-Bowker Test

## Overview

The **McNemar-Bowker test** asks whether answers with three or more categories shift between two measurements of the same people by more than chance would explain. Quorum runs it when a design has one categorical output, measured twice on each person, and the output has more than two categories. With only two categories, the same design gives McNemar's test.

### Goals

- Name the test both ways: comparing related categories with several levels, and the McNemar-Bowker test of symmetry.
- Explain how the design's roles and the data lead Quorum to this test.
- Read a before-and-after table and say what a symmetric table would contain.
- Run the test with a model design, and read its formal summary.
- Design a study so that this test is the right one.

## Warm up

Fifty people rate their confidence as Low, Medium or High before training and again after it. Seven people moved from Low to Medium, and three moved from Medium to Low. If training made no difference, would you expect those two numbers to be about the same? Why?

### Vocabulary

```csv
Term,Definition
Level,"One of the categories a categorical variable can take, such as Low, Medium or High."
Square table,"A table with the same categories as rows (before) and columns (after)."
Diagonal,"The cells where the category didn't change, such as Low before and Low after."
Symmetry,"Each cell above the diagonal matches its mirror cell below it: as many people moved one way as the other."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
SetSubjectIdentifier,"design:SetSubjectIdentifier(""person"")","Names the column that says which person each row belongs to, so Quorum can pair each person's two answers."
AddRepeatedInput,"design:AddRepeatedInput(""time"")","Names the column that says which measurement each row is."
AddCategoricalOutput,"design:AddCategoricalOutput(""confidence"")","Names the column of categories being counted. Its number of categories decides between McNemar's test and this one."
```

## Explore

### What the Test Is

The test compares two related measurements of a category with several levels. Its technical name is the **McNemar-Bowker test of symmetry**, often called Bowker's test. Albert Bowker published it in 1948 as an extension of McNemar's 1947 test [1] from two categories to any number of them [2]. It asks whether the before-and-after table is symmetric: whether, for every pair of categories, as many people moved one way as moved back. With two categories it gives the same answer as McNemar's test without a continuity correction.

Symmetry is a stronger claim than "the totals didn't change." If people moved in a circle, five from Low to Medium, five from Medium to High and five from High to Low, each category's total would be the same before and after, but the table wouldn't be symmetric. A test of the totals alone, called a test of marginal homogeneity, was given by Alan Stuart in 1955 [3] and A. E. Maxwell in 1970 [4]. Quorum doesn't run that test.

### The Equations

For k categories, let nᵢⱼ be the number of people in category i before and category j after. The test adds up a McNemar-style term for each pair of categories above the diagonal:

<math display="block">
  <msup><mi>χ</mi><mn>2</mn></msup><mo>=</mo>
  <munder><mo>∑</mo><mrow><mi>i</mi><mo>&lt;</mo><mi>j</mi></mrow></munder>
  <mfrac>
    <msup><mrow><mo>(</mo><msub><mi>n</mi><mrow><mi>i</mi><mi>j</mi></mrow></msub><mo>−</mo><msub><mi>n</mi><mrow><mi>j</mi><mi>i</mi></mrow></msub><mo>)</mo></mrow><mn>2</mn></msup>
    <mrow><msub><mi>n</mi><mrow><mi>i</mi><mi>j</mi></mrow></msub><mo>+</mo><msub><mi>n</mi><mrow><mi>j</mi><mi>i</mi></mrow></msub></mrow>
  </mfrac>
</math>

Its degrees of freedom are k(k − 1) / 2, the number of pairs of categories. People on the diagonal, whose category didn't change, don't appear.

### Running It

The data set SkillsCheck is imaginary: 50 people, each measured `Before` and `After` training. It is in long form: each person has two rows, one for each time. The `confidence` column holds Low, Medium or High. The `result` column (Pass or Fail) belongs to another lesson; this design doesn't use it.

<details>
<summary>The data: SkillsCheck.csv, 100 rows, columns person, time, result and confidence</summary>
<div role="region" aria-label="SkillsCheck data table" tabindex="0" style="max-height: 20em; overflow: auto;">
<table>
<caption>SkillsCheck.csv (imaginary): 100 rows, two for each person</caption>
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
design:AddCategoricalOutput("confidence")
TestResult result = design:Run(frame)
output result:GetFormalSummary()
```

Its output says why this test was chosen, gives the counts at each time, then reports the test:

> Because each person was measured twice and the output had more than two categories, the measurements were compared with the McNemar-Bowker test.

> The categories of confidence changed significantly across the measurements, χ²(3) = 9.00, p = .029.

Here χ² is chi-squared with its degrees of freedom in parentheses: 3 × 2 / 2 = 3. Pairing each person's two rows gives the before-and-after table. Each person counts once, in the row of their Before answer and the column of their After answer:

| Before \ After | Low | Medium | High | Total before |
|---|---|---|---|---|
| Low | 14 | 7 | 1 | 22 |
| Medium | 3 | 6 | 9 | 18 |
| High | 0 | 1 | 9 | 10 |
| Total after | 17 | 14 | 19 | 50 |

By hand: Low and Medium (7 one way, 3 the other) give 16 / 10 = 1.6; Low and High (1 and 0) give 1 / 1 = 1; Medium and High (9 and 1) give 64 / 10 = 6.4; the total is 9.0.

### How Quorum Chooses the Test

Quorum chooses in two stages. First, before it reads any data, it reads the roles the program gave the columns:

1. `AddCategoricalOutput("confidence")`: what was measured is a category, not a number. Categories can't be averaged, so the test must compare counts, not means.
2. `AddRepeatedInput("time")`: the groups being compared are two measurements of the same people, not two groups of different people. So the counts are related: a person's After answer is linked to their Before answer.
3. `SetSubjectIdentifier("person")`: this says which rows belong to the same person. Without it, Quorum can't pair the rows, and it returns no test, with the reason "Repeated inputs need the column that names each subject: use SetSubjectIdentifier."
4. There are no other inputs. One categorical output with one repeated input leads to the family of tests of related counts.

Second, Quorum reads the data and counts two things: the measurements (the levels of `time`) and the categories of the output (the levels of `confidence`):

```csv
Measurements,Output categories,Test
2,2,McNemar's test
2,3 or more,the McNemar-Bowker test
3 or more,2,Cochran's Q test
3 or more,3 or more,"no test yet: the run stops with a message that this test isn't available"
```

SkillsCheck has 2 measurements and 3 categories, so Quorum runs the McNemar-Bowker test. The output's first sentence quoted above is this second stage, in words.

Notice what would happen with `AddCategoricalInput("time")` in place of `AddRepeatedInput("time")`. Quorum would treat Before and After as two groups of different people, 100 people in all, and run a chi-squared test of independence. That test ignores that each person answered twice, so it can't count who moved from one category to another. The repeated input and the subject identifier are what let Quorum build the before-and-after table.

## Engage

The goal of this activity is to design a study for which the McNemar-Bowker test is the right choice. Work in pairs, on paper or with index cards.

A school wants to know whether a new orientation changes how first-year students feel about asking for help: Uncomfortable, Unsure or Comfortable.

1. Write a plan for collecting the data. Say who is measured, when, and what each person answers.
2. Sketch the first four rows of the data file in long form, with its column names. Mark which column is the subject identifier, which is the repeated input and which is the output.
3. List two things that would make the McNemar-Bowker test the wrong choice. For example, what happens if different students answer before and after, or if there are three measurements instead of two?
4. Several cells of the before-and-after table might be nearly empty. Why does that matter for a test whose p-value comes from an approximation, and how would the plan's number of students help?

Then discuss:
- A significant result says the table isn't symmetric. Does it say in which direction students moved? Where in the output would you find that?
- If every student also improved because the year went on, how could the plan separate the orientation's effect from the effect of time?

## Wrap up

The McNemar-Bowker test extends McNemar's test to outputs with three or more categories, asking whether as many people moved each way between every pair of categories. Quorum chooses it from the roles (a categorical output measured repeatedly on the same people) and then from the data (two measurements, three or more categories). What does symmetry mean in a before-and-after table, and what does a lack of symmetry leave unsaid?

Next: [Comparing Several Related Categories: Cochran's Q Test](../Categories/CompareSeveralRelatedCategories.md).

## References

1. McNemar, Q. (1947). [Note on the sampling error of the difference between correlated proportions or percentages](https://doi.org/10.1007/BF02295996). *Psychometrika, 12*(2), 153–157.
2. Bowker, A. H. (1948). [A test for symmetry in contingency tables](https://doi.org/10.1080/01621459.1948.10483284). *Journal of the American Statistical Association, 43*(244), 572–574.
3. Stuart, A. (1955). [A test for homogeneity of the marginal distributions in a two-way classification](https://doi.org/10.1093/biomet/42.3-4.412). *Biometrika, 42*(3–4), 412–416.
4. Maxwell, A. E. (1970). [Comparing the classification of subjects by two independent judges](https://doi.org/10.1192/bjp.116.535.651). *British Journal of Psychiatry, 116*(535), 651–655.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Categories/CompareTwoRelatedCategoriesSeveralLevelsExample.quorum`, data `StudentChoices/Data/SkillsCheck.csv`. The page's code is that example's `Run` action without its class, as a top-level program, with the path changed to `SkillsCheck.csv`.
- **Data table (added 2026-12-01):** the full CSV (100 rows), generated from `StudentChoices/Data/SkillsCheck.csv` by script, not typed. It is folded inside a `<details>` element, closed by default, whose `<summary>` names the file, the row count and the columns, so the format (long: two rows per person) is clear without opening it. Inside is an HTML table in a scrolling `div` with `role="region"`, an `aria-label` and `tabindex="0"`, plus a `<caption>` and `<th scope="col">` headers. WCAG 2.1 AA points: `details`/`summary` is keyboard-operable and exposes its expanded state natively (2.1.1, 4.1.2); the focusable region lets keyboard users scroll it (2.1.1); `caption` and `scope` give the structure (1.3.1); the height is in em, so it grows with text size (1.4.4); data tables are exempt from reflow's no-two-way-scrolling rule (1.4.10). The site's CSS must keep a visible focus outline on the region (2.4.7), which inline styles can't set. Like the MathML, the website converter has to pass the HTML through, with no blank lines inside the block.
- **Output:** both quoted sentences are copied from the StudentChoices log ([39/79]): the first from the formal summary's decision sentence, the second its test sentence. They match R's reference (`References/Categories/CompareTwoRelatedCategoriesSeveralLevelsExample.txt`: chi-squared = 9, df = 3, p = 0.0293). The before-and-after table was counted from the CSV by script and matches R's table, and its totals match the log's counts at each time (Before 22/18/10, After 17/14/19).
- **How the choice is made (code trace for "How Quorum Chooses the Test"):**
  - Roles: `TestChooser:ChooseComparison`, one categorical output with `repeated > NONE`, `inputs = NONE` and `repeated = ONE`, gives `COMPARE_COUNTS` "compare counts across measurements (McNemar, McNemar-Bowker or Cochran's Q)" (`Statistics/Decisions/TestChooser.quorum:548–551`). Any other input gives no test (`:552–554`).
  - The missing subject identifier: `RolesAreSupported` (`TestChooser.quorum:616–619`); the quoted reason is copied from there.
  - Running: `RunStep` puts `time` as a within-subjects factor, `person` as the subject and `confidence` as the dependent variable (`AddHeaders`, `:3574–3594`) and calls the standard library's `CompareCounts:Calculate` (`:1051–1058`). The library's `SelectTest` sends a repeated design to `CompareSeveralRelatedCounts` (quorum-language `Libraries/Compute/Statistics/Tests/CompareCounts.quorum:128–145`), which picks the test from the number of measurements and output categories (`:205–218`): the page's four-row table is that `if`. Quorum then names the result class from the library's test name and writes the decision sentence (`TestRunner.quorum:1450`).
  - **3 or more measurements with 3 or more categories:** the library calls `alert` (`CompareCounts.quorum:218`), and the main step in `TestChooser:Run` (`:297–313`) has no `detect`, so the run stops with an error rather than returning a NoTestResult. The page says "the run stops with a message" to match. This is from reading the code; it hasn't been run. It also contradicts the NoTest page's claim that `Run` doesn't stop with an error for missing tests: a question for the design system.
  - `AddCategoricalInput("time")` instead: `ChooseComparison` gives the chi-squared test of independence (`:3087–3089`), crossed over all 100 rows.
- **Symmetry versus marginal homogeneity:** Bowker's null is symmetry, which implies equal totals but not the other way around for k ≥ 3 (the circle example on the page has equal totals and isn't symmetric). The example's question ("does confidence shift?") is strictly about the totals. I computed the Stuart-Maxwell test from the CSV by script: χ²(2) = 8.97, p = .011, so the conclusion here doesn't depend on which null is used. Not checked against R (no R on this machine). The library's doc comment for `CompareSeveralRelatedCounts` gives "H0: The two variables are independent" (`CompareCounts.quorum:154–155`), which is the null of a test of independence, not of symmetry: a library documentation question.
- **Library check:**
  - `ModelDesign:SetSubjectIdentifier` `:1169`, `AddRepeatedInput` `:541`, `AddCategoricalOutput` `:479`, `Run(DataFrame)` `:1741` (`Statistics/Decisions/ModelDesign.quorum`).
  - `TestResult:GetFormalSummary` `Results/TestResult.quorum:336`.
  - The result class is `CompareTwoRelatedCategoriesSeveralLevelsResult` (`Results/Categories/CompareTwoRelatedCategoriesSeveralLevelsResult.quorum:46`): "two measurements and three or more categories: the McNemar-Bowker test", degrees of freedom k(k − 1)/2.
  - The Log's key numbers give Cohen's g = 0.3667. That is the mean of the three pairs' g values (0.2, 0.5, 0.4), not g from the pooled off-diagonal counts (17 / 21 − 0.5 = 0.31). It's not in the formal summary or on the page. On 2026-11-30 the library's divisor was corrected from k categories to the number of pairs; with k = 3 both are 3, so the log still gives 0.3667. Whether averaging the pairs' g is the intended definition is still a library question.
- **The "with two categories it gives the same answer as McNemar's test without a continuity correction"** follows from the equation (one pair, one term); not run in Quorum.
- **Engage kind:** Design the study.
- **Engage answers:**
  1–2. The same students answer before and after the orientation; columns such as `student,time,comfort` with rows `S01,Before,Unsure`, `S01,After,Comfortable`, ... Subject identifier `student`, repeated input `time`, output `comfort`.
  3. Different students at each time (independent groups: a chi-squared test of independence, with `time` as a categorical input); three measurements (with two categories Cochran's Q; with three or more categories and three or more measurements there is no test, and the run stops: the standard library's `CompareCounts` alerts "A CompareCounts test using 3 or more input categories and 3 or more output categories is not available yet. Formal Test: Log-Linear Analysis", `CompareCounts.quorum:218`); a numerical or ranked rating instead of categories.
  4. Pairs of cells with very few people give unstable terms, and the chi-squared approximation is poor; more students fill the off-diagonal cells. (Unlike the test of independence, Quorum's result for this test gives no small-count warning.)
  - Direction: no; the test is overall. The counts at each time in the formal summary (High rose from 10 to 19), or the before-and-after table's cells above and below the diagonal, show the direction.
  - Time: a comparison group without the orientation, ideally assigned at random.
- **References checked** with `Tools/checkdoi.py` (Crossref): [1] and [2] on 2026-11-30, [3] and [4] on 2026-12-01. All four DOIs resolve, and the authors, year, title, journal, volume, issue and pages match.
- **To verify (written from memory):** Bowker's test as an extension of McNemar's; the name "Bowker's test" being common; that Stuart (1955) and Maxwell (1970) are the usual sources for the marginal homogeneity test (the Crossref titles fit, but I haven't read the papers).
