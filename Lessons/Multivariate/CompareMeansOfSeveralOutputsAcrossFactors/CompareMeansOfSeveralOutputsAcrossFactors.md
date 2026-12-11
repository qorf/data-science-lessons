# Comparing Means of Several Outputs Across Factors: Factorial MANOVA

## Overview

A **factorial multivariate analysis of variance (MANOVA)** asks how two or more inputs, and their combination, affect several outputs taken together. Quorum runs it when a design has two or more numerical outputs and two or more categorical inputs. It gives one multivariate test for each input and one for each interaction between inputs.

### Goals

- Name the test both ways: comparing means of several outputs across factors, and the factorial MANOVA.
- Read Wilks' lambda as the share of the outputs' variation that an effect leaves unexplained.
- Run the test with an interaction, and read the test for each effect in its formal summary.
- Rewrite a formal summary for a general reader without losing accuracy.

## Warm up

Language students are in one of three programs and one of two tracks (morning or evening). Each gets a reading, a writing and a speaking score. A program might help more in the evening than in the morning. How many different questions could you ask about these two inputs and three outputs?

### Vocabulary

```csv
Term,Definition
Factor,"A categorical input, such as program or track."
Main effect,"The effect of one factor, averaged over the levels of the others."
Interaction,"When one factor's effect depends on the level of another factor."
Wilks' lambda,"The share of the outputs' variation that an effect doesn't explain, from 0 to 1. Smaller means a larger effect."
Cell,"One combination of factor levels, such as Online and Morning."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
ModelVariable,"ModelVariable program = design:AddCategoricalInput(""program"")","Keeps the variable that an Add action returns, so it can be used again."
AddInputInteraction,"design:AddInputInteraction(program, track)","Adds the interaction between two inputs to the design."
AddNumericalOutput,"design:AddNumericalOutput(""writing"")","Names a column being measured; call it once for each output."
GetFormalSummary,output result:GetFormalSummary(),"Gives the result as a write-up in the style of the American Psychological Association (APA)."
```

## Explore

### What the Test Is

The test compares the means of several outputs across two or more factors. Its technical name is the **factorial MANOVA**, or a two-way MANOVA when there are two factors. Samuel Wilks extended the analysis of variance to several outputs in 1932 [1], and his paper already treats designs with more than one factor. Quorum reports Pillai's trace, from K. C. S. Pillai's 1955 paper [2], for each effect. A significant effect says that the outputs together differ; it doesn't say which output. Huberty and Morris discuss how researchers follow up a MANOVA, and argue that separate tests of each output aren't automatically the right follow-up [3].

### The Equations

For each effect, such as program, track or their interaction, the MANOVA builds a matrix **H** of the variation that the effect explains, and compares it with **E**, the variation within the cells. Wilks' lambda is

<math display="block">
  <mi mathvariant="normal">Λ</mi><mo>=</mo>
  <mfrac>
    <mrow><mo>|</mo><mi mathvariant="bold">E</mi><mo>|</mo></mrow>
    <mrow><mo>|</mo><mi mathvariant="bold">H</mi><mo>+</mo><mi mathvariant="bold">E</mi><mo>|</mo></mrow>
  </mfrac>
</math>

where the vertical bars are the determinant, a single number that measures how much variation a matrix holds across all the outputs at once. With one output, Λ is the within-groups sum of squares divided by the total. Λ near 1 means the effect explains little; Λ near 0 means it explains a lot.

### Running It

The data set ThreeOutcomes is imaginary: 60 students, 10 in each of the six combinations of program (Classroom, Immersion, Online) and track (Morning, Evening), each with a `reading`, `writing` and `speaking` score.

<details>
<summary>The data: ThreeOutcomes.csv, 60 rows, columns student, program, track, reading, writing and speaking</summary>
<div role="region" aria-label="ThreeOutcomes data table" tabindex="0" style="max-height: 20em; overflow: auto;">
<table>
<caption>ThreeOutcomes.csv (imaginary): 60 rows</caption>
<thead><tr><th scope="col">student</th><th scope="col">program</th><th scope="col">track</th><th scope="col">reading</th><th scope="col">writing</th><th scope="col">speaking</th></tr></thead>
<tbody>
<tr><td>S01</td><td>Immersion</td><td>Morning</td><td>75</td><td>65.5</td><td>67.3</td></tr>
<tr><td>S02</td><td>Immersion</td><td>Morning</td><td>73.2</td><td>67.8</td><td>69.5</td></tr>
<tr><td>S03</td><td>Immersion</td><td>Morning</td><td>61.6</td><td>67.8</td><td>69.2</td></tr>
<tr><td>S04</td><td>Immersion</td><td>Morning</td><td>70.1</td><td>69.4</td><td>65.3</td></tr>
<tr><td>S05</td><td>Immersion</td><td>Morning</td><td>86.6</td><td>72.4</td><td>73.9</td></tr>
<tr><td>S06</td><td>Immersion</td><td>Morning</td><td>84.2</td><td>86.6</td><td>80.2</td></tr>
<tr><td>S07</td><td>Immersion</td><td>Morning</td><td>67.6</td><td>68.6</td><td>75.7</td></tr>
<tr><td>S08</td><td>Immersion</td><td>Morning</td><td>90.4</td><td>82.2</td><td>77</td></tr>
<tr><td>S09</td><td>Immersion</td><td>Morning</td><td>82.5</td><td>66.2</td><td>78.9</td></tr>
<tr><td>S10</td><td>Immersion</td><td>Morning</td><td>75.3</td><td>68.4</td><td>59.3</td></tr>
<tr><td>S11</td><td>Immersion</td><td>Evening</td><td>82.9</td><td>63.2</td><td>77.8</td></tr>
<tr><td>S12</td><td>Immersion</td><td>Evening</td><td>70.7</td><td>67</td><td>74.5</td></tr>
<tr><td>S13</td><td>Immersion</td><td>Evening</td><td>71</td><td>77.6</td><td>75.3</td></tr>
<tr><td>S14</td><td>Immersion</td><td>Evening</td><td>68.2</td><td>67.7</td><td>70.6</td></tr>
<tr><td>S15</td><td>Immersion</td><td>Evening</td><td>66.9</td><td>61.8</td><td>74.4</td></tr>
<tr><td>S16</td><td>Immersion</td><td>Evening</td><td>71.7</td><td>72.3</td><td>69.8</td></tr>
<tr><td>S17</td><td>Immersion</td><td>Evening</td><td>80.3</td><td>67.4</td><td>76.6</td></tr>
<tr><td>S18</td><td>Immersion</td><td>Evening</td><td>82.3</td><td>77.4</td><td>85</td></tr>
<tr><td>S19</td><td>Immersion</td><td>Evening</td><td>73.1</td><td>72.4</td><td>75.4</td></tr>
<tr><td>S20</td><td>Immersion</td><td>Evening</td><td>66.8</td><td>68.2</td><td>64.7</td></tr>
<tr><td>S21</td><td>Classroom</td><td>Morning</td><td>71.6</td><td>73.6</td><td>64.7</td></tr>
<tr><td>S22</td><td>Classroom</td><td>Morning</td><td>70.3</td><td>67.1</td><td>63.7</td></tr>
<tr><td>S23</td><td>Classroom</td><td>Morning</td><td>68</td><td>69.8</td><td>74.6</td></tr>
<tr><td>S24</td><td>Classroom</td><td>Morning</td><td>87.6</td><td>81.8</td><td>70.3</td></tr>
<tr><td>S25</td><td>Classroom</td><td>Morning</td><td>74</td><td>73.5</td><td>72.4</td></tr>
<tr><td>S26</td><td>Classroom</td><td>Morning</td><td>67</td><td>69.4</td><td>65.3</td></tr>
<tr><td>S27</td><td>Classroom</td><td>Morning</td><td>69</td><td>66.4</td><td>69.3</td></tr>
<tr><td>S28</td><td>Classroom</td><td>Morning</td><td>69.1</td><td>64.2</td><td>66.2</td></tr>
<tr><td>S29</td><td>Classroom</td><td>Morning</td><td>79.5</td><td>82.5</td><td>72.1</td></tr>
<tr><td>S30</td><td>Classroom</td><td>Morning</td><td>59.5</td><td>71.8</td><td>64.6</td></tr>
<tr><td>S31</td><td>Classroom</td><td>Evening</td><td>70.2</td><td>72</td><td>62.4</td></tr>
<tr><td>S32</td><td>Classroom</td><td>Evening</td><td>69.6</td><td>63.1</td><td>56.2</td></tr>
<tr><td>S33</td><td>Classroom</td><td>Evening</td><td>71.2</td><td>64.1</td><td>54.3</td></tr>
<tr><td>S34</td><td>Classroom</td><td>Evening</td><td>77.5</td><td>73.5</td><td>57.1</td></tr>
<tr><td>S35</td><td>Classroom</td><td>Evening</td><td>71</td><td>68.2</td><td>54.9</td></tr>
<tr><td>S36</td><td>Classroom</td><td>Evening</td><td>75.3</td><td>72.9</td><td>72.4</td></tr>
<tr><td>S37</td><td>Classroom</td><td>Evening</td><td>80.6</td><td>77.2</td><td>68.6</td></tr>
<tr><td>S38</td><td>Classroom</td><td>Evening</td><td>68.8</td><td>69.2</td><td>63.9</td></tr>
<tr><td>S39</td><td>Classroom</td><td>Evening</td><td>62.1</td><td>71</td><td>73.8</td></tr>
<tr><td>S40</td><td>Classroom</td><td>Evening</td><td>62.8</td><td>62.3</td><td>62.8</td></tr>
<tr><td>S41</td><td>Online</td><td>Morning</td><td>71.4</td><td>67.1</td><td>61.8</td></tr>
<tr><td>S42</td><td>Online</td><td>Morning</td><td>83.7</td><td>75.4</td><td>60</td></tr>
<tr><td>S43</td><td>Online</td><td>Morning</td><td>68.6</td><td>64.9</td><td>72.4</td></tr>
<tr><td>S44</td><td>Online</td><td>Morning</td><td>66.1</td><td>57.6</td><td>66.2</td></tr>
<tr><td>S45</td><td>Online</td><td>Morning</td><td>73.6</td><td>66</td><td>66.4</td></tr>
<tr><td>S46</td><td>Online</td><td>Morning</td><td>71.6</td><td>66.4</td><td>63.5</td></tr>
<tr><td>S47</td><td>Online</td><td>Morning</td><td>79.3</td><td>73.3</td><td>72.3</td></tr>
<tr><td>S48</td><td>Online</td><td>Morning</td><td>60.1</td><td>47.6</td><td>65.9</td></tr>
<tr><td>S49</td><td>Online</td><td>Morning</td><td>71.9</td><td>66.4</td><td>60.7</td></tr>
<tr><td>S50</td><td>Online</td><td>Morning</td><td>72.9</td><td>65.8</td><td>65</td></tr>
<tr><td>S51</td><td>Online</td><td>Evening</td><td>59.1</td><td>59.1</td><td>55.4</td></tr>
<tr><td>S52</td><td>Online</td><td>Evening</td><td>64.6</td><td>57.8</td><td>60.5</td></tr>
<tr><td>S53</td><td>Online</td><td>Evening</td><td>71.9</td><td>73.6</td><td>56.2</td></tr>
<tr><td>S54</td><td>Online</td><td>Evening</td><td>66</td><td>60.8</td><td>77.2</td></tr>
<tr><td>S55</td><td>Online</td><td>Evening</td><td>66</td><td>66.7</td><td>62.1</td></tr>
<tr><td>S56</td><td>Online</td><td>Evening</td><td>79</td><td>62.2</td><td>66.4</td></tr>
<tr><td>S57</td><td>Online</td><td>Evening</td><td>63</td><td>64.6</td><td>56.9</td></tr>
<tr><td>S58</td><td>Online</td><td>Evening</td><td>60.3</td><td>56.9</td><td>58.7</td></tr>
<tr><td>S59</td><td>Online</td><td>Evening</td><td>65.1</td><td>62.5</td><td>68</td></tr>
<tr><td>S60</td><td>Online</td><td>Evening</td><td>64.6</td><td>69.7</td><td>59.6</td></tr>
</tbody>
</table>
</div>
</details>

> **Block editor:** starting program:

```quorum
use Libraries.Compute.Statistics.DataFrame
use Libraries.Compute.Statistics.Decisions.ModelDesign
use Libraries.Compute.Statistics.Decisions.Variables.ModelVariable
use Libraries.Compute.Statistics.Decisions.Results.TestResult

DataFrame frame
frame:Load("ThreeOutcomes.csv")
ModelDesign design
ModelVariable program = design:AddCategoricalInput("program")
ModelVariable track = design:AddCategoricalInput("track")
design:AddInputInteraction(program, track)
design:AddNumericalOutput("reading")
design:AddNumericalOutput("writing")
design:AddNumericalOutput("speaking")
TestResult result = design:Run(frame)
output result:GetFormalSummary()
```

The output lists 18 means (three outputs in six cells), reports Box's M test across the six cells, then tests each effect:

> The effect of program on the outputs together was significant by Pillai's trace, V = 0.53, F(6, 106) = 6.35, p < .001. The effect of track on the outputs together was not significant by Pillai's trace, V = 0.07, F(3, 52) = 1.34, p = .272. The program × track interaction on the outputs together was not significant by Pillai's trace, V = 0.16, F(6, 106) = 1.55, p = .169.

Here V is Pillai's trace and × marks an interaction. Track has two levels, so its **H** has only one nonzero eigenvalue, λ = 0.0771 (the Hotelling-Lawley trace, which the result holds along with Pillai's trace). By hand, every statistic then follows from it: Λ = 1 / (1 + 0.0771) ≈ 0.928 and V = 0.0771 / (1 + 0.0771) ≈ 0.072.

## Engage

The goal of this activity is to report a factorial MANOVA to a general reader, such as a school board, without losing accuracy. Work in pairs, on paper or with index cards, using the formal summary from the program above.

1. Write three sentences, one for each effect (program, track and their interaction), in plain words. Keep "imaginary" in the description of the data.
2. Decide which numbers each sentence keeps. A general reader may not know V or F. What does the reader lose if you leave out the p-value? If you leave out V?
3. The formal summary says "not significant" for track. Write a sentence that doesn't claim track has no effect. What is the difference?
4. A board member asks, "So which skill does the program change?" Using only the 18 means in the formal summary, write what you can honestly say, and what you would need to run to say more.
5. Swap your report with another pair. Find one place where their report says more than the output does, or less.

## Wrap up

A factorial MANOVA tests each factor and each interaction on several outputs together. Quorum reports Pillai's trace for each effect, and the result also holds Wilks' lambda and the Hotelling-Lawley trace. Why does a report of a MANOVA need more than one sentence for each effect?

Next: [Comparing Related Means of Several Outputs: Multivariate Repeated Measures](../Multivariate/CompareRelatedMeansOfSeveralOutputs.md).

## References

1. Wilks, S. S. (1932). [Certain generalizations in the analysis of variance](https://doi.org/10.1093/biomet/24.3-4.471). *Biometrika, 24*(3–4), 471–494.
2. Pillai, K. C. S. (1955). [Some new test criteria in multivariate analysis](https://doi.org/10.1214/aoms/1177728599). *The Annals of Mathematical Statistics, 26*(1), 117–121.
3. Huberty, C. J., & Morris, J. D. (1989). [Multivariate analysis versus multiple univariate analyses](https://doi.org/10.1037/0033-2909.105.2.302). *Psychological Bulletin, 105*(2), 302–308.

---

## Review notes (not part of the page)

- **Source example:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Multivariate/CompareMeansOfSeveralOutputsAcrossFactorsExample.quorum`, data `StudentChoices/Data/ThreeOutcomes.csv` (README row 33: three programs by two tracks, 10 per cell). The page's code is that example's `Run` action without its class, with `ThreeOutcomes.csv` as the path.
- **Output:** the quoted sentences are copied from the StudentChoices log ([16/79]), re-checked against the log regenerated 2026-11-30 20:39: the effects now come in the design's order (program, track, interaction), and the numbers are unchanged. They still match R's reference (`References/Multivariate/CompareMeansOfSeveralOutputsAcrossFactorsExample.txt`, two-way MANOVA, Type III, balanced, so Types II and III agree; Quorum uses Type II): program Pillai 0.52909, F(6, 106) = 6.355, p = 9.75e-06; track Pillai 0.07161, F(3, 52) = 1.337, p = .2724; program:track Pillai 0.16144, F(6, 106) = 1.551, p = .1687. The log's "Choice" line now reads "compare means (MANOVA)" (fixed 2026-11-30); the page doesn't quote it. Box's M (log only): M = 45.12, χ²(30) = 38.79, p = .131; R's reference has no Box's M for this example.
  - Hand calculation from the log's key numbers for track: Hotelling-Lawley 0.0771293; 1 / 1.0771293 = 0.92839 (log Wilks 0.9283936); 0.0771293 / 1.0771293 = 0.071606 (log Pillai 0.0716064).
- **Library check:**
  - `ModelDesign:AddCategoricalInput` `:428` (returns `CategoricalVariable`, assigned to `ModelVariable` as the example does), `AddInputInteraction(ModelVariable, ModelVariable)` `:876` (calls the three-argument form with `includeLower` true), `AddNumericalOutput` `:238`, `Run` `:1741`.
  - `TestResult:GetFormalSummary` `Results/TestResult.quorum:336`.
  - Result class `CompareMeansOfSeveralOutputsAcrossFactorsResult` (`Results/Multivariate/CompareMeansOfSeveralOutputsAcrossFactorsResult.quorum:51`), built at `TestRunner.quorum:1831–1832`. It has no single model significance (class comment, lines 13–14).
- **Library surprises:**
  - Effect order: fixed 2026-11-30 (it was hash table order: track, interaction, program).
  - Wilks' lambda and the Hotelling-Lawley trace are in the result's rows (and the log's key numbers), not the formal summary; the page says so.
  - Roy's greatest root is in R's reference but not in the library's rows.
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): all three DOIs resolve; authors, year, title, journal, volume, issue and full page ranges match.
- **To verify (from memory):**
  - That Wilks (1932) treats designs with more than one factor.
  - Huberty and Morris's argument about follow-up tests, as on the first page.
- **Engage kind:** report it.
- **Engage answers:**
  1. Program: the three programs differed on the three scores taken together, an effect unlikely to be chance (p < .001). Track: no clear difference between morning and evening. Interaction: no clear sign that a program's effect depended on the track.
  2. Leaving out p loses how surprising the result would be by chance; leaving out V loses the size of the effect.
  3. "The data don't show a clear difference between tracks" rather than "track has no effect": a non-significant result can come from a small sample or a small effect.
  4. The means suggest Immersion is higher on speaking in both tracks (74.41 and 71.63) and Online lower on writing (63.39 and 65.05). To say more, follow-up tests per output (or a discriminant analysis) are needed; the MANOVA alone doesn't say which output.
  5. Open.
- **Second pass (2026-12-01):** updated stale line numbers.
- **Data table (2026-12-01):** the page now shows ThreeOutcomes.csv (60 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
