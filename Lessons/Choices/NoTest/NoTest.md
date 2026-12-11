# Designs With No Test Yet

## Overview

Some designs are reasonable studies that Quorum can't analyze yet. For the designs Quorum recognizes as unsupported, `Run` doesn't stop with an error or quietly run the wrong test: it returns a **NoTestResult**, a result with no statistics and a reason saying what is missing. This page covers five examples of designs that lead there, and the methods statisticians use for each. There are others, and a NoTestResult's reason can also point to a mistake in the design itself, such as repeated inputs without `SetSubjectIdentifier`.

### Goals

- Recognize five examples of designs that have no test in Quorum yet.
- Name a method that would analyze each one, such as logistic regression or the Scheirer-Ray-Hare test.
- Read a NoTestResult's reason and use it to change the design.
- Decide whether a nearby design Quorum can run still answers the study's question.

## Warm up

A store's checkout can take cash or a card, but not both at once for the same purchase. Is that a problem with your purchase, or with the checkout? What would you do?

### Vocabulary

```csv
Term,Definition
Factorial design,"A design with two or more categorical inputs, such as feedback type and feedback timing."
Encoding,"Turning a category into numbers, such as 1 for one program and 0 for the others, so a regression can use it."
Logistic regression,"A regression that predicts the chance of a categorical result, such as pass or fail."
Multivariate,"Having several outputs analyzed together, such as accuracy and speed."
NoTestResult,"The result Quorum returns when no test fits the design yet, with the reason."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
AddNumericalInput,"design:AddNumericalInput(""pretest"")","Names a numerical column as an input."
NoTestResult,"NoTestResult none = cast(NoTestResult, result)","Treats the result as a NoTestResult, to use its own actions."
GetReason,output none:GetReason(),"Gives the reason no test fits the design."
AddNumericalControl,"design:AddNumericalControl(""pretest"")","Names a numerical column to control for, rather than to study."
```

## Explore

### What No Test Means

A NoTestResult isn't a test. In the five examples here, it means the design asks a fair question that the standard library has no method for yet. Each of the five designs has methods in the statistics literature:

1. **A categorical output with two categorical inputs**, such as pass or fail by time and by confidence. This needs a **log-linear model**, which models the counts in a table with three or more categorical variables, developed by Martin Birch [1] and Leo Goodman [2], among others; or **logistic regression**, from David Cox in 1958 [3], later placed within the generalized linear models of John Nelder and Robert Wedderburn [4].
2. **A categorical input and a numerical input, with no control**, such as program and pretest. This needs a **regression with encoded categories**. Daniel Suits described encoding categories as "dummy variables" in 1957 [5], and Jacob Cohen showed in 1968 that ANOVA and related tests can all be written as regressions this way [6].
3. **Ranks compared across two inputs.** This needs a factorial rank test, such as the **Scheirer-Ray-Hare test** of 1976 [7], which extends the Kruskal-Wallis test to two inputs. A later method, the **aligned rank transform**, was presented by Jacob Wobbrock and colleagues in 2011 [8].
4. **Several outputs, with groups and repeated measurements together** (a multivariate mixed design). This needs a **doubly multivariate** analysis, which treats several outputs at several times as one set. Ralph O'Brien and Mary Kaiser described the multivariate approach to repeated measures in 1985 [9], and Robert Boik gave the conditions for a multivariate mixed model in 1988 [10].
5. **Two inputs without assuming equal variances.** This needs a factorial test that allows unequal variances, such as the **Welch-James** approach: G. S. James's 1951 test for several groups with unequal variances [11], generalized by Søren Johansen in 1980 [12].

### The Equation

The second design shows what encoding means. With three programs, a regression of posttest on pretest and program uses two encoded columns, d<sub>2</sub> and d<sub>3</sub>:

<math display="block">
  <mi>posttest</mi><mo>=</mo>
  <msub><mi>b</mi><mn>0</mn></msub><mo>+</mo>
  <msub><mi>b</mi><mn>1</mn></msub><mo>·</mo><mi>pretest</mi><mo>+</mo>
  <msub><mi>b</mi><mn>2</mn></msub><msub><mi>d</mi><mn>2</mn></msub><mo>+</mo>
  <msub><mi>b</mi><mn>3</mn></msub><msub><mi>d</mi><mn>3</mn></msub><mo>+</mo>
  <mi>e</mi>
</math>

Here d<sub>2</sub> is 1 for a student in the second program and 0 otherwise, and d<sub>3</sub> the same for the third program; the first program has both at 0. Then b<sub>0</sub> is the first program's predicted posttest at a pretest of 0, b<sub>1</sub> is how much posttest rises with each point of pretest, b<sub>2</sub> and b<sub>3</sub> are how far the second and third programs sit from the first, and e is what the model doesn't explain. Quorum has no encoding step yet, so it can't build this model.

### Running It

The data set PretestPosttest is imaginary: 60 students in three programs (Mentoring, Standard and Workshop), 20 in each, with a `pretest` and a `posttest` score. The code names program and pretest as inputs, runs the design, and then asks the NoTestResult for its reason.

<details>
<summary>The data: PretestPosttest.csv, 60 rows, columns student, program, pretest, posttest, confidence and retest</summary>
<div role="region" aria-label="PretestPosttest data table" tabindex="0" style="max-height: 20em; overflow: auto;">
<table>
<caption>PretestPosttest.csv (imaginary): 60 rows</caption>
<thead><tr><th scope="col">student</th><th scope="col">program</th><th scope="col">pretest</th><th scope="col">posttest</th><th scope="col">confidence</th><th scope="col">retest</th></tr></thead>
<tbody>
<tr><td>S01</td><td>Standard</td><td>45.2</td><td>44</td><td>43.8</td><td>62.8</td></tr>
<tr><td>S02</td><td>Standard</td><td>43.7</td><td>48.3</td><td>43.2</td><td>72.1</td></tr>
<tr><td>S03</td><td>Standard</td><td>52.3</td><td>56.4</td><td>48.7</td><td>67.2</td></tr>
<tr><td>S04</td><td>Standard</td><td>47.1</td><td>47.6</td><td>45.7</td><td>72.5</td></tr>
<tr><td>S05</td><td>Standard</td><td>33</td><td>38.7</td><td>40.2</td><td>59.1</td></tr>
<tr><td>S06</td><td>Standard</td><td>46.3</td><td>58</td><td>47.5</td><td>64.2</td></tr>
<tr><td>S07</td><td>Standard</td><td>42.3</td><td>44.3</td><td>48</td><td>62.7</td></tr>
<tr><td>S08</td><td>Standard</td><td>65.8</td><td>64.3</td><td>53.8</td><td>83.8</td></tr>
<tr><td>S09</td><td>Standard</td><td>26.7</td><td>35.1</td><td>37</td><td>48.3</td></tr>
<tr><td>S10</td><td>Standard</td><td>35.7</td><td>46.6</td><td>52.5</td><td>60</td></tr>
<tr><td>S11</td><td>Standard</td><td>46.6</td><td>56</td><td>38.5</td><td>65.1</td></tr>
<tr><td>S12</td><td>Standard</td><td>57.3</td><td>58.2</td><td>52.6</td><td>73.5</td></tr>
<tr><td>S13</td><td>Standard</td><td>56.3</td><td>59.6</td><td>44.9</td><td>77.7</td></tr>
<tr><td>S14</td><td>Standard</td><td>29.1</td><td>47.4</td><td>41.2</td><td>52.2</td></tr>
<tr><td>S15</td><td>Standard</td><td>49.2</td><td>63.9</td><td>49.5</td><td>62.2</td></tr>
<tr><td>S16</td><td>Standard</td><td>53.9</td><td>55.2</td><td>42.1</td><td>75.2</td></tr>
<tr><td>S17</td><td>Standard</td><td>59.4</td><td>59.9</td><td>55.2</td><td>77</td></tr>
<tr><td>S18</td><td>Standard</td><td>46.1</td><td>50.5</td><td>37.1</td><td>63.5</td></tr>
<tr><td>S19</td><td>Standard</td><td>48.4</td><td>52.8</td><td>45.7</td><td>76.1</td></tr>
<tr><td>S20</td><td>Standard</td><td>58</td><td>61.5</td><td>49.9</td><td>79.2</td></tr>
<tr><td>S21</td><td>Workshop</td><td>46.9</td><td>51.6</td><td>47.2</td><td>54</td></tr>
<tr><td>S22</td><td>Workshop</td><td>50.9</td><td>63.1</td><td>49.4</td><td>59.5</td></tr>
<tr><td>S23</td><td>Workshop</td><td>56</td><td>67.7</td><td>46.3</td><td>57.4</td></tr>
<tr><td>S24</td><td>Workshop</td><td>44.1</td><td>50.7</td><td>48.3</td><td>53.6</td></tr>
<tr><td>S25</td><td>Workshop</td><td>40.8</td><td>60.9</td><td>39.9</td><td>53.1</td></tr>
<tr><td>S26</td><td>Workshop</td><td>52</td><td>57.2</td><td>52.9</td><td>58.2</td></tr>
<tr><td>S27</td><td>Workshop</td><td>57.4</td><td>62.8</td><td>62.2</td><td>66.4</td></tr>
<tr><td>S28</td><td>Workshop</td><td>41.7</td><td>52.4</td><td>51.9</td><td>48.4</td></tr>
<tr><td>S29</td><td>Workshop</td><td>58.4</td><td>74.6</td><td>50.8</td><td>66.2</td></tr>
<tr><td>S30</td><td>Workshop</td><td>53.5</td><td>62.4</td><td>52.6</td><td>56.6</td></tr>
<tr><td>S31</td><td>Workshop</td><td>45.8</td><td>64</td><td>47.7</td><td>43</td></tr>
<tr><td>S32</td><td>Workshop</td><td>51.5</td><td>62.8</td><td>40.6</td><td>55.9</td></tr>
<tr><td>S33</td><td>Workshop</td><td>47.6</td><td>56.8</td><td>49.3</td><td>60.8</td></tr>
<tr><td>S34</td><td>Workshop</td><td>40.5</td><td>49.8</td><td>49.5</td><td>49</td></tr>
<tr><td>S35</td><td>Workshop</td><td>59.3</td><td>60.3</td><td>54.5</td><td>58.4</td></tr>
<tr><td>S36</td><td>Workshop</td><td>42</td><td>57.9</td><td>52.1</td><td>55.6</td></tr>
<tr><td>S37</td><td>Workshop</td><td>58.5</td><td>70.1</td><td>42.2</td><td>58.4</td></tr>
<tr><td>S38</td><td>Workshop</td><td>49.7</td><td>57.6</td><td>46.7</td><td>53</td></tr>
<tr><td>S39</td><td>Workshop</td><td>43.4</td><td>62.2</td><td>45.8</td><td>58.4</td></tr>
<tr><td>S40</td><td>Workshop</td><td>57.3</td><td>65.6</td><td>44.7</td><td>51.7</td></tr>
<tr><td>S41</td><td>Mentoring</td><td>40.5</td><td>57.1</td><td>44</td><td>39.7</td></tr>
<tr><td>S42</td><td>Mentoring</td><td>51.2</td><td>70.3</td><td>55</td><td>39.6</td></tr>
<tr><td>S43</td><td>Mentoring</td><td>36.3</td><td>55.9</td><td>28.9</td><td>40.5</td></tr>
<tr><td>S44</td><td>Mentoring</td><td>73.9</td><td>80.2</td><td>56.9</td><td>37.4</td></tr>
<tr><td>S45</td><td>Mentoring</td><td>58.2</td><td>74.9</td><td>48.8</td><td>35.2</td></tr>
<tr><td>S46</td><td>Mentoring</td><td>50.3</td><td>59.8</td><td>43.5</td><td>38.1</td></tr>
<tr><td>S47</td><td>Mentoring</td><td>39.7</td><td>54.4</td><td>44.3</td><td>35.1</td></tr>
<tr><td>S48</td><td>Mentoring</td><td>44.6</td><td>62.6</td><td>59.7</td><td>36.3</td></tr>
<tr><td>S49</td><td>Mentoring</td><td>66</td><td>69.5</td><td>66.2</td><td>45.3</td></tr>
<tr><td>S50</td><td>Mentoring</td><td>40.3</td><td>50</td><td>54.7</td><td>40.5</td></tr>
<tr><td>S51</td><td>Mentoring</td><td>57.7</td><td>66</td><td>52.1</td><td>37.8</td></tr>
<tr><td>S52</td><td>Mentoring</td><td>40.7</td><td>55.1</td><td>46.7</td><td>34</td></tr>
<tr><td>S53</td><td>Mentoring</td><td>62.5</td><td>70.7</td><td>45.8</td><td>36</td></tr>
<tr><td>S54</td><td>Mentoring</td><td>53</td><td>69.3</td><td>51.6</td><td>39.5</td></tr>
<tr><td>S55</td><td>Mentoring</td><td>69.6</td><td>72.3</td><td>50.6</td><td>39.9</td></tr>
<tr><td>S56</td><td>Mentoring</td><td>48.8</td><td>73.2</td><td>51</td><td>32.1</td></tr>
<tr><td>S57</td><td>Mentoring</td><td>71.3</td><td>88.7</td><td>53.6</td><td>37.6</td></tr>
<tr><td>S58</td><td>Mentoring</td><td>64.9</td><td>70.5</td><td>55.9</td><td>32.5</td></tr>
<tr><td>S59</td><td>Mentoring</td><td>46.3</td><td>55.2</td><td>49.8</td><td>31.7</td></tr>
<tr><td>S60</td><td>Mentoring</td><td>45</td><td>62.7</td><td>55.6</td><td>38.7</td></tr>
</tbody>
</table>
</div>
</details>

> **Block editor:** starting program:

```quorum
use Libraries.Compute.Statistics.DataFrame
use Libraries.Compute.Statistics.Decisions.ModelDesign
use Libraries.Compute.Statistics.Decisions.Results.TestResult
use Libraries.Compute.Statistics.Decisions.Results.NoTestResult

DataFrame frame
frame:Load("PretestPosttest.csv")
ModelDesign design
design:AddCategoricalInput("program")
design:AddNumericalInput("pretest")
design:AddNumericalOutput("posttest")
TestResult result = design:Run(frame)
output result:GetFormalSummary()
NoTestResult none = cast(NoTestResult, result)
output none:GetReason()
```

The formal summary is the reason itself:

> No test: Mixing categorical inputs with numerical or ranked ones needs the categories turned into numbers (encoding), which isn't here yet.

`GetReason` gives the same sentence without "No test:". There are no numbers to calculate by hand: nothing ran.

## Engage

The goal of this activity is to find the nearest design Quorum can run, and decide whether it still answers the question. Work in pairs in the block editor. Each item is one of the five designs (all data sets are imaginary).

1. **Mixed inputs** (the starting program). Change `AddNumericalInput("pretest")` to `AddNumericalControl("pretest")`. Predict what Quorum will choose, run it, and read the "Choice" in the output.
2. **A categorical output with two inputs:** SkillsCheck, with `time` (Before or After) and `confidence` as categorical inputs and `result` (Pass or Fail) as the output. The same 50 people were measured before and after training. Change the design so `time` is a repeated input with `person` as the subject, and drop `confidence`. Predict what Quorum will choose.
3. **Ranks across two inputs:** FeedbackStudy, with `feedback` and `timing` as inputs, `score` as the output, and `Nonparametric(true)`. Remove the nonparametric option. Predict what Quorum will choose, and say what assumption you have just taken on.
4. **Two inputs with unequal variances:** the same design with `AssumeEqualVariances(false)`. Keep the option and remove `timing` instead. Predict what Quorum will choose.
5. **Several outputs over time:** OutcomesOverTime, with `group`, repeated `time`, and both `accuracy` and `speed` as outputs. Read the reason it gives, and follow its advice.

Then discuss:
- For each change, does the new design still answer the study's original question? Which changes answered a different, smaller question?
- In item 2, which was wrong to begin with: the missing test, or the design?
- Some workarounds, such as testing each output separately in item 5, run more tests. What does that do to the chance of a significant result by luck, given the p < .05 convention?

## Wrap up

A NoTestResult usually means the design is reasonable but its method isn't in the standard library yet; sometimes its reason points to a mistake in the design instead. Its reason says what is missing and, often, what to try instead. Before you take a nearby design that Quorum can run, ask: does it still answer my question?

Next: [Choosing Pairwise Comparisons: Every Pair, Chosen Pairs, or Building on a Significant Test](../Choices/ChoosingPairwiseComparisons.md).

## References

1. Birch, M. W. (1963). [Maximum likelihood in three-way contingency tables](https://doi.org/10.1111/j.2517-6161.1963.tb00504.x). *Journal of the Royal Statistical Society Series B: Statistical Methodology, 25*(1), 220–233.
2. Goodman, L. A. (1970). [The multivariate analysis of qualitative data: Interactions among multiple classifications](https://doi.org/10.1080/01621459.1970.10481076). *Journal of the American Statistical Association, 65*(329), 226–256.
3. Cox, D. R. (1958). [The regression analysis of binary sequences](https://doi.org/10.1111/j.2517-6161.1958.tb00292.x). *Journal of the Royal Statistical Society Series B: Statistical Methodology, 20*(2), 215–232.
4. Nelder, J. A., & Wedderburn, R. W. M. (1972). [Generalized linear models](https://doi.org/10.2307/2344614). *Journal of the Royal Statistical Society. Series A (General), 135*(3), 370–384.
5. Suits, D. B. (1957). [Use of dummy variables in regression equations](https://doi.org/10.1080/01621459.1957.10501412). *Journal of the American Statistical Association, 52*(280), 548–551.
6. Cohen, J. (1968). [Multiple regression as a general data-analytic system](https://doi.org/10.1037/h0026714). *Psychological Bulletin, 70*(6, Pt. 1), 426–443.
7. Scheirer, C. J., Ray, W. S., & Hare, N. (1976). [The analysis of ranked data derived from completely randomized factorial designs](https://doi.org/10.2307/2529511). *Biometrics, 32*(2), 429–434.
8. Wobbrock, J. O., Findlater, L., Gergle, D., & Higgins, J. J. (2011). [The aligned rank transform for nonparametric factorial analyses using only ANOVA procedures](https://doi.org/10.1145/1978942.1978963). In *Proceedings of the SIGCHI Conference on Human Factors in Computing Systems* (pp. 143–146).
9. O'Brien, R. G., & Kaiser, M. K. (1985). [MANOVA method for analyzing repeated measures designs: An extensive primer](https://doi.org/10.1037/0033-2909.97.2.316). *Psychological Bulletin, 97*(2), 316–333.
10. Boik, R. J. (1988). [The mixed model for multivariate repeated measures: Validity conditions and an approximate test](https://doi.org/10.1007/BF02294401). *Psychometrika, 53*(4), 469–486.
11. James, G. S. (1951). [The comparison of several groups of observations when the ratios of the population variances are unknown](https://doi.org/10.1093/biomet/38.3-4.324). *Biometrika, 38*(3–4), 324–329.
12. Johansen, S. (1980). [The Welch-James approximation to the distribution of the residual sum of squares in a weighted linear regression](https://doi.org/10.1093/biomet/67.1.85). *Biometrika, 67*(1), 85–92.

---

## Review notes (not part of the page)

- **Source examples:** the five in quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Choices/`: `NoTestMixedInputsExample` (PretestPosttest; the page's code), `NoTestCategoricalTwoInputsExample` (SkillsCheck), `NoTestRankedFactorialExample` and `NoTestUnequalVariancesFactorialExample` (FeedbackStudy, through `GetPreparedTest` with `Nonparametric(true)` and `AssumeEqualVariances(false)`), and `NoTestMultivariateMixedExample` (OutcomesOverTime). The starting program is `NoTestMixedInputsExample`'s `Run` without its class, plus the two NoTestResult lines.
- **Output:** the quoted sentence is copied from the StudentChoices log ([79/79]); its formal summary and choice are both that sentence. The other four reasons are in [76/79], [77/79], [78/79] and [18/79]. R has no numbers for these, except `References/Choices/NoTestMultivariateMixedExample.txt`, which keeps R's doubly multivariate results (group:time Pillai = 0.706, F(4, 15) = 8.99, p = .00065) for when the design is added.
- **GetReason's output is not in the log as a line of its own;** the log's key numbers show "reason: " + `none:GetReason()` (quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/KeyNumbers.quorum:70`) as the same sentence without "No test:". The page says so without quoting a separate output.
- **Library check:**
  - `ModelDesign:AddCategoricalInput` at `ModelDesign.quorum:428`, `AddNumericalInput` at `:179`, `AddNumericalOutput` at `:238`, `AddNumericalControl` at `:283`, `AddCategoricalOutput` at `:479`, `AddRepeatedInput` at `:541`, `SetSubjectIdentifier` at `:1169`, `Run(DataFrame)` at `:1741`.
  - `NoTestResult:GetReason` at `Results/NoTestResult.quorum:41` (returns `GetChoice():GetReason()`).
  - `TestResult:GetFormalSummary` at `Results/TestResult.quorum:336`.
  - `PreparedTest:Nonparametric` at `PreparedTest.quorum:415`, `AssumeEqualVariances` at `:394`.
  - The five reasons are set in `TestChooser.quorum:502` (ranked factorial), `:523` (unequal variances factorial; a second wording at `:759`), `:544` (mixed inputs), `:564` (categorical output, two inputs) and `:583` (multivariate mixed).
  - The cast is on its own line in a local variable, not chained.
- **Design problem in an example:** `NoTestCategoricalTwoInputsExample` treats `time` as an independent categorical input, but SkillsCheck measures the same 50 people before and after (`StudentChoices/Data/README.md`, row SkillsCheck). Engage item 2 uses this on purpose. The example itself may be worth revisiting.
- **Not run:** the Engage changes haven't been run as written. Expected answers are from the examples that already use those designs.
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): all twelve DOIs resolve, and authors, year, title, journal, volume and issue match. Crossref gives only first pages for [4] and [7]; their last pages (384, 434) are from memory. Crossref gives [6]'s issue as "6, Pt.1", written here as "6, Pt. 1".
- **To verify (written from memory):** Birch (1963) and Goodman (1970) as early sources of log-linear models (the usual textbook is Bishop, Fienberg and Holland, 1975, not cited); Cox (1958) as the origin of logistic regression, and its later place in generalized linear models; that Suits (1957) used the name "dummy variables"; that Scheirer-Ray-Hare extends Kruskal-Wallis to two factors; Boik (1988)'s topic as stated (the title supports it); Johansen (1980) as the generalization of James's test.
- **Engage answers:**
  1. An ANCOVA (`CompareMeansWithControlExample`, log: "analysis of covariance (ANCOVA)", after the equal slopes check). It answers a slightly different question: program differences adjusted for pretest, assuming parallel slopes.
  2. McNemar's test (`CompareTwoRelatedCategoriesExample`, log: "McNemar's Test For Symmetry", p = .004 per the data README). The design was wrong: time is repeated, not an independent input; dropping confidence gives up part of the question.
  3. A factorial ANOVA (`CompareMeansAcrossFactorsExample` runs FeedbackStudy this way, though it also adds the interaction with `AddInputInteraction`; the choice is the same without it, since `ChooseComparison` only rejects interactions that aren't all categorical, `TestChooser.quorum:612`). It takes on the ANOVA's normality and equal-variance assumptions.
  4. Welch's ANOVA on feedback alone would be expected, but feedback has only two levels (Spoken, Written), so the expected choice is Welch's t-test. It loses the timing question.
  5. The reason suggests comparing across groups or across times alone, or a mixed ANOVA on each output (`CompareMixedMeansExample`). Two separate tests raise the chance of a false positive; a correction such as Bonferroni's is one answer.
- **Second pass (2026-12-01):**
  - The page said "the five designs" with no test and that a NoTestResult always means a reasonable design. The chooser has more no-test reasons, and some point to design mistakes: no subject identifier (`TestChooser.quorum:618`), no output (`:490`), a numerical random effect (`:300`). The page now says "five examples" and mentions design mistakes.
  - **Not every unsupported design returns a NoTestResult** (from reading the code; not run): a categorical output measured 3 or more times with 3 or more categories gets the `COMPARE_COUNTS` choice (`TestChooser.quorum:550`), then the standard library's `CompareCounts` alerts (quorum-language `Libraries/Compute/Statistics/Tests/CompareCounts.quorum:218`), and `TestChooser:Run`'s main step (`:297–313`) has no `detect`, so the run stops with an error. Hence "for the designs Quorum recognizes as unsupported" in the overview.
  - Fixed the interaction note in Engage answer 3 and updated stale line numbers.
- **Data table (2026-12-01):** the page now shows PretestPosttest.csv (60 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
