# Checking Equal Slopes: Homogeneity of Regression Slopes

## Overview

An analysis of covariance (ANCOVA) compares groups after adjusting for something measured beforehand, such as a pretest. It assumes that the pretest predicts the outcome **at the same rate in every group**: on a graph, each group's line has the same slope. A check of equal slopes asks whether that is so. Quorum runs this check automatically before an ANCOVA, and it can also run it alone.

### Goals

- Name the check both ways: checking equal slopes, and the test of homogeneity of regression slopes.
- Explain the check as a test of an interaction between a group and a control variable.
- Run the check on a data set with a model design, and read its formal summary.
- Predict how the check changes when the output changes, and say what an unequal-slopes result means for an ANCOVA.

## Warm up

Three study programs each give a pretest and a posttest. In one program, students who start high finish much higher. In another, everyone finishes at about the same score, whatever they started at. If you asked "which program is best?", would the answer depend on a student's pretest score?

### Vocabulary

```csv
Term,Definition
Control variable,"A measurement, such as a pretest, that the analysis adjusts for when comparing groups. Also called a covariate."
Slope,"How much the output rises, on average, for each one-point rise in the control variable."
Interaction,"When the effect of one variable depends on the value of another."
Adjusted mean,"A group's mean output, estimated as if every group had the same value of the control variable."
F statistic,"A ratio comparing how much a set of terms explains with how much is left unexplained."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
AddNumericalControl,"design:AddNumericalControl(""pretest"")","Names a numerical column to adjust for, rather than to compare."
GetSlopesCheck,PreparedTest test = design:GetSlopesCheck(frame),"Makes the check of equal regression slopes for the design, ready to run."
Run,TestResult result = test:Run(),"Runs the check and returns its result."
GetFormalSummary,output result:GetFormalSummary(),"Gives the result as a write-up in the style of the American Psychological Association (APA)."
```

## Explore

### What the Test Is

The check asks whether a control variable predicts the output equally in every group. Its technical name is the **test of homogeneity of regression slopes**. It has no single inventor: it is the standard way of testing an ANCOVA's assumption, by adding the interaction between the groups and the control variable to the model and testing whether it explains anything more. Bradley Huitema's book on the ANCOVA describes it, along with what to do when it fails [1]. One alternative when slopes differ is the technique Palmer Johnson and Jerzy Neyman published in 1936, which finds the range of control-variable values where the groups differ significantly [2].

### The Equations

The check fits two models. The ANCOVA's model gives each group its own intercept but one shared slope for the control variable x. The full model adds a slope for each group. The check's F statistic compares how well they fit:

<math display="block">
  <mi>F</mi><mo>=</mo>
  <mfrac>
    <mrow><mo>(</mo><msub><mi>RSS</mi><mi>shared</mi></msub><mo>−</mo><msub><mi>RSS</mi><mi>full</mi></msub><mo>)</mo><mo>/</mo><mi>q</mi></mrow>
    <mrow><msub><mi>RSS</mi><mi>full</mi></msub><mo>/</mo><mo>(</mo><mi>N</mi><mo>−</mo><mi>m</mi><mo>)</mo></mrow>
  </mfrac>
</math>

RSS is the residual sum of squares: how much of the output a model leaves unexplained. RSS_shared is for the model with one shared slope, and RSS_full for the model with a slope for each group. q is the number of added interaction terms (the number of groups minus 1, for one control variable), N is the number of people, and m is the number of terms in the full model. If the groups' slopes are really the same, the extra slopes barely help, and F is small.

### Running It

The data set PretestPosttest is imaginary: 60 students in three programs, Standard, Mentoring and Workshop, 20 each, with a `pretest` and a `posttest` score. The code below names the input, the control variable and the output, and asks for the slopes check.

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
use Libraries.Compute.Statistics.Decisions.PreparedTest
use Libraries.Compute.Statistics.Decisions.Results.TestResult

DataFrame frame
frame:Load("PretestPosttest.csv")
ModelDesign design
design:AddCategoricalInput("program")
design:AddNumericalControl("pretest")
design:AddNumericalOutput("posttest")
PreparedTest test = design:GetSlopesCheck(frame)
TestResult result = test:Run()
output result:GetFormalSummary()
```

The output explains why the check matters, then reports it:

> We tested this with the pretest × program interaction. The added terms were not significant, F(2, 54) = 0.03, p = .973, so the regression slopes were treated as equal across groups.

"pretest × program" is the interaction: the extra slopes. The degrees of freedom are q = 3 − 1 = 2 and N − m = 60 − 6 = 54, since the full model has six terms: an intercept, the pretest's slope, two for the programs and two for the interaction. F = 0.03 is tiny, so the three programs' lines are close to parallel, and an ANCOVA's assumption holds here.

## Engage

The goal of this activity is to predict how the check responds to a different outcome. Work in pairs in the block editor. Before each run, write down your prediction.

1. The data set also has a `retest` column: the same students tested again later. Change the output from `posttest` to `retest`. Predict: will the slopes check pass or fail? Run it.
2. Compare the two formal summaries. Find the sentence that says what the result means for the ANCOVA. What changed, and what does Quorum warn about the adjusted means?
3. Change the output back to `posttest`, and add a second output, `design:AddNumericalOutput("confidence")`. Predict how the output will report the check now that there are two outputs. Run it, and find the sentence that reports the pretest × program interaction.

Then discuss:
- In step 1, the slopes differ. Does that mean the programs don't differ? Why might "which program is best?" now have more than one answer?
- If the slopes differ, should the ANCOVA still be run? What would you report instead, or as well? Consider the Johnson-Neyman technique [2].
- The p < .05 cut-off is a convention. Here the two results were far from it in opposite directions. What would you do with a check that gave p = .06?

## Wrap up

The test of homogeneity of regression slopes checks the ANCOVA's assumption that a control variable predicts the output at the same rate in every group, by testing the group × control interaction. When it fails, a single adjusted comparison can mislead. What does a significant interaction tell you about the study, beyond a failed assumption?

Next: [Comparing Pairs of Means: Tukey's HSD](../Pairwise/CompareMeansPairwise.md).

## References

1. Huitema, B. E. (2011). [*The analysis of covariance and alternatives*](https://doi.org/10.1002/9781118067475) (2nd ed.). Wiley.
2. Johnson, P. O., & Neyman, J. (1936). Tests of certain linear hypotheses and their application to some educational problems. *Statistical Research Memoirs, 1*, 57–93.

---

## Review notes (not part of the page)

- **Source examples:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Checks/CheckEqualSlopesExample.quorum`, data `StudentChoices/Data/PretestPosttest.csv` (60 rows; Standard, Mentoring, Workshop, 20 each, counted from the CSV). Engage uses `CheckUnequalSlopesExample.quorum` (output `retest`) and `CheckEqualSlopesSeveralOutputsExample.quorum` (outputs `posttest` and `confidence`). The page's code is the `Run` action without its class, with `return test:Run()` written as `TestResult result = test:Run()`.
- **Output:** the quoted two sentences are copied from the StudentChoices log [48/79], the end of its formal summary (the summary begins with a longer sentence on why the check matters). It matches R (`References/Checks/CheckEqualSlopesExample.txt`, Type II: program:pretest F = 0.026908, df 2, p = 0.97346). The degrees-of-freedom explanation is mine, from the model's terms; the log's error df is 54.
- **Library check:**
  - `ModelDesign:AddCategoricalInput` at `Statistics/Decisions/ModelDesign.quorum:428`, `AddNumericalControl` at `:283`, `AddNumericalOutput` at `:238`, `GetSlopesCheck(DataFrame)` at `:1712`.
  - `PreparedTest:Run` at `Statistics/Decisions/PreparedTest.quorum:441`.
  - `TestResult:GetFormalSummary` at `Results/TestResult.quorum:336`, overridden by `CheckEqualSlopesResult:GetFormalSummary` at `Results/Checks/CheckEqualSlopesResult.quorum:66`.
  - The result class is `CheckEqualSlopesResult` (`Results/Checks/CheckEqualSlopesResult.quorum:56`, comment lines 8–32: the F test of the added interaction terms, computed by TestChooser; runs before an ANCOVA). With two outputs it is `CheckSlopesOfSeveralOutputsWithControlResult` (`Results/Checks/CheckSlopesOfSeveralOutputsWithControlResult.quorum:51`, its own `GetFormalSummary` at `:63`), which has no single model significance.
- **References checked:** [1] with `Tools/checkdoi.py` (Crossref, 2026-11-30): the DOI resolves to Huitema, B. E. (2011), *The Analysis of Covariance and Alternatives*, Wiley Series in Probability and Statistics. Crossref gives no edition; "2nd ed." is from memory. [2] has no DOI or stable link that I found; cited without a link; the journal name, volume and pages are from memory.
- **To verify (written from memory):** that Huitema's book covers the slopes test and the alternatives when it fails (I'm confident but haven't read the specific chapter); the Johnson-Neyman description and citation details.
- **No single inventor:** the page says so, per the brief, and cites a standard reference.
- **Engage answers:**
  1. It fails. Log [49/79]: "The added terms were significant, F(2, 54) = 22.22, p < .001, so the regression slopes differed across groups and the assumption was not met; the adjusted means hold only at the mean of pretest and should be interpreted with caution." R matches (F = 22.220, p = 9.10E-08).
  2. The warning that the adjusted means hold only at the mean of pretest.
  3. The output reports multivariate tests by Pillai's trace for each effect. Log [50/79]: "The pretest × program interaction on the outputs together was not significant by Pillai's trace, V = 0.01, F(4, 108) = 0.15, p = .962." R matches (Pillai 0.011182, F = 0.1518, p = 0.96182). The choice names MANCOVA instead of ANCOVA. Re-checked against the 2026-11-30 20:39 log: since the fix of 2026-11-30, [50] reports only this interaction, framed as a check before the MANCOVA, so students find one sentence about the interaction rather than three effects.
  - Discussion: unequal slopes mean the program difference depends on the pretest; report each group's slope, or where the groups differ (Johnson-Neyman), rather than one adjusted difference.
- **Mismatch with R (not on the page):** in Log [50/79], Pillai's trace, Wilks' lambda and Roy's root match R, but the Hotelling-Lawley trace's F approximation doesn't: for program, Quorum gives F = 10.40 with df2 = 62.57, R gives F = 10.26 with df2 = 104; for pretest:program, Quorum F = 0.1487 (df2 62.57), R F = 0.1468 (df2 104). The trace values themselves agree, so the two use different F approximations. The page quotes only Pillai's trace.
- **Second pass (2026-12-01):** the Overview says "automatically" in place of "on its own"; Engage step 3 asks for the sentence about the interaction, since the formal summary is prose with no rows. Stale line numbers updated (`GetSlopesCheck` 1578, `PreparedTest:Run` 388, `CheckSlopesOfSeveralOutputsWithControlResult` 48).
- **Data table (2026-12-01):** the page now shows PretestPosttest.csv (60 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
