# Grouped Data: Linear Mixed Models

## Overview

A **linear mixed model** asks how an input relates to an output when the rows come in groups whose members are more alike than members of different groups, such as students in classrooms. Quorum fits one when a design has one numerical output and a categorical random effect: a column naming the group each row belongs to. Each group gets its own starting level, and the input's effect is estimated across all of them.

### Goals

- Name the test both ways: a model for grouped data, and the linear mixed model (also called a multilevel or mixed-effects model).
- Tell apart a fixed effect (the input's effect, the same for everyone) from a random effect (how groups vary).
- Run the model with a model design, read its formal summary, and give each group its own slope.
- Plan a study whose data come in groups so that the model can answer its question.

## Warm up

Eighty students in eight classrooms report how many hours they practiced, and then take a test. Students in the same classroom share a teacher, a room and a schedule. If you treated all 80 students as independent, what might you get wrong?

### Vocabulary

```csv
Term,Definition
Fixed effect,"An effect estimated once for everyone, such as how much one more hour of practice raises the score."
Random effect,"Variation between groups, such as classrooms, treated as a sample of the many groups that could have been studied."
Random intercept,"Each group's own starting level of the output."
Random slope,"Each group's own amount by which the input changes the output."
Intraclass correlation (ICC),"The share of the output's variation that lies between groups rather than within them."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
AddNumericalInput,"design:AddNumericalInput(""hours"")","Names a numerical column whose effect on the output is estimated."
AddCategoricalRandom,"design:AddCategoricalRandom(""classroom"")","Names the column that says which group each row belongs to."
GetPreparedTest,PreparedTest test = design:GetPreparedTest(frame),"Returns the test Quorum chose, so its options can be set before it runs."
SetRandomSlope,"test:SetRandomSlope(""hours"")","Gives each group its own slope for that input, as well as its own intercept."
```

## Explore

### What the Test Is

The model is for grouped data. Its technical name is the **linear mixed model**, "mixed" because it has both fixed and random effects; it is also called a multilevel, hierarchical or mixed-effects model. It has no single inventor. Nan Laird and James Ware's 1982 paper gave the general form now used for grouped and repeated data [1]. Quorum fits it by restricted maximum likelihood (REML), which H. Desmond Patterson and Robin Thompson introduced in 1971 [2], as R's widely used lme4 package does by default [3]. Quorum's p-values for the fixed effects treat each estimate divided by its standard error as a z statistic. That is one of several approaches; Steven Luke's simulations suggest it can call too many effects significant when there are few groups [4]. Dale Barr and colleagues argue that random slopes should be included whenever the design allows them [5].

### The Equations

For student i in classroom j, the model with random intercepts is:

<math display="block">
  <msub><mtext>score</mtext><mrow><mi>i</mi><mi>j</mi></mrow></msub>
  <mo>=</mo>
  <msub><mi>β</mi><mn>0</mn></msub><mo>+</mo>
  <msub><mi>β</mi><mn>1</mn></msub><msub><mtext>hours</mtext><mrow><mi>i</mi><mi>j</mi></mrow></msub>
  <mo>+</mo><msub><mi>u</mi><mi>j</mi></msub>
  <mo>+</mo><msub><mi>ε</mi><mrow><mi>i</mi><mi>j</mi></mrow></msub>
</math>

Here β₀ and β₁ are the fixed intercept and slope, uⱼ is how far classroom j's level sits from β₀, with variance τ², and εᵢⱼ is each student's own leftover variation, with variance σ². The intraclass correlation compares the two variances:

<math display="block">
  <mi>ICC</mi><mo>=</mo>
  <mfrac>
    <msup><mi>τ</mi><mn>2</mn></msup>
    <mrow><msup><mi>τ</mi><mn>2</mn></msup><mo>+</mo><msup><mi>σ</mi><mn>2</mn></msup></mrow>
  </mfrac>
</math>

A random slope adds a term that lets each classroom's slope for hours differ from β₁.

### Running It

The data set ClassroomScores is imaginary: 80 students in 8 classrooms of 10, with each student's practice `hours` and test `score`. The code below names hours as the input, classroom as the random effect, and score as the output.

<details>
<summary>The data: ClassroomScores.csv, 80 rows, columns student, classroom, hours and score</summary>
<div role="region" aria-label="ClassroomScores data table" tabindex="0" style="max-height: 20em; overflow: auto;">
<table>
<caption>ClassroomScores.csv (imaginary): 80 rows</caption>
<thead><tr><th scope="col">student</th><th scope="col">classroom</th><th scope="col">hours</th><th scope="col">score</th></tr></thead>
<tbody>
<tr><td>S01</td><td>Room1</td><td>6.4</td><td>81.3</td></tr>
<tr><td>S02</td><td>Room1</td><td>8</td><td>82.7</td></tr>
<tr><td>S03</td><td>Room1</td><td>8.9</td><td>93.2</td></tr>
<tr><td>S04</td><td>Room1</td><td>5.7</td><td>73.8</td></tr>
<tr><td>S05</td><td>Room1</td><td>9.1</td><td>83.8</td></tr>
<tr><td>S06</td><td>Room1</td><td>7.6</td><td>88.9</td></tr>
<tr><td>S07</td><td>Room1</td><td>9.3</td><td>80.2</td></tr>
<tr><td>S08</td><td>Room1</td><td>8.1</td><td>79.6</td></tr>
<tr><td>S09</td><td>Room1</td><td>3.2</td><td>71.1</td></tr>
<tr><td>S10</td><td>Room1</td><td>5.6</td><td>81.8</td></tr>
<tr><td>S11</td><td>Room2</td><td>1.5</td><td>67</td></tr>
<tr><td>S12</td><td>Room2</td><td>9</td><td>72.2</td></tr>
<tr><td>S13</td><td>Room2</td><td>8.1</td><td>67.4</td></tr>
<tr><td>S14</td><td>Room2</td><td>3.1</td><td>70.8</td></tr>
<tr><td>S15</td><td>Room2</td><td>4.6</td><td>67.2</td></tr>
<tr><td>S16</td><td>Room2</td><td>5.3</td><td>70</td></tr>
<tr><td>S17</td><td>Room2</td><td>3.2</td><td>70.2</td></tr>
<tr><td>S18</td><td>Room2</td><td>6.9</td><td>68.7</td></tr>
<tr><td>S19</td><td>Room2</td><td>8.5</td><td>65.5</td></tr>
<tr><td>S20</td><td>Room2</td><td>0.6</td><td>67.5</td></tr>
<tr><td>S21</td><td>Room3</td><td>9.7</td><td>67.8</td></tr>
<tr><td>S22</td><td>Room3</td><td>5.6</td><td>72.1</td></tr>
<tr><td>S23</td><td>Room3</td><td>8</td><td>68.1</td></tr>
<tr><td>S24</td><td>Room3</td><td>0.4</td><td>57.6</td></tr>
<tr><td>S25</td><td>Room3</td><td>6</td><td>72.8</td></tr>
<tr><td>S26</td><td>Room3</td><td>1</td><td>64.4</td></tr>
<tr><td>S27</td><td>Room3</td><td>6.2</td><td>78.4</td></tr>
<tr><td>S28</td><td>Room3</td><td>0.4</td><td>66</td></tr>
<tr><td>S29</td><td>Room3</td><td>7.6</td><td>66.7</td></tr>
<tr><td>S30</td><td>Room3</td><td>2</td><td>68.2</td></tr>
<tr><td>S31</td><td>Room4</td><td>7.3</td><td>78.2</td></tr>
<tr><td>S32</td><td>Room4</td><td>1.7</td><td>60.5</td></tr>
<tr><td>S33</td><td>Room4</td><td>3.1</td><td>71.4</td></tr>
<tr><td>S34</td><td>Room4</td><td>4.9</td><td>66</td></tr>
<tr><td>S35</td><td>Room4</td><td>6.1</td><td>66.6</td></tr>
<tr><td>S36</td><td>Room4</td><td>3.7</td><td>66.2</td></tr>
<tr><td>S37</td><td>Room4</td><td>1.4</td><td>63.3</td></tr>
<tr><td>S38</td><td>Room4</td><td>3.9</td><td>62.8</td></tr>
<tr><td>S39</td><td>Room4</td><td>8.7</td><td>62</td></tr>
<tr><td>S40</td><td>Room4</td><td>4.1</td><td>60.8</td></tr>
<tr><td>S41</td><td>Room5</td><td>9.2</td><td>77.4</td></tr>
<tr><td>S42</td><td>Room5</td><td>4.7</td><td>70.1</td></tr>
<tr><td>S43</td><td>Room5</td><td>6.4</td><td>67.3</td></tr>
<tr><td>S44</td><td>Room5</td><td>1.8</td><td>54.4</td></tr>
<tr><td>S45</td><td>Room5</td><td>1.4</td><td>58.8</td></tr>
<tr><td>S46</td><td>Room5</td><td>9.4</td><td>75.3</td></tr>
<tr><td>S47</td><td>Room5</td><td>2.2</td><td>56.2</td></tr>
<tr><td>S48</td><td>Room5</td><td>6.7</td><td>73.1</td></tr>
<tr><td>S49</td><td>Room5</td><td>3.4</td><td>60.7</td></tr>
<tr><td>S50</td><td>Room5</td><td>9.7</td><td>73.8</td></tr>
<tr><td>S51</td><td>Room6</td><td>1.1</td><td>52.7</td></tr>
<tr><td>S52</td><td>Room6</td><td>3.7</td><td>58.4</td></tr>
<tr><td>S53</td><td>Room6</td><td>3.9</td><td>66.4</td></tr>
<tr><td>S54</td><td>Room6</td><td>5.2</td><td>60.4</td></tr>
<tr><td>S55</td><td>Room6</td><td>5.5</td><td>74.2</td></tr>
<tr><td>S56</td><td>Room6</td><td>1.1</td><td>56.4</td></tr>
<tr><td>S57</td><td>Room6</td><td>4.6</td><td>53.7</td></tr>
<tr><td>S58</td><td>Room6</td><td>7.1</td><td>59.7</td></tr>
<tr><td>S59</td><td>Room6</td><td>2.7</td><td>62.9</td></tr>
<tr><td>S60</td><td>Room6</td><td>4.8</td><td>59.6</td></tr>
<tr><td>S61</td><td>Room7</td><td>5</td><td>66.1</td></tr>
<tr><td>S62</td><td>Room7</td><td>9.5</td><td>70.2</td></tr>
<tr><td>S63</td><td>Room7</td><td>0.8</td><td>58</td></tr>
<tr><td>S64</td><td>Room7</td><td>7</td><td>70.7</td></tr>
<tr><td>S65</td><td>Room7</td><td>4.2</td><td>54.9</td></tr>
<tr><td>S66</td><td>Room7</td><td>6.1</td><td>65</td></tr>
<tr><td>S67</td><td>Room7</td><td>7.8</td><td>70.6</td></tr>
<tr><td>S68</td><td>Room7</td><td>5</td><td>63.8</td></tr>
<tr><td>S69</td><td>Room7</td><td>5</td><td>53.6</td></tr>
<tr><td>S70</td><td>Room7</td><td>8.1</td><td>63.4</td></tr>
<tr><td>S71</td><td>Room8</td><td>4.4</td><td>63.7</td></tr>
<tr><td>S72</td><td>Room8</td><td>0.5</td><td>58.3</td></tr>
<tr><td>S73</td><td>Room8</td><td>3</td><td>58.5</td></tr>
<tr><td>S74</td><td>Room8</td><td>5.8</td><td>61</td></tr>
<tr><td>S75</td><td>Room8</td><td>7.2</td><td>65.1</td></tr>
<tr><td>S76</td><td>Room8</td><td>7.2</td><td>63.6</td></tr>
<tr><td>S77</td><td>Room8</td><td>0.3</td><td>46.3</td></tr>
<tr><td>S78</td><td>Room8</td><td>2.1</td><td>52.8</td></tr>
<tr><td>S79</td><td>Room8</td><td>0.5</td><td>58.5</td></tr>
<tr><td>S80</td><td>Room8</td><td>9.2</td><td>70.1</td></tr>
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
frame:Load("ClassroomScores.csv")
ModelDesign design
design:AddNumericalInput("hours")
design:AddCategoricalRandom("classroom")
design:AddNumericalOutput("score")
TestResult result = design:Run(frame)
output result:GetFormalSummary()
```

Its output reports each fixed effect, then the variances:

> The fixed effects were B = 59.71, SE = 2.26, 95% CI [55.29, 64.13], z = 26.48, p < .001, for Intercept; and B = 1.40, SE = 0.21, 95% CI [0.99, 1.81], z = 6.69, p < .001, for hours. The variance of the intercepts was 29.14 and of the residuals 24.23, an intraclass correlation of .55.

Here B is an estimate, SE its standard error, CI a confidence interval, and z the estimate divided by its standard error. Each extra hour of practice goes with about 1.40 more points. By hand: ICC = 29.14 / (29.14 + 24.23) ≈ .55, so just over half the variation in scores lies between classrooms.

To give each classroom its own slope for hours, replace the line `TestResult result = design:Run(frame)` with these lines, and add `use Libraries.Compute.Statistics.Decisions.PreparedTest` at the top:

```quorum
PreparedTest test = design:GetPreparedTest(frame)
test:SetRandomSlope("hours")
TestResult result = test:Run()
```

The output then reports a third variance:

> The variance of the intercepts was 34.58, of the slopes 0.50 and of the residuals 21.13.

## Engage

The goal of this activity is to design a study that a mixed model can answer well. Work in pairs, on paper or with index cards. A district wants to know whether a new practice routine raises test scores. Plan the study:

1. **The groups.** Students sit in classrooms, and classrooms sit in schools. Which column would you name as the random effect, and why?
2. **Assignment.** Would you assign the routine to individual students or to whole classrooms? What problem does each choice create, and which does the mixed model handle?
3. **How many groups.** You can afford 200 students. Is it better to have 4 classrooms of 50 or 20 classrooms of 10? Use the intraclass correlation of .55 from this page and the note on p-values with few groups in your answer.
4. **Random slopes.** Should each classroom get its own slope for the routine? What would you need in each classroom for that to be possible?
5. **What to record.** On a card, list every column your data file needs, with its role: input, output or random effect.

Then discuss: The model reports p < .001 for hours. That cut-off for "significant" is a convention. Since students weren't assigned their practice hours, what can and can't the fixed effect of hours tell the district?

## Wrap up

A linear mixed model estimates an input's effect while letting groups differ in their level and, with a random slope, in how much the input matters. Why does treating grouped rows as independent mislead, and how does the number of groups limit what the model can show?

Next: [Comparing Two Groups on Several Outputs: Two-Group MANOVA](../Multivariate/CompareTwoGroupsOfOutputs.md).

## References

1. Laird, N. M., & Ware, J. H. (1982). [Random-effects models for longitudinal data](https://doi.org/10.2307/2529876). *Biometrics, 38*(4), 963–974.
2. Patterson, H. D., & Thompson, R. (1971). [Recovery of inter-block information when block sizes are unequal](https://doi.org/10.1093/biomet/58.3.545). *Biometrika, 58*(3), 545–554.
3. Bates, D., Mächler, M., Bolker, B., & Walker, S. (2015). [Fitting linear mixed-effects models using lme4](https://doi.org/10.18637/jss.v067.i01). *Journal of Statistical Software, 67*(1), 1–48.
4. Luke, S. G. (2016). [Evaluating significance in linear mixed-effects models in R](https://doi.org/10.3758/s13428-016-0809-y). *Behavior Research Methods, 49*(4), 1494–1502.
5. Barr, D. J., Levy, R., Scheepers, C., & Tily, H. J. (2013). [Random effects structure for confirmatory hypothesis testing: Keep it maximal](https://doi.org/10.1016/j.jml.2012.11.001). *Journal of Memory and Language, 68*(3), 255–278.

---

## Review notes (not part of the page)

- **Source examples:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Models/MixedModelExample.quorum` (Running It) and `MixedModelRandomSlopeExample.quorum` (the random slope variant), data `StudentChoices/Data/ClassroomScores.csv` (README row: classrooms differ in level and in how much practice helps). I checked the CSV: 80 rows, Room1 to Room8, 10 each. The page's code is each example's `Run` action without its class.
- **Output:** the first quote is copied from the StudentChoices log ([71/79]), the second from [72/79]. Both match R's references (`References/Models/MixedModelExample.txt`, REML: intercept 59.713, SE 2.255; hours 1.4013, SE 0.2096, z = 6.687; variances 29.140 and 24.235. `MixedModelRandomSlopeExample.txt`, correlated REML: variances 34.577, 0.503, 21.129). R's references also compute p from the normal distribution, so the z-based p-values match. The likelihood ratio test in the summary (χ²(1) = 36.18; 10.81 with the random slope) is not in R's references, so it is **not checked against R**. The ICC hand calculation is mine from the logged variances.
- **Library surprises:**
  - Random slope "Choice" text: fixed 2026-11-30. The 2026-11-30 20:39 log's [72/79] reads "linear mixed model (random intercepts for classroom and random slopes for hours)". The page doesn't quote it; its two quotes were re-checked against that log (unchanged).
  - p-values for fixed effects use the normal approximation (z), with no small-sample degrees of freedom (as lmerTest's Satterthwaite method gives). With 8 classrooms this may be anti-conservative. The page says so in "What the Test Is" and uses it in Engage item 3. This is a known limit to add to the brief's list, if the user agrees.
- **Library check:**
  - `ModelDesign:AddNumericalInput` `Statistics/Decisions/ModelDesign.quorum:179`, `AddCategoricalRandom` `:669`, `AddNumericalOutput` `:238`, `Run(DataFrame)` `:1741`, `GetPreparedTest(DataFrame)` `:1540`.
  - `PreparedTest:SetRandomSlope` `PreparedTest.quorum:290`, `Run` `:441`; `UseMaximumLikelihood` `:273` (REML is the default) and `UseCorrelatedRandomEffects` `:306` (correlated by default) are not used on the page.
  - `TestResult:GetFormalSummary` `Results/TestResult.quorum:336`.
  - Result class `MixedModelResult` (`Results/Models/MixedModelResult.quorum:63`); its comment gives REML by default, z-based fixed-effect tests and a maximum-likelihood ratio test of the fixed effects as the model's significance.
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): all five DOIs resolve, and authors, title, journal, volume and issue match. Crossref gives only the first page (963) for [1]; 974 is from memory. Crossref gives no pages for [3]; 1–48 is from memory. Crossref gives 2016 for [4] (its online date); the print volume 49 is 2017.
- **To verify (from memory):** that lme4 fits by REML by default; that Luke (2016) found the z ("t-as-z") approach anti-conservative with small samples; Patterson's and Thompson's given names (H. Desmond Patterson, Robin Thompson); Barr et al.'s argument summarized as "include random slopes whenever the design allows."
- **Engage answers:**
  1. The level at which the routine is assigned and outcomes cluster: classroom at least; with several schools, school too (Quorum's design takes one categorical random effect on this page; nested random effects are not shown here).
  2. Assigning whole classrooms avoids students in one room sharing the routine unevenly, but then the routine's effect is estimated from few units; the mixed model accounts for students in a room being alike, which an ordinary regression ignores.
  3. 20 classrooms of 10. With an ICC near .55, much of the information is at the classroom level, so the number of classrooms matters more than the number of students; and z-based p-values are least trustworthy with few groups.
  4. Only if each classroom has variation in the input (students using and not using the routine, or differing practice); with whole-classroom assignment there is no within-classroom slope to estimate.
  5. A student identifier, classroom (random effect), routine or hours (input), score (output); school if used.
  - Discussion: hours was not assigned, so the fixed effect is an association within and across classrooms, not proof that practice causes higher scores.
- **Second pass (2026-12-01):** updated stale line numbers.
- **Data table (2026-12-01):** the page now shows ClassroomScores.csv (80 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
