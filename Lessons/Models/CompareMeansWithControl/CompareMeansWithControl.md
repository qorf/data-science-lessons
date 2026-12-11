# Comparing Means with a Control: Analysis of Covariance (ANCOVA)

## Overview

An **analysis of covariance (ANCOVA)** asks whether groups' averages differ once something measured beforehand is taken into account. Quorum runs it when a design has one numerical output, a categorical input that splits the data into groups, and a numerical control: a variable to hold constant, such as a pretest. Before the ANCOVA, Quorum checks that the control relates to the output in the same way in every group.

### Goals

- Name the test both ways: comparing means with a control, and the analysis of covariance (ANCOVA).
- Read an adjusted mean as a group's mean if every group had started at the same pretest.
- Run the test with a model design, read its formal summary, and pull out chosen numbers with a listener.
- Decide when holding a variable constant is fair, and when it can mislead.

## Warm up

Three programs end with a posttest. The Mentoring group scored highest, but it also started with the highest pretest. How much of its lead came from the program, and how much from where its students began?

### Vocabulary

```csv
Term,Definition
Control variable (covariate),"A numerical variable held constant in the comparison, such as a score measured before the program began."
Adjusted mean,"A group's mean output if every group had the same value of the control variable, its overall mean."
Regression slope,"How much the output changes, on average, for each one-point change in the control variable."
Homogeneity of regression slopes,"The assumption that the control relates to the output with the same slope in every group."
Partial eta squared,"The share of the output's variation that an effect explains, leaving out what the other effects explain."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
AddNumericalControl,"design:AddNumericalControl(""pretest"")","Names a numerical column to hold constant while the groups are compared."
TestResultListener,class CovarianceNumbers is TestResultListener,"A class whose Visit actions receive each result in a test's sequence, each as its own class."
VisitSequence,result:VisitSequence(reporter),"Sends every step of the sequence to the listener, in the order the steps ran: here the slopes check, then the ANCOVA."
```

## Explore

### What the Test Is

The test compares means with a control. Its technical name is the **analysis of covariance (ANCOVA)**: an analysis of variance (ANOVA) with a numerical control variable added to the model. Ronald A. Fisher developed it for agricultural field trials, where a plot's yield before a treatment helps explain its yield after. William G. Cochran's 1957 review is the standard account of what it does and when it helps [1]. A control variable makes the comparison more precise by removing variation the groups share, and it adjusts each group's mean to the same starting point. Gregory Miller and Jean Chapman argue that this adjustment is often misused: when groups were not randomly assigned and differ on the control, holding it constant can produce a comparison that no real group fits [2].

### The Equations

The ANCOVA fits one regression slope b for the control within the groups, then moves each group's mean along that slope to the overall mean of the control. For group i, with output mean ȳᵢ, control mean x̄ᵢ, and overall control mean x̄:

<math display="block">
  <msub><mover><mi>y</mi><mo>¯</mo></mover><mrow><mi>i</mi><mo>,</mo><mtext>adj</mtext></mrow></msub>
  <mo>=</mo>
  <msub><mover><mi>y</mi><mo>¯</mo></mover><mi>i</mi></msub>
  <mo>−</mo><mi>b</mi>
  <mo>(</mo>
  <msub><mover><mi>x</mi><mo>¯</mo></mover><mi>i</mi></msub>
  <mo>−</mo>
  <mover><mi>x</mi><mo>¯</mo></mover>
  <mo>)</mo>
</math>

Each effect is then tested with an F ratio: the effect's mean square (its sum of squares divided by its degrees of freedom) over the mean square error (MSE), the variation left unexplained once the control and the groups are both in the model:

<math display="block">
  <mi>F</mi><mo>=</mo>
  <mfrac>
    <mrow><msub><mi>SS</mi><mtext>effect</mtext></msub><mo>/</mo><msub><mi>df</mi><mtext>effect</mtext></msub></mrow>
    <mi>MSE</mi>
  </mfrac>
</math>

The slopes check fits the same model with a group × control interaction added. If that interaction is significant, the groups' slopes differ, and there is no single adjusted difference between them.

### Running It

The data set PretestPosttest is imaginary: 60 students, 20 in each of three programs (Mentoring, Standard and Workshop), with a `pretest` before the program and a `posttest` after it. The code below names the program as the input, the pretest as the control, and the posttest as the output.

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
TestResult result = design:Run(frame)
output result:GetFormalSummary()
```

Its output begins with each group's unadjusted mean and the slopes check, which was not significant, F(2, 54) = 0.03, p = .973. Then it reports the test:

> After adjustment for pretest, posttest differed significantly across program, F(2, 56) = 18.96, MSE = 22.50, p < .001, ηp² = .40, 95% CI [.19, .54].

Here MSE is the mean square error, ηp² is partial eta squared, and CI is a confidence interval. The summary goes on to give each adjusted mean and to compare each pair of them with a Bonferroni correction. By hand: the pooled within-group slope is about 0.70, so Mentoring's adjusted mean is 65.92 − 0.70 × (53.04 − 50.01) ≈ 63.79, the value the output reports.

A listener picks out chosen numbers from each step instead of the whole write-up. The listener class below receives the slopes check and then the ANCOVA. Because it is a class, the program puts its steps in a `Main` class:

A Quorum file holds one class, so this program has two files: `Main.quorum` and `CovarianceNumbers.quorum`.

> **Block editor:** starting program, `Main.quorum`:

```quorum
use Libraries.Compute.Statistics.DataFrame
use Libraries.Compute.Statistics.Decisions.ModelDesign
use Libraries.Compute.Statistics.Decisions.Results.TestResult

class Main
    action Main
        DataFrame frame
        frame:Load("PretestPosttest.csv")
        ModelDesign design
        design:AddCategoricalInput("program")
        design:AddNumericalControl("pretest")
        design:AddNumericalOutput("posttest")
        TestResult result = design:Run(frame)
        CovarianceNumbers reporter
        result:VisitSequence(reporter)
    end
end
```

> **Block editor:** a second file in the same program, `CovarianceNumbers.quorum`:

```quorum
use Libraries.Compute.Statistics.Decisions.TestResultListener
use Libraries.Compute.Statistics.Decisions.Results.Checks.CheckEqualSlopesResult
use Libraries.Compute.Statistics.Decisions.Results.Models.CompareMeansWithControlResult
use Libraries.Compute.Statistics.Decisions.Results.Parts.EffectTest
use Libraries.Compute.Statistics.Decisions.Results.Parts.AdjustedMean

class CovarianceNumbers is TestResultListener
    action VisitCheckEqualSlopes(CheckEqualSlopesResult result)
        output "Slopes check: F = " + result:GetStatistic() + ", p = " + result:GetModelSignificance()
    end

    action VisitCompareMeansWithControl(CompareMeansWithControlResult result)
        EffectTest programRow = result:GetRow("program")
        output "program: F = " + programRow:GetF() + ", partial eta squared = " + programRow:GetPartialEtaSquared()
        AdjustedMean mentoring = result:GetAdjustedMean("program", "Mentoring")
        output "Mentoring, adjusted: " + mentoring:GetMean()
    end
end
```

## Engage

The goal of this activity is to discover what happens when the ANCOVA's assumption fails. Work in pairs, in the block editor.

1. The same data set has a third score, `retest`. Before changing anything, predict: if the output becomes `retest`, which test will Quorum choose? Will the slopes check pass?
2. Change `posttest` to `retest` in the starting program and run it.
3. Compare the two outputs. Does the "Choice" text change? What does the slopes check report this time, and what does the summary then say about the adjusted means?

Then discuss:
- If the slopes differ, "the effect of the program" depends on where a student started. What would a single adjusted difference hide?
- Mentoring's students started higher on the pretest (53.04) than Standard's (47.12). If students had chosen their program, would holding the pretest constant make the groups fair to compare? What would random assignment change?
- The output calls an effect "significant" when p < .05. That cut-off is a convention. Which number in the output tells you how large the program effect is?

## Wrap up

An ANCOVA compares group means as if every group had started at the same value of a control variable. Quorum checks first that the control relates to the output the same way in every group. When is that adjustment a fair comparison, and when does it describe groups that don't exist?

Next: [Comparing Several Related Means with a Control: Repeated Measures ANCOVA](../Models/CompareSeveralRelatedMeansWithControl.md).

## References

1. Cochran, W. G. (1957). [Analysis of covariance: Its nature and uses](https://doi.org/10.2307/2527916). *Biometrics, 13*(3), 261–281.
2. Miller, G. A., & Chapman, J. P. (2001). [Misunderstanding analysis of covariance](https://doi.org/10.1037/0021-843X.110.1.40). *Journal of Abnormal Psychology, 110*(1), 40–48.

---

## Review notes (not part of the page)

- **Source examples:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Models/CompareMeansWithControlExample.quorum` (Running It) and `CompareMeansWithControlUnequalSlopesExample.quorum` (Engage), data `StudentChoices/Data/PretestPosttest.csv` (README row: parallel slopes for posttest, p = 0.97; boundary: unequal slopes for retest, p < 0.001). The page's code is the first example's `Run` action without its class.
- **Output:** the quoted sentence and the slopes-check numbers are copied from the StudentChoices log ([67/79]). They match R's reference (`References/Models/CompareMeansWithControlExample.txt`): slopes check F = 0.0269, p = 0.973; program F = 18.96, p = 5.1e-07, pes = 0.404; adjusted means 63.79, 54.44, 60.63. The hand calculation is mine from the CSV: pooled within-group slope 0.7009, pretest means 53.04 (Mentoring), 47.12 (Standard), 49.865 (Workshop), overall 50.008; adjusted means 63.795, 54.440, 60.625, matching R. Also ηp² = 853.41 / (853.41 + 56 × 22.50) ≈ .40.
- **Engage output ([68/79]):** the Choice text is the same ANCOVA text; the slopes check gives F(2, 54) = 22.22, p < .001, and the summary adds "the adjusted means hold only at the mean of pretest and should be interpreted with caution". Matches R (F = 22.22, p = 9.1e-08).
- **Library check:**
  - `ModelDesign:AddCategoricalInput` `Statistics/Decisions/ModelDesign.quorum:428`, `AddNumericalControl` `:283`, `AddNumericalOutput` `:238`, `Run(DataFrame)` `:1741`.
  - `TestResult:GetFormalSummary` `Results/TestResult.quorum:336`; `VisitSequence` `:124` (before steps, then itself, then after steps); `GetStatistic` `:586`; `GetModelSignificance` `:576`.
  - `TestResultListener:VisitCheckEqualSlopes` `TestResultListener.quorum:305`, `VisitCompareMeansWithControl` `:309`.
  - `CheckEqualSlopesResult` `Results/Checks/CheckEqualSlopesResult.quorum:56`, its `Visit` `:106` (calls VisitCheckEqualSlopes, so the check does not reach VisitCompareMeansWithControl even though it is a subclass of `CompareMeansWithControlResult`). Its GetStatistic is the added terms' F (comment at `:21`).
  - `CompareMeansWithControlResult:GetAdjustedMean(text, text)` `Results/Models/CompareMeansWithControlResult.quorum:155`, `Visit` `:402`; `GetRow(text)` is inherited from `Results/Means/CompareMeansTableResult.quorum:49`.
  - `EffectTest:GetF` `Results/Parts/EffectTest.quorum:202`, `GetPartialEtaSquared` `:212`; `AdjustedMean:GetMean` `Results/Parts/AdjustedMean.quorum:67`.
  - The sequence: TestChooser adds the slopes check before an ANCOVA (`TestRunner.quorum:859–864`) and links it (`LinkSlopesCheck`, `:874`). The adjusted-mean comparisons are inside the ANCOVA result, not a separate step.
- **Listener output** is not shown on the page, since no listener run is in the StudentChoices log. Not compiled or run.
- **To verify:**
  - Listener layout: one program with `class Main` and the listener class (the user's choice, 2026-11-30). Not compiled.
  - "Ronald A. Fisher developed it for agricultural field trials" is from memory; Cochran (1957) discusses its agricultural origins. A web check found covariance absent from the 1925 first edition of *Statistical Methods for Research Workers* and present by the 1934 fifth edition; the exact edition was not confirmed, so the page gives no year.
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): both DOIs resolve, and authors, year, title, journal, volume and issue match. Crossref gives only the first page (261) for [1]; the last page, 281, is from memory.
- **Engage answers:**
  1. The same ANCOVA: the design is unchanged, so the Choice text is identical apart from the output's name. The slopes check fails.
  2. –3. For `retest`, the slopes check is significant, F(2, 54) = 22.22, p < .001, and the summary warns that the adjusted means describe the groups only at the mean pretest.
  - Discussion: a single adjusted difference hides that the program gap changes with the pretest (it may shrink, grow or reverse across pretest values; I did not check which happens here). Without random assignment, groups that differ on the pretest may differ in other ways too; adjusting for the pretest can't remove those (Miller & Chapman). Random assignment makes pretest differences chance differences, so the ANCOVA then mainly adds precision. Effect size: ηp² = .40 and its interval, and the adjusted mean differences.
- **Second pass (2026-12-01):** Engage answer 1 said the Choice text is identical; it differs in the output's name (posttest vs retest, [67/79] and [68/79]). Updated stale line numbers.
- **Data table (2026-12-01):** the page now shows PretestPosttest.csv (60 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
