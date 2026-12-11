# Comparing the Means of Several Outputs with a Control: MANCOVA

## Overview

A **multivariate analysis of covariance (MANCOVA)** asks whether groups differ on several outputs taken together, once something measured beforehand is taken into account. Quorum runs it when a design has two or more numerical outputs, a categorical input that splits the data into groups, and a numerical control. Before the MANCOVA, Quorum checks that the control relates to the outputs in the same way in every group.

### Goals

- Name the test both ways: comparing the means of several outputs with a control, and the multivariate analysis of covariance (MANCOVA).
- Read Pillai's trace as a measure of how much of the outputs' joint variation an effect explains.
- Run the test with a model design and tell the slopes check apart from the test in its formal summary.
- Argue whether a study calls for one MANCOVA or a separate analysis for each output.

## Warm up

Three programs aim to raise both a posttest score and students' confidence. Students started at different pretest levels. Would you test each outcome on its own, or ask one question about both at once? What could go wrong with each choice?

### Vocabulary

```csv
Term,Definition
Multivariate,"Involving several outputs analyzed together rather than one at a time."
Control variable (covariate),"A numerical variable held constant in the comparison, such as a pretest."
Eigenvalue,"A number that measures how strongly the groups pull apart along one combination of the outputs."
Pillai's trace,"A statistic between 0 and 1 that adds up how much an effect explains along each combination of the outputs."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
AddNumericalOutput (twice),"design:AddNumericalOutput(""confidence"")","Adding a second numerical output asks Quorum to compare the outputs together."
AddNumericalControl,"design:AddNumericalControl(""pretest"")","Names a numerical column to hold constant while the groups are compared."
```

## Explore

### What the Test Is

The test compares the means of several outputs with a control. Its technical name is the **multivariate analysis of covariance (MANCOVA)**: a multivariate analysis of variance (MANOVA) with a control variable added, as an analysis of covariance (ANCOVA) adds one to an analysis of variance (ANOVA). It has no single inventor. Its test statistics come from the MANOVA: Samuel Wilks introduced his lambda in 1932 [1], and K. C. Sreedharan Pillai proposed the trace that bears his name in 1955 [2]. Quorum reports Pillai's trace in its summary. Chester Olson's 1976 comparison found it the most robust of the four common statistics when assumptions are not met [3].

### The Equations

For each effect, the MANCOVA builds two matrices from the outputs: H, the variation the effect explains, and E, the variation left over, both after the control is held constant. The eigenvalues λ₁, λ₂, … of HE⁻¹ measure how strongly the groups separate along each combination of the outputs. Pillai's trace V adds them up, each scaled to lie between 0 and 1:

<math display="block">
  <mi>V</mi><mo>=</mo>
  <munder><mo>∑</mo><mi>i</mi></munder>
  <mfrac>
    <msub><mi>λ</mi><mi>i</mi></msub>
    <mrow><mn>1</mn><mo>+</mo><msub><mi>λ</mi><mi>i</mi></msub></mrow>
  </mfrac>
</math>

V is turned into an approximate F statistic for its p-value. The slopes check fits the same model with a group × control interaction added, and tests that interaction with the same statistics.

### Running It

The data set PretestPosttest is imaginary: 60 students, 20 in each of three programs (Mentoring, Standard and Workshop), with a `pretest`, a `posttest` and a `confidence` rating. The code below names the program as the input, the pretest as the control, and both posttest and confidence as outputs.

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

DataFrame frame
frame:Load("PretestPosttest.csv")
ModelDesign design
design:AddCategoricalInput("program")
design:AddNumericalControl("pretest")
design:AddNumericalOutput("posttest")
design:AddNumericalOutput("confidence")
TestResult result = design:Run(frame)
output result:GetFormalSummary()
```

Its output reports the slopes check first, at the end of its first paragraph. The summary says it is a check of the MANCOVA's assumption and names the interaction it tests, pretest × program, which was not significant, V = 0.01, F(4, 108) = 0.15, p = .962, so the slopes were treated as equal. The second paragraph is the MANCOVA:

> The effect of program on the outputs together was significant by Pillai's trace, V = 0.44, F(4, 112) = 7.91, p < .001.

Here V is Pillai's trace, and F(4, 112) is its approximate F with 4 and 112 degrees of freedom. With two outputs and three groups, V can be at most 2, one for each combination of the outputs.

## Engage

The goal of this activity is to argue for one test or another. Work in pairs, on paper or with index cards. A MANCOVA's neighbors are an ANCOVA for each output separately and a MANOVA without the control. For each study, choose one of the three, and write one sentence of argument on a card:

1. A program aims to raise reading and writing scores, which are strongly related. Students were randomly assigned, and their pretest is known.
2. A team cares only about the posttest; confidence was recorded "just in case."
3. Two outputs, posttest and attendance, measure very different things, and a school board will decide separately about each.
4. The same programs and outputs as this page's data, but no pretest was given.
5. The same as this page's data, but the slopes check is significant.

Then discuss:
- After a significant MANCOVA, a reader asks, "Which output differed?" What would you run next to answer them?
- Running a separate test for each output raises the chance of at least one false "significant" result. How does one multivariate test change that, and what does it give up?

## Wrap up

A MANCOVA compares groups on several outputs at once, with a control variable held constant, and Quorum checks its slopes assumption first. When is one question about all the outputs better than one question about each?

Next: [Grouped Data: Linear Mixed Models](../Models/MixedModel.md).

## References

1. Wilks, S. S. (1932). [Certain generalizations in the analysis of variance](https://doi.org/10.1093/biomet/24.3-4.471). *Biometrika, 24*(3–4), 471–494.
2. Pillai, K. C. S. (1955). [Some new test criteria in multivariate analysis](https://doi.org/10.1214/aoms/1177728599). *The Annals of Mathematical Statistics, 26*(1), 117–121.
3. Olson, C. L. (1976). [On choosing a test statistic in multivariate analysis of variance](https://doi.org/10.1037/0033-2909.83.4.579). *Psychological Bulletin, 83*(4), 579–586.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Models/CompareMeansOfSeveralOutputsWithControlExample.quorum`, data `StudentChoices/Data/PretestPosttest.csv`. The page's code is that example's `Run` action without its class.
- **Output:** the quoted sentence and the slopes-check numbers are copied from the StudentChoices log ([69/79]), re-checked against the log regenerated 2026-11-30 20:39: the slopes check now has its own labeled sentences (fixed 2026-11-30), and the page's description of the first paragraph was rewritten to match. The numbers are unchanged. They match R's reference (`References/Models/CompareMeansOfSeveralOutputsWithControlExample.txt`): MANCOVA program Pillai = 0.4404, F = 7.906, df 4 and 112, p = 1.19e-05; slopes check program:pretest Pillai = 0.0112, F = 0.152, df 4 and 108, p = .962.
- **Unlabeled slopes check:** fixed 2026-11-30. The check now reports only the interaction, framed "Before the multivariate analysis of covariance, we analyzed the homogeneity of regression slopes…", so the slopes model's program effect (F(4, 108) = 7.64) no longer appears in the summary. It still sits at the end of the first paragraph (after the descriptives), not in a paragraph of its own.
- **Mismatch with R (Hotelling-Lawley only):** the library's Hotelling-Lawley F uses a different denominator degrees of freedom (62.57 for the check, 64.97 for the MANCOVA) from R's car (104, 108), so its F and p differ (MANCOVA program: 10.76 vs R 10.62). This is the documented choice, not a bug: the Hotelling-Lawley F uses McKeon's approximation, following statsmodels (`Results/Parts/MultivariateStatistic.quorum:7–10`), as Findings.md records; R uses the other common approximation. Pillai, Wilks and Roy match R. The page uses only Pillai.
- **Library check:**
  - `ModelDesign:AddCategoricalInput` `Statistics/Decisions/ModelDesign.quorum:428`, `AddNumericalControl` `:283`, `AddNumericalOutput` `:238`, `Run(DataFrame)` `:1741`.
  - `TestResult:GetFormalSummary` `Results/TestResult.quorum:336`.
  - Result class `CompareMeansOfSeveralOutputsWithControlResult` (`Results/Models/CompareMeansOfSeveralOutputsWithControlResult.quorum:51`): Type II, all four statistics, no overall model test. The slopes check runs before it unless `IncludeAssumptionChecks(false)` (`TestRunner.quorum:859–864`).
- **"V can be at most 2":** Pillai's trace is at most s = min(number of outputs, effect degrees of freedom) = min(2, 2) = 2. From the definition, not from the log.
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): all three DOIs resolve, and authors, year, title, journal, volume, issue and pages match.
- **To verify (from memory):** Olson (1976) recommending Pillai's trace as the most robust; Pillai's given name (K. C. Sreedharan Pillai). The page does not claim Quorum chose Pillai because of Olson; the result class's comment doesn't say why.
- **Engage answers:**
  1. MANCOVA: related outputs, a pretest to control, random assignment.
  2. ANCOVA on the posttest alone: the extra output isn't part of the question.
  3. A separate ANCOVA for each output (with the multiple-testing caution): the decisions and the constructs are separate.
  4. MANOVA (no control to hold constant).
  5. Neither as is: unequal slopes mean the adjusted comparison holds only at the mean pretest; report how the slopes differ, or model the interaction.
  - Discussion: follow up with a separate ANCOVA for each output (or the discriminant combination). One multivariate test controls the overall false-positive rate across outputs, but it says less about which output differs and can miss an effect confined to one output.
- **Second pass (2026-12-01):** the Hotelling-Lawley note now states the documented approximation instead of "to verify". Updated stale line numbers.
- **Data table (2026-12-01):** the page now shows PretestPosttest.csv (60 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
