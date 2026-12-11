# Summarizing Many Variables: Principal Component Analysis

## Overview

A **principal component analysis (PCA)** asks whether many measurements can be summarized by a few new ones, called components, without losing much of what the measurements share. Quorum runs it when a design has two or more numerical inputs and no output. It runs it as a sequence of four steps: **Bartlett's test of sphericity** and the **Kaiser-Meyer-Olkin (KMO) measure** check first whether the variables are related enough to summarize; then the PCA finds the components; then a **varimax rotation** makes the components easier to name. A listener can collect a few numbers from each step.

### Goals

- Name the analysis both ways: summarizing many variables with fewer components, and principal component analysis with varimax rotation.
- Explain what each step in the sequence checks or does, and why the checks come first.
- Read an eigenvalue as how much of the variables' variation one component holds.
- Write a listener that collects numbers from every step of the sequence.

## Warm up

A questionnaire has eight questions. Four ask about one thing, such as how much people enjoy group work, and four ask about another, such as how organized they are. If you only had each person's answers, how could you tell that the eight questions really measure two things?

### Vocabulary

```csv
Term,Definition
Correlation matrix,"A table giving the correlation between every pair of variables."
Principal component,"A new variable made by weighting and adding the original variables, chosen to hold as much of their variation as possible."
Eigenvalue,"How much of the variables' variation one component holds, measured in variables: an eigenvalue of 2 holds as much as two of the original variables."
Loading,"The correlation between one original variable and one component."
Rotation,"Turning the components so that each variable loads strongly on as few components as possible, which makes them easier to name."
```

### New Code to Learn

```csv
Quorum Code,Code Example,Explanation
AddNumericalInput,"design:AddNumericalInput(""item1"")","Names a numerical column to summarize. With two or more and no output, Quorum chooses a principal component analysis."
TestResultListener,class ComponentReport is TestResultListener,"A class that receives each result in a sequence. It overrides only the Visit actions for the steps it cares about."
VisitCheckReducibility,action VisitCheckReducibility(CheckReducibilityResult result),"Receives the result of Bartlett's test of sphericity."
VisitPrincipalComponentAnalysis,action VisitPrincipalComponentAnalysis(PrincipalComponentAnalysisResult result),"Receives the components: their eigenvalues and shares of the variance."
VisitSequence,result:VisitSequence(report),"Sends every result in the sequence to the listener, in the order the steps ran."
```

## Explore

### What the Test Is

The analysis summarizes many variables with fewer components. Its technical name is **principal component analysis**. Karl Pearson described its geometry in 1901, as finding the line or plane that fits a cloud of points most closely [1]. Harold Hotelling developed it as a way to analyze many test scores in 1933, and named the "principal components" [2].

Quorum runs three other steps around it. Before it, **Bartlett's test of sphericity**, from Maurice Bartlett in 1950 [3], tests whether the variables are correlated at all: if they aren't, there is nothing to summarize. Next, the **Kaiser-Meyer-Olkin measure of sampling adequacy**, from Henry Kaiser in 1970 [4] and revised by Kaiser and John Rice in 1974 [5], gives a number from 0 to 1 for how much of the correlation the variables share as a group rather than in pairs. After the PCA, Kaiser's **varimax rotation** of 1958 [6] turns the components so each one loads strongly on a few variables.

How many components to keep is a decision the analyst makes, and the methods literature offers several rules. Kaiser suggested keeping components with an eigenvalue above 1 [7]; John Horn proposed comparing eigenvalues with those from random data, called parallel analysis [8]. William Zwick and Wayne Velicer compared five rules in simulations and found that the eigenvalue-above-1 rule often kept too many, while parallel analysis was among the most accurate [9]. **Quorum keeps and rotates every component and has no retention rule:** you decide how many components matter.

### The Equations

The central idea is the eigenvalue equation. For the correlation matrix R, each component's weights v and its eigenvalue λ satisfy:

<math display="block">
  <mi mathvariant="bold">R</mi><mi mathvariant="bold">v</mi><mo>=</mo><mi>λ</mi><mi mathvariant="bold">v</mi>
</math>

Multiplying the weights by R gives back the same weights, stretched by λ. With p variables there are p components, and their eigenvalues add up to p, so each component's share of the variance is λ / p.

Bartlett's test asks whether R differs from a table with no correlations at all. For n people, p variables and |R|, the determinant of R (a single number that is 1 when nothing is correlated and shrinks toward 0 as correlations grow):

<math display="block">
  <msup><mi>χ</mi><mn>2</mn></msup><mo>=</mo>
  <mo>−</mo><mrow><mo>(</mo><mi>n</mi><mo>−</mo><mn>1</mn><mo>−</mo><mfrac><mrow><mn>2</mn><mi>p</mi><mo>+</mo><mn>5</mn></mrow><mn>6</mn></mfrac><mo>)</mo></mrow>
  <mi>ln</mi><mo>|</mo><mi mathvariant="bold">R</mi><mo>|</mo>
  <mo>,</mo><mspace width="1em"/>
  <mi>df</mi><mo>=</mo><mfrac><mrow><mi>p</mi><mo>(</mo><mi>p</mi><mo>−</mo><mn>1</mn><mo>)</mo></mrow><mn>2</mn></mfrac>
</math>

### Running It

The data set SurveyItems is imaginary: 100 people answer eight items, each rated from 1 to 7, made up so that two underlying traits drive the answers. The code below names the eight columns as numerical inputs and asks Quorum to run the analysis that fits.

<details>
<summary>The data: SurveyItems.csv, 100 rows, columns person, item1, item2, item3, item4, item5, item6, item7 and item8</summary>
<div role="region" aria-label="SurveyItems data table" tabindex="0" style="max-height: 20em; overflow: auto;">
<table>
<caption>SurveyItems.csv (imaginary): 100 rows</caption>
<thead><tr><th scope="col">person</th><th scope="col">item1</th><th scope="col">item2</th><th scope="col">item3</th><th scope="col">item4</th><th scope="col">item5</th><th scope="col">item6</th><th scope="col">item7</th><th scope="col">item8</th></tr></thead>
<tbody>
<tr><td>R01</td><td>2</td><td>3</td><td>2</td><td>2</td><td>4</td><td>5</td><td>5</td><td>5</td></tr>
<tr><td>R02</td><td>4</td><td>3</td><td>5</td><td>5</td><td>5</td><td>4</td><td>3</td><td>4</td></tr>
<tr><td>R03</td><td>4</td><td>2</td><td>4</td><td>2</td><td>6</td><td>5</td><td>5</td><td>4</td></tr>
<tr><td>R04</td><td>3</td><td>5</td><td>3</td><td>4</td><td>4</td><td>4</td><td>4</td><td>5</td></tr>
<tr><td>R05</td><td>5</td><td>4</td><td>7</td><td>5</td><td>2</td><td>4</td><td>4</td><td>4</td></tr>
<tr><td>R06</td><td>5</td><td>5</td><td>6</td><td>6</td><td>5</td><td>5</td><td>5</td><td>5</td></tr>
<tr><td>R07</td><td>3</td><td>4</td><td>2</td><td>3</td><td>3</td><td>2</td><td>2</td><td>4</td></tr>
<tr><td>R08</td><td>5</td><td>7</td><td>6</td><td>5</td><td>3</td><td>2</td><td>2</td><td>2</td></tr>
<tr><td>R09</td><td>5</td><td>5</td><td>3</td><td>5</td><td>6</td><td>6</td><td>6</td><td>5</td></tr>
<tr><td>R10</td><td>1</td><td>1</td><td>1</td><td>1</td><td>4</td><td>2</td><td>4</td><td>5</td></tr>
<tr><td>R11</td><td>4</td><td>4</td><td>4</td><td>5</td><td>6</td><td>4</td><td>5</td><td>6</td></tr>
<tr><td>R12</td><td>1</td><td>3</td><td>2</td><td>1</td><td>4</td><td>5</td><td>6</td><td>4</td></tr>
<tr><td>R13</td><td>2</td><td>2</td><td>1</td><td>2</td><td>4</td><td>4</td><td>5</td><td>4</td></tr>
<tr><td>R14</td><td>4</td><td>3</td><td>3</td><td>3</td><td>4</td><td>6</td><td>4</td><td>4</td></tr>
<tr><td>R15</td><td>5</td><td>4</td><td>6</td><td>5</td><td>4</td><td>3</td><td>3</td><td>2</td></tr>
<tr><td>R16</td><td>5</td><td>5</td><td>7</td><td>7</td><td>4</td><td>2</td><td>3</td><td>3</td></tr>
<tr><td>R17</td><td>1</td><td>1</td><td>1</td><td>1</td><td>6</td><td>5</td><td>4</td><td>5</td></tr>
<tr><td>R18</td><td>2</td><td>4</td><td>4</td><td>3</td><td>1</td><td>1</td><td>1</td><td>1</td></tr>
<tr><td>R19</td><td>4</td><td>3</td><td>3</td><td>5</td><td>4</td><td>3</td><td>2</td><td>2</td></tr>
<tr><td>R20</td><td>2</td><td>2</td><td>2</td><td>1</td><td>5</td><td>7</td><td>5</td><td>5</td></tr>
<tr><td>R21</td><td>2</td><td>2</td><td>1</td><td>1</td><td>4</td><td>4</td><td>4</td><td>5</td></tr>
<tr><td>R22</td><td>5</td><td>5</td><td>4</td><td>3</td><td>2</td><td>4</td><td>3</td><td>3</td></tr>
<tr><td>R23</td><td>7</td><td>7</td><td>7</td><td>7</td><td>4</td><td>2</td><td>3</td><td>4</td></tr>
<tr><td>R24</td><td>3</td><td>4</td><td>5</td><td>4</td><td>4</td><td>3</td><td>5</td><td>4</td></tr>
<tr><td>R25</td><td>4</td><td>5</td><td>4</td><td>4</td><td>5</td><td>4</td><td>3</td><td>1</td></tr>
<tr><td>R26</td><td>5</td><td>2</td><td>5</td><td>6</td><td>1</td><td>3</td><td>2</td><td>2</td></tr>
<tr><td>R27</td><td>2</td><td>4</td><td>3</td><td>3</td><td>4</td><td>3</td><td>2</td><td>5</td></tr>
<tr><td>R28</td><td>1</td><td>2</td><td>2</td><td>1</td><td>5</td><td>5</td><td>3</td><td>5</td></tr>
<tr><td>R29</td><td>5</td><td>5</td><td>4</td><td>4</td><td>5</td><td>5</td><td>5</td><td>5</td></tr>
<tr><td>R30</td><td>4</td><td>6</td><td>4</td><td>3</td><td>5</td><td>4</td><td>5</td><td>4</td></tr>
<tr><td>R31</td><td>5</td><td>5</td><td>6</td><td>5</td><td>6</td><td>6</td><td>5</td><td>4</td></tr>
<tr><td>R32</td><td>5</td><td>4</td><td>3</td><td>3</td><td>5</td><td>4</td><td>3</td><td>5</td></tr>
<tr><td>R33</td><td>4</td><td>4</td><td>4</td><td>4</td><td>5</td><td>4</td><td>5</td><td>5</td></tr>
<tr><td>R34</td><td>4</td><td>4</td><td>4</td><td>4</td><td>4</td><td>3</td><td>4</td><td>3</td></tr>
<tr><td>R35</td><td>5</td><td>4</td><td>4</td><td>4</td><td>2</td><td>3</td><td>3</td><td>3</td></tr>
<tr><td>R36</td><td>6</td><td>4</td><td>4</td><td>4</td><td>3</td><td>3</td><td>3</td><td>4</td></tr>
<tr><td>R37</td><td>6</td><td>4</td><td>4</td><td>6</td><td>4</td><td>4</td><td>4</td><td>5</td></tr>
<tr><td>R38</td><td>4</td><td>6</td><td>4</td><td>5</td><td>5</td><td>6</td><td>4</td><td>5</td></tr>
<tr><td>R39</td><td>4</td><td>4</td><td>6</td><td>4</td><td>4</td><td>6</td><td>6</td><td>4</td></tr>
<tr><td>R40</td><td>2</td><td>1</td><td>2</td><td>2</td><td>6</td><td>4</td><td>5</td><td>3</td></tr>
<tr><td>R41</td><td>5</td><td>6</td><td>4</td><td>4</td><td>3</td><td>3</td><td>4</td><td>3</td></tr>
<tr><td>R42</td><td>4</td><td>4</td><td>4</td><td>4</td><td>1</td><td>2</td><td>4</td><td>3</td></tr>
<tr><td>R43</td><td>5</td><td>6</td><td>4</td><td>5</td><td>2</td><td>3</td><td>1</td><td>3</td></tr>
<tr><td>R44</td><td>2</td><td>2</td><td>1</td><td>1</td><td>3</td><td>5</td><td>2</td><td>3</td></tr>
<tr><td>R45</td><td>5</td><td>4</td><td>4</td><td>4</td><td>3</td><td>4</td><td>3</td><td>4</td></tr>
<tr><td>R46</td><td>3</td><td>5</td><td>6</td><td>4</td><td>2</td><td>4</td><td>3</td><td>2</td></tr>
<tr><td>R47</td><td>5</td><td>7</td><td>5</td><td>7</td><td>4</td><td>7</td><td>5</td><td>5</td></tr>
<tr><td>R48</td><td>5</td><td>6</td><td>6</td><td>5</td><td>5</td><td>6</td><td>4</td><td>5</td></tr>
<tr><td>R49</td><td>4</td><td>4</td><td>4</td><td>5</td><td>3</td><td>3</td><td>1</td><td>5</td></tr>
<tr><td>R50</td><td>2</td><td>4</td><td>5</td><td>1</td><td>4</td><td>2</td><td>3</td><td>3</td></tr>
<tr><td>R51</td><td>2</td><td>3</td><td>2</td><td>2</td><td>6</td><td>5</td><td>4</td><td>5</td></tr>
<tr><td>R52</td><td>4</td><td>3</td><td>1</td><td>3</td><td>6</td><td>6</td><td>5</td><td>5</td></tr>
<tr><td>R53</td><td>5</td><td>3</td><td>4</td><td>5</td><td>3</td><td>2</td><td>2</td><td>2</td></tr>
<tr><td>R54</td><td>3</td><td>3</td><td>3</td><td>4</td><td>4</td><td>3</td><td>3</td><td>2</td></tr>
<tr><td>R55</td><td>1</td><td>1</td><td>2</td><td>1</td><td>4</td><td>5</td><td>4</td><td>3</td></tr>
<tr><td>R56</td><td>2</td><td>4</td><td>2</td><td>4</td><td>4</td><td>7</td><td>5</td><td>4</td></tr>
<tr><td>R57</td><td>4</td><td>5</td><td>5</td><td>5</td><td>3</td><td>3</td><td>4</td><td>1</td></tr>
<tr><td>R58</td><td>3</td><td>5</td><td>4</td><td>6</td><td>5</td><td>5</td><td>4</td><td>4</td></tr>
<tr><td>R59</td><td>4</td><td>4</td><td>5</td><td>5</td><td>5</td><td>4</td><td>2</td><td>4</td></tr>
<tr><td>R60</td><td>3</td><td>5</td><td>4</td><td>3</td><td>3</td><td>1</td><td>4</td><td>2</td></tr>
<tr><td>R61</td><td>4</td><td>4</td><td>4</td><td>5</td><td>7</td><td>6</td><td>5</td><td>7</td></tr>
<tr><td>R62</td><td>3</td><td>4</td><td>4</td><td>3</td><td>4</td><td>6</td><td>6</td><td>5</td></tr>
<tr><td>R63</td><td>4</td><td>6</td><td>7</td><td>6</td><td>4</td><td>4</td><td>4</td><td>4</td></tr>
<tr><td>R64</td><td>5</td><td>5</td><td>3</td><td>5</td><td>3</td><td>6</td><td>3</td><td>4</td></tr>
<tr><td>R65</td><td>4</td><td>5</td><td>4</td><td>3</td><td>5</td><td>5</td><td>6</td><td>6</td></tr>
<tr><td>R66</td><td>3</td><td>2</td><td>2</td><td>3</td><td>4</td><td>4</td><td>4</td><td>3</td></tr>
<tr><td>R67</td><td>7</td><td>6</td><td>5</td><td>5</td><td>1</td><td>2</td><td>1</td><td>2</td></tr>
<tr><td>R68</td><td>2</td><td>3</td><td>4</td><td>4</td><td>3</td><td>1</td><td>2</td><td>2</td></tr>
<tr><td>R69</td><td>3</td><td>3</td><td>3</td><td>3</td><td>7</td><td>7</td><td>6</td><td>6</td></tr>
<tr><td>R70</td><td>4</td><td>4</td><td>3</td><td>4</td><td>2</td><td>1</td><td>1</td><td>1</td></tr>
<tr><td>R71</td><td>6</td><td>6</td><td>5</td><td>6</td><td>5</td><td>5</td><td>5</td><td>6</td></tr>
<tr><td>R72</td><td>1</td><td>1</td><td>1</td><td>1</td><td>6</td><td>6</td><td>5</td><td>5</td></tr>
<tr><td>R73</td><td>4</td><td>3</td><td>4</td><td>4</td><td>2</td><td>2</td><td>3</td><td>1</td></tr>
<tr><td>R74</td><td>5</td><td>5</td><td>4</td><td>6</td><td>4</td><td>5</td><td>5</td><td>5</td></tr>
<tr><td>R75</td><td>2</td><td>3</td><td>3</td><td>3</td><td>6</td><td>4</td><td>4</td><td>5</td></tr>
<tr><td>R76</td><td>4</td><td>5</td><td>6</td><td>4</td><td>4</td><td>5</td><td>5</td><td>4</td></tr>
<tr><td>R77</td><td>3</td><td>3</td><td>3</td><td>3</td><td>4</td><td>3</td><td>3</td><td>4</td></tr>
<tr><td>R78</td><td>6</td><td>4</td><td>5</td><td>5</td><td>3</td><td>2</td><td>4</td><td>2</td></tr>
<tr><td>R79</td><td>5</td><td>7</td><td>6</td><td>5</td><td>1</td><td>2</td><td>4</td><td>4</td></tr>
<tr><td>R80</td><td>4</td><td>3</td><td>4</td><td>4</td><td>2</td><td>2</td><td>3</td><td>3</td></tr>
<tr><td>R81</td><td>6</td><td>3</td><td>4</td><td>4</td><td>4</td><td>1</td><td>1</td><td>2</td></tr>
<tr><td>R82</td><td>3</td><td>3</td><td>4</td><td>3</td><td>6</td><td>3</td><td>4</td><td>3</td></tr>
<tr><td>R83</td><td>4</td><td>2</td><td>5</td><td>2</td><td>4</td><td>4</td><td>6</td><td>5</td></tr>
<tr><td>R84</td><td>5</td><td>3</td><td>4</td><td>4</td><td>5</td><td>5</td><td>4</td><td>4</td></tr>
<tr><td>R85</td><td>1</td><td>4</td><td>3</td><td>5</td><td>4</td><td>5</td><td>6</td><td>3</td></tr>
<tr><td>R86</td><td>6</td><td>5</td><td>5</td><td>6</td><td>4</td><td>4</td><td>4</td><td>4</td></tr>
<tr><td>R87</td><td>4</td><td>3</td><td>3</td><td>5</td><td>4</td><td>2</td><td>4</td><td>4</td></tr>
<tr><td>R88</td><td>1</td><td>3</td><td>3</td><td>3</td><td>6</td><td>5</td><td>4</td><td>5</td></tr>
<tr><td>R89</td><td>6</td><td>3</td><td>5</td><td>4</td><td>3</td><td>4</td><td>3</td><td>3</td></tr>
<tr><td>R90</td><td>2</td><td>3</td><td>3</td><td>1</td><td>1</td><td>2</td><td>2</td><td>2</td></tr>
<tr><td>R91</td><td>3</td><td>4</td><td>2</td><td>3</td><td>2</td><td>1</td><td>1</td><td>1</td></tr>
<tr><td>R92</td><td>5</td><td>5</td><td>5</td><td>4</td><td>4</td><td>4</td><td>4</td><td>4</td></tr>
<tr><td>R93</td><td>3</td><td>3</td><td>4</td><td>2</td><td>3</td><td>3</td><td>3</td><td>3</td></tr>
<tr><td>R94</td><td>4</td><td>4</td><td>5</td><td>3</td><td>3</td><td>5</td><td>4</td><td>5</td></tr>
<tr><td>R95</td><td>5</td><td>5</td><td>6</td><td>5</td><td>4</td><td>4</td><td>5</td><td>5</td></tr>
<tr><td>R96</td><td>5</td><td>3</td><td>4</td><td>5</td><td>3</td><td>2</td><td>3</td><td>4</td></tr>
<tr><td>R97</td><td>3</td><td>2</td><td>2</td><td>4</td><td>2</td><td>1</td><td>1</td><td>2</td></tr>
<tr><td>R98</td><td>5</td><td>6</td><td>4</td><td>5</td><td>4</td><td>3</td><td>3</td><td>2</td></tr>
<tr><td>R99</td><td>3</td><td>3</td><td>2</td><td>4</td><td>3</td><td>3</td><td>4</td><td>4</td></tr>
<tr><td>R100</td><td>6</td><td>5</td><td>6</td><td>3</td><td>1</td><td>3</td><td>2</td><td>1</td></tr>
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
frame:Load("SurveyItems.csv")
ModelDesign design
design:AddNumericalInput("item1")
design:AddNumericalInput("item2")
design:AddNumericalInput("item3")
design:AddNumericalInput("item4")
design:AddNumericalInput("item5")
design:AddNumericalInput("item6")
design:AddNumericalInput("item7")
design:AddNumericalInput("item8")
TestResult result = design:Run(frame)
output result:GetFormalSummary()
```

After describing each item, the output reports the two checks:

> Bartlett's test of sphericity was significant, χ²(28) = 409.39, p < .001, so the variables were correlated enough to summarize with components. The Kaiser-Meyer-Olkin measure of sampling adequacy was .81.

Here χ² is Bartlett's chi-squared and 28 its degrees of freedom. Then it lists all eight components, starting with "an eigenvalue of 3.36 (42.0% of the variance) for component 1" and "an eigenvalue of 2.52 (31.5% of the variance) for component 2", and ends by saying the loadings were rotated. By hand: df = 8 × 7 / 2 = 28, and component 1's share is 3.36 / 8 = 0.42. Only the first two eigenvalues are above 1; the other six are about 0.50 or less. Since Quorum rotates all eight components, its rotated loadings can differ from those of a program told to keep two.

**The listener.** The formal summary gives everything in sentences. To collect particular numbers from each step, add a class that is a `TestResultListener` and overrides the Visit action for each step of this sequence. The program then puts its own steps in a `Main` class:

A Quorum file holds one class, so this program has two files: `Main.quorum` and `ComponentReport.quorum`.

> **Block editor:** starting program, `Main.quorum`:

```quorum
use Libraries.Compute.Statistics.DataFrame
use Libraries.Compute.Statistics.Decisions.ModelDesign
use Libraries.Compute.Statistics.Decisions.Results.TestResult

class Main
    action Main
        DataFrame frame
        frame:Load("SurveyItems.csv")
        ModelDesign design
        design:AddNumericalInput("item1")
        design:AddNumericalInput("item2")
        design:AddNumericalInput("item3")
        design:AddNumericalInput("item4")
        design:AddNumericalInput("item5")
        design:AddNumericalInput("item6")
        design:AddNumericalInput("item7")
        design:AddNumericalInput("item8")
        TestResult result = design:Run(frame)
        ComponentReport report
        result:VisitSequence(report)
    end
end
```

> **Block editor:** a second file in the same program, `ComponentReport.quorum`:

```quorum
use Libraries.Containers.Array
use Libraries.Compute.Statistics.Decisions.TestResultListener
use Libraries.Compute.Statistics.Decisions.Results.Components.CheckReducibilityResult
use Libraries.Compute.Statistics.Decisions.Results.Components.CheckReducibilityStrengthResult
use Libraries.Compute.Statistics.Decisions.Results.Components.PrincipalComponentAnalysisResult
use Libraries.Compute.Statistics.Decisions.Results.Components.RotateComponentsResult

class ComponentReport is TestResultListener
    action VisitCheckReducibility(CheckReducibilityResult result)
        output "Bartlett's test: chi-squared = " + result:GetStatistic() + ", p = " + result:GetModelSignificance()
    end

    action VisitCheckReducibilityStrength(CheckReducibilityStrengthResult result)
        output "KMO = " + result:GetOverallMeasure()
    end

    action VisitPrincipalComponentAnalysis(PrincipalComponentAnalysisResult result)
        Array<number> eigenvalues = result:GetEigenvalues()
        Array<number> proportions = result:GetProportions()
        integer i = 0
        repeat while i < eigenvalues:GetSize()
            output "Component " + (i + 1) + ": eigenvalue " + eigenvalues:Get(i) + ", share " + proportions:Get(i)
            i = i + 1
        end
    end

    action VisitRotateComponents(RotateComponentsResult result)
        output "Rotation: " + result:GetRotation()
    end
end
```

`VisitSequence` calls the four actions in the order the steps ran: Bartlett's test, the KMO measure, the PCA, then the rotation. The listener overrides only these four; every other Visit action does nothing.

## Engage

The goal of this activity is to decide when the number of components matters, and what should come before deciding it. Work in pairs in the block editor.

<details>
<summary>The data: UnrelatedItems.csv, 60 rows, columns person, item1, item2, item3, item4, item5 and item6</summary>
<div role="region" aria-label="UnrelatedItems data table" tabindex="0" style="max-height: 20em; overflow: auto;">
<table>
<caption>UnrelatedItems.csv (imaginary): 60 rows</caption>
<thead><tr><th scope="col">person</th><th scope="col">item1</th><th scope="col">item2</th><th scope="col">item3</th><th scope="col">item4</th><th scope="col">item5</th><th scope="col">item6</th></tr></thead>
<tbody>
<tr><td>R01</td><td>2</td><td>2</td><td>5</td><td>4</td><td>4</td><td>7</td></tr>
<tr><td>R02</td><td>3</td><td>7</td><td>2</td><td>2</td><td>4</td><td>5</td></tr>
<tr><td>R03</td><td>3</td><td>6</td><td>6</td><td>5</td><td>6</td><td>7</td></tr>
<tr><td>R04</td><td>3</td><td>7</td><td>7</td><td>2</td><td>2</td><td>3</td></tr>
<tr><td>R05</td><td>1</td><td>6</td><td>7</td><td>4</td><td>4</td><td>6</td></tr>
<tr><td>R06</td><td>5</td><td>2</td><td>7</td><td>3</td><td>1</td><td>1</td></tr>
<tr><td>R07</td><td>5</td><td>4</td><td>4</td><td>3</td><td>2</td><td>5</td></tr>
<tr><td>R08</td><td>2</td><td>6</td><td>3</td><td>3</td><td>7</td><td>4</td></tr>
<tr><td>R09</td><td>7</td><td>2</td><td>6</td><td>4</td><td>3</td><td>6</td></tr>
<tr><td>R10</td><td>3</td><td>2</td><td>2</td><td>4</td><td>6</td><td>4</td></tr>
<tr><td>R11</td><td>1</td><td>1</td><td>2</td><td>2</td><td>1</td><td>1</td></tr>
<tr><td>R12</td><td>2</td><td>2</td><td>4</td><td>5</td><td>1</td><td>2</td></tr>
<tr><td>R13</td><td>6</td><td>6</td><td>2</td><td>4</td><td>6</td><td>6</td></tr>
<tr><td>R14</td><td>6</td><td>5</td><td>6</td><td>1</td><td>5</td><td>5</td></tr>
<tr><td>R15</td><td>1</td><td>3</td><td>4</td><td>5</td><td>7</td><td>7</td></tr>
<tr><td>R16</td><td>2</td><td>1</td><td>3</td><td>4</td><td>4</td><td>5</td></tr>
<tr><td>R17</td><td>7</td><td>3</td><td>7</td><td>7</td><td>2</td><td>1</td></tr>
<tr><td>R18</td><td>6</td><td>4</td><td>7</td><td>2</td><td>1</td><td>3</td></tr>
<tr><td>R19</td><td>4</td><td>6</td><td>5</td><td>1</td><td>4</td><td>1</td></tr>
<tr><td>R20</td><td>4</td><td>1</td><td>1</td><td>5</td><td>4</td><td>6</td></tr>
<tr><td>R21</td><td>2</td><td>2</td><td>3</td><td>1</td><td>6</td><td>3</td></tr>
<tr><td>R22</td><td>7</td><td>1</td><td>2</td><td>1</td><td>2</td><td>3</td></tr>
<tr><td>R23</td><td>3</td><td>3</td><td>4</td><td>1</td><td>5</td><td>7</td></tr>
<tr><td>R24</td><td>2</td><td>2</td><td>6</td><td>6</td><td>6</td><td>6</td></tr>
<tr><td>R25</td><td>5</td><td>1</td><td>7</td><td>5</td><td>5</td><td>4</td></tr>
<tr><td>R26</td><td>1</td><td>5</td><td>1</td><td>7</td><td>1</td><td>6</td></tr>
<tr><td>R27</td><td>7</td><td>3</td><td>2</td><td>5</td><td>4</td><td>5</td></tr>
<tr><td>R28</td><td>5</td><td>1</td><td>6</td><td>1</td><td>5</td><td>6</td></tr>
<tr><td>R29</td><td>5</td><td>1</td><td>7</td><td>7</td><td>4</td><td>1</td></tr>
<tr><td>R30</td><td>6</td><td>3</td><td>7</td><td>2</td><td>5</td><td>2</td></tr>
<tr><td>R31</td><td>1</td><td>1</td><td>1</td><td>7</td><td>2</td><td>7</td></tr>
<tr><td>R32</td><td>4</td><td>4</td><td>7</td><td>2</td><td>1</td><td>7</td></tr>
<tr><td>R33</td><td>6</td><td>5</td><td>1</td><td>7</td><td>2</td><td>5</td></tr>
<tr><td>R34</td><td>1</td><td>2</td><td>4</td><td>3</td><td>5</td><td>3</td></tr>
<tr><td>R35</td><td>7</td><td>2</td><td>3</td><td>7</td><td>6</td><td>7</td></tr>
<tr><td>R36</td><td>3</td><td>3</td><td>4</td><td>6</td><td>1</td><td>4</td></tr>
<tr><td>R37</td><td>6</td><td>5</td><td>2</td><td>4</td><td>3</td><td>1</td></tr>
<tr><td>R38</td><td>2</td><td>1</td><td>2</td><td>6</td><td>7</td><td>6</td></tr>
<tr><td>R39</td><td>6</td><td>2</td><td>5</td><td>1</td><td>6</td><td>3</td></tr>
<tr><td>R40</td><td>6</td><td>1</td><td>4</td><td>7</td><td>4</td><td>5</td></tr>
<tr><td>R41</td><td>3</td><td>4</td><td>2</td><td>7</td><td>6</td><td>3</td></tr>
<tr><td>R42</td><td>5</td><td>1</td><td>1</td><td>5</td><td>3</td><td>1</td></tr>
<tr><td>R43</td><td>7</td><td>7</td><td>4</td><td>4</td><td>4</td><td>4</td></tr>
<tr><td>R44</td><td>2</td><td>4</td><td>1</td><td>6</td><td>6</td><td>5</td></tr>
<tr><td>R45</td><td>2</td><td>7</td><td>7</td><td>1</td><td>1</td><td>7</td></tr>
<tr><td>R46</td><td>3</td><td>7</td><td>1</td><td>5</td><td>3</td><td>7</td></tr>
<tr><td>R47</td><td>1</td><td>1</td><td>2</td><td>4</td><td>1</td><td>3</td></tr>
<tr><td>R48</td><td>2</td><td>6</td><td>5</td><td>6</td><td>7</td><td>5</td></tr>
<tr><td>R49</td><td>6</td><td>5</td><td>5</td><td>3</td><td>4</td><td>4</td></tr>
<tr><td>R50</td><td>6</td><td>7</td><td>6</td><td>2</td><td>3</td><td>1</td></tr>
<tr><td>R51</td><td>4</td><td>6</td><td>4</td><td>6</td><td>4</td><td>1</td></tr>
<tr><td>R52</td><td>1</td><td>1</td><td>7</td><td>1</td><td>1</td><td>7</td></tr>
<tr><td>R53</td><td>4</td><td>3</td><td>4</td><td>4</td><td>4</td><td>3</td></tr>
<tr><td>R54</td><td>3</td><td>2</td><td>2</td><td>5</td><td>4</td><td>2</td></tr>
<tr><td>R55</td><td>4</td><td>5</td><td>1</td><td>6</td><td>5</td><td>2</td></tr>
<tr><td>R56</td><td>2</td><td>3</td><td>2</td><td>4</td><td>5</td><td>2</td></tr>
<tr><td>R57</td><td>7</td><td>4</td><td>4</td><td>2</td><td>5</td><td>3</td></tr>
<tr><td>R58</td><td>5</td><td>3</td><td>2</td><td>1</td><td>1</td><td>3</td></tr>
<tr><td>R59</td><td>6</td><td>4</td><td>2</td><td>6</td><td>1</td><td>3</td></tr>
<tr><td>R60</td><td>5</td><td>2</td><td>4</td><td>7</td><td>5</td><td>6</td></tr>
</tbody>
</table>
</div>
</details>

1. Change the listener's `VisitPrincipalComponentAnalysis` so that, instead of listing every component, it counts and outputs how many eigenvalues are above 1. Run it on SurveyItems.
2. The data set UnrelatedItems is also imaginary: 60 people answer six items made up to have nothing in common. Before running it, predict: will Bartlett's test be significant? How many eigenvalues will be above 1?
3. Change the program to load `UnrelatedItems.csv` with six inputs, `item1` to `item6`, and run it with your listener. Compare your predictions with the output.

Then discuss:
- On UnrelatedItems, the count of eigenvalues above 1 still gives a number of components. Should anyone report those components? Which step in the sequence warned you, and should a program check it before counting?
- Bartlett's test uses the p < .05 cut-off, a convention rather than a law of nature. With 100 or more people, even weak correlations can make it significant. Which number in the sequence tells you more about whether the variables share enough to summarize?
- The formal summary for both data sets says "Every component was kept". What would you add to a report so a reader knows how many components you chose, and by which rule?

## Wrap up

A principal component analysis summarizes many numerical variables with fewer components, ordered by how much variation each holds. Quorum checks first that there is something to summarize, then finds every component and rotates them; choosing how many to keep is left to you. A listener lets a program collect the numbers it needs from each step. Why do the checks come before the analysis, and not after?

Next: [Running One Test Alone: Turning Off the Sequence](../Choices/TestAlone.md).

## References

1. Pearson, K. (1901). [On lines and planes of closest fit to systems of points in space](https://doi.org/10.1080/14786440109462720). *The London, Edinburgh, and Dublin Philosophical Magazine and Journal of Science, 2*(11), 559–572.
2. Hotelling, H. (1933). [Analysis of a complex of statistical variables into principal components](https://doi.org/10.1037/h0071325). *Journal of Educational Psychology, 24*(6), 417–441.
3. Bartlett, M. S. (1950). [Tests of significance in factor analysis](https://doi.org/10.1111/j.2044-8317.1950.tb00285.x). *British Journal of Statistical Psychology, 3*(2), 77–85.
4. Kaiser, H. F. (1970). [A second generation little jiffy](https://doi.org/10.1007/BF02291817). *Psychometrika, 35*(4), 401–415.
5. Kaiser, H. F., & Rice, J. (1974). [Little Jiffy, Mark IV](https://doi.org/10.1177/001316447403400115). *Educational and Psychological Measurement, 34*(1), 111–117.
6. Kaiser, H. F. (1958). [The varimax criterion for analytic rotation in factor analysis](https://doi.org/10.1007/BF02289233). *Psychometrika, 23*(3), 187–200.
7. Kaiser, H. F. (1960). [The application of electronic computers to factor analysis](https://doi.org/10.1177/001316446002000116). *Educational and Psychological Measurement, 20*(1), 141–151.
8. Horn, J. L. (1965). [A rationale and test for the number of factors in factor analysis](https://doi.org/10.1007/BF02289447). *Psychometrika, 30*(2), 179–185.
9. Zwick, W. R., & Velicer, W. F. (1986). [Comparison of five rules for determining the number of components to retain](https://doi.org/10.1037/0033-2909.99.3.432). *Psychological Bulletin, 99*(3), 432–442.

---

## Review notes (not part of the page)

- **Source examples:** quorum-test `QuorumTest/SourceCode/Tests/ModelDesign/StudentChoices/Components/PrincipalComponentAnalysisExample.quorum` (data `StudentChoices/Data/SurveyItems.csv`) and, for Engage, `PrincipalComponentAnalysisUnrelatedExample.quorum` (data `UnrelatedItems.csv`, the boundary example). The starting program is the first example's `Run` action without its class.
- **Output:** the quoted Bartlett and KMO sentences and the two eigenvalue phrases are copied from the StudentChoices log ([73/79]). They match R (`References/Components/PrincipalComponentAnalysisExample.txt`: χ² = 409.389, df = 28, p = 2.4e-69, KMO 0.809, eigenvalues 3.357, 2.523, 0.503 …). I also checked Bartlett's formula with Rscript on the CSV: −(99 − 21/6) ln|R| = 409.3886, and on UnrelatedItems 16.0516, matching both. The listener's output is not shown: it isn't in the log.
- **Library check:**
  - `ModelDesign:AddNumericalInput` at `Statistics/Decisions/ModelDesign.quorum:179`; `Run(DataFrame)` at `:1741`; `TestResult:GetFormalSummary` at `Results/TestResult.quorum:336`.
  - Listener actions: `TestResultListener.quorum:205` (`VisitCheckReducibility`), `:209` (`VisitCheckReducibilityStrength`), `:213` (`VisitPrincipalComponentAnalysis`), `:217` (`VisitRotateComponents`).
  - `TestResult:VisitSequence` at `Results/TestResult.quorum:124` (before, this one, after); `GetStatistic` at `:586`; `GetModelSignificance` at `:576`.
  - `CheckReducibilityStrengthResult:GetOverallMeasure` at `Results/Components/CheckReducibilityStrengthResult.quorum:64`.
  - `PrincipalComponentAnalysisResult:GetEigenvalues` at `Results/Components/PrincipalComponentAnalysisResult.quorum:75`, `GetProportions` at `:80` (both `Array<number>`).
  - `RotateComponentsResult:GetRotation` at `Results/Components/RotateComponentsResult.quorum:66` (returns the rotation's name; the formal summary prints it as "orthogonal varimax").
  - The sequence order (Bartlett first, KMO second, rotation after) is from the class comments in `CheckReducibilityResult.quorum:25–27`, `CheckReducibilityStrengthResult.quorum:26–27` and `RotateComponentsResult.quorum:30–31`.
- **Not compiled:** the listener class and the Engage changes haven't been run. Layout: one program with `class Main` and the listener class (the user's choice, 2026-11-30).
- **Known limit shown on the page:** Quorum keeps and rotates every component, with no retention rule. The page says so in "What the Test Is" and in "Running It", where a student comparing loadings with R (which rotated two components, RC1 and RC2) would trip on it.
- **References checked** with `Tools/checkdoi.py` (Crossref, 2026-11-30): all nine DOIs resolve, and authors, year, title, journal, volume, issue and pages match what is written. Crossref gives full page ranges for all nine. Crossref's journal title for [3] is *British Journal of Statistical Psychology* (now the *British Journal of Mathematical and Statistical Psychology*).
- **To verify (written from memory):** that Bartlett's 1950 paper is the right original for the sphericity test (it is the usual citation; Bartlett also wrote on the chi-squared approximation in 1951 and 1954); that Hotelling coined "principal components"; the summary of Zwick and Velicer's findings (eigenvalue-above-1 rule tends to overestimate; parallel analysis among the most accurate); "Little Jiffy" being the 1970 paper that introduced the measure of sampling adequacy.
- **Engage answers:**
  1. SurveyItems: 2 eigenvalues above 1 (3.36, 2.52; log [73/79]).
  2–3. UnrelatedItems (log [74/79]): Bartlett χ²(15) = 16.05, p = .379, not significant; KMO .52; yet 3 eigenvalues are above 1 (1.55, 1.20, 1.02). R agrees (3 above 1).
  - Discussion: no, those components summarize noise; Bartlett's test (and the low KMO) warned first, so a program should check them before counting. KMO is an index not driven by sample size the way a p-value is, so it says more about adequacy. A report should state how many components were kept and the rule (for example parallel analysis), since Quorum keeps all of them.
- **Second pass (2026-12-01):** "0.50 or less" became "about 0.50 or less" (the third eigenvalue is 0.5029). Updated stale line numbers.
- **Data table (2026-12-01):** the page now shows SurveyItems.csv (100 rows), UnrelatedItems.csv (60 rows) in full, generated by script from `StudentChoices/Data/`, each folded in a closed `<details>` with a scrollable, keyboard-focusable table, the same markup as the McNemar-Bowker page (`Categories/CompareTwoRelatedCategoriesSeveralLevels.md`), whose review notes give the WCAG 2.1 AA points.
