# Reproducing data in "Deconvoluting interrelationships between concentrations and chemical shifts in urine provides a powerful analysis tool" with a random number generator

**Summary**

- 16,218 cells of the three supplementary workbooks (Supplementary Data 2, 3 and 4: "observed" and "predicted" 1H NMR chemical shifts in ppm) equal, to within 2e-14 ppm, linear functions of the stream of MATLAB's default random number generator (Mersenne Twister, seed 5489): 7,560 of 8,000 cells in Data 2, 4,800 cells in 20 of 89 sheets of Data 3, 3,858 cells in 6 of 89 sheets of Data 4.
- Recipe: an "observed" column is `a + b*rand` over a narrow ppm range, and each "predicted" column is the observed one plus a uniform error taken from another block of the same stream.
- The paper calls these values chemical shifts that "were measured" and "observed". It says concentrations, pH and temperature of 40 samples were "chosen randomly"; it does not say the shifts were simulated.
- Supporting observation: five pairs of different metabolites have "observed" columns that are exactly linearly related (r = 1.000000 over 40 or 120 samples), and the generated columns do not co-vary across samples the way the 4-decimal columns of Data 3 do.

## Paper

Takis P. G., Schäfer H., Spraul M., Luchinat C. "Deconvoluting interrelationships between concentrations and chemical shifts in urine provides a powerful analysis tool". *Nature Communications* 2017; 8: 1662. DOI: [10.1038/s41467-017-01587-0](https://doi.org/10.1038/s41467-017-01587-0). Europe PMC: [PMC5698486](https://europepmc.org/article/PMC/PMC5698486).

## Important

Findings discussed in this README file are presented for informational purposes only. Nothing shown or expressed is intended to be an accusation of misconduct against any party, nor should be used in place of an independent investigation by responsible authorities. We believe the material included here is accurate; however, this material has not been independently verified, audited, or tested. We cannot and do not guarantee that it is error-free. Everything here is based on publicly available information, which may be incomplete or in error. Additional information, such as raw data or clarification by the authors, could affect the information presented and any concerns expressed. So far as we know, none of the authors involved in the production of this material have any financial conflicts of interest with the research or researchers discussed.

## Dataset

The paper builds a predictor of urine NMR chemical shifts (δ) from metabolite concentrations, pH and temperature. Three supplementary workbooks hold, per spin system, one sheet with "observed" (δobs) and "predicted" (δpred) shifts:

- **Supplementary Data 2** (`MOESM4`, 50 sheets): 40 artificial urine samples. Column B is δobs; C, D, E are predictions (workbook headers: "Directly from the concentration-pH values", "Directly from the "navigator" signals", "Indirectly from the "navigator" signals"). The paper: "The predictor was tested by independently preparing 40 artificial urine samples containing the active metabolites, ions, and albumin but with all concentrations—and pH values in the range 6.4–7.6—chosen randomly".
- **Supplementary Data 3** (`MOESM5`, 89 sheets): 120 real urine samples, column B δpred, column C δobs. The paper: "This amounts to a total of 11,280 chemical shifts that were measured and that were all accurately predicted." In Methods, about the 4,501 training spectra: "their chemical shift values were recorded till at least the 5th decimal of ppm in each case."
- **Supplementary Data 4** (`MOESM6`, 89 sheets): spectra from earlier studies, column B δpred, column C δobs. The paper: "In total, 28,983 signals in these data sets were unambiguously assigned".
- Data availability (Methods): "All concentration and chemical shift data are available in the Supplementary Tables 1–5 and Supplementary Data 1–4. All data is available from the authors upon reasonable request."

## Finding

In MATLAB (the paper: "The predictor was developed in Matlab"). `generate.m` is the complete program, one line per block of cells (all 239 block columns, 16,218 cells); its first lines:

```matlab
% Regenerates the chemical-shift tables of PMC5698486 (Takis et al., Nat Commun 2017; 8: 1662)
% from MATLAB's default random stream: one seed, one draw of 13303 numbers, then one line per
% published block of cells. Each line gives the file, sheet, Excel column, first Excel row and
% the generated values: a constant plus coefficient times a window of u, one term per window
% (windows of u are 1-based, so the first 40 draws are u(1:40)).
rng('default');                      % Mersenne Twister, seed 5489
u = rand(13303, 1);
G = cell(0, 5);                      % file, sheet, column, first row, values

% Supplementary Data 2, sheet "acetate H4 (s)"
G(end+1,:) = {'MOESM4', 'acetate H4 (s)', 'B', 3, 1.923 + 0.007*u(1:40)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'acetate H4 (s)', 'C', 3, 1.9228 + 0.007*u(1:40) + 0.0004*u(41:80)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'acetate H4 (s)', 'D', 3, 1.92285 + 0.007*u(1:40) + 0.0003*u(81:120)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'acetate H4 (s)', 'E', 3, 1.9228 + 0.007*u(1:40) + 0.0004*u(121:160)};  % predicted indirectly from the "navigator" signals, rows 3-42
% first 14 of 325 lines; the full program is generate.m
```

- **Data 2:** 189 block columns in 49 of 50 sheets follow this pattern. Every window starts at a multiple of 40 (the number of samples); `summary_by_block.csv` lists all 239 recipes. Ranges are narrow (acetate: 1.923 to 1.930 ppm); error widths are 0.0001 to 0.0016 ppm.
- **Data 3:** in 20 sheets, column C = `a + b*u` (windows start at multiples of 120; for example 3-hydroxybutyrate H3: `1.208 - 0.0039*u(241:360)`) and column B = C plus a uniform error. The other 69 sheets have no recipe (65 of them print column C with 4 decimals).
- **Data 4:** in 6 sheets, rows 797 or 1013 to the end: B = `a + b*u` and C = B plus a uniform error (L-alanine H6: `B = 1.4841 + 0.0079*u(911:1255)`, `C = B - 0.0009 + 0.0018*u(2267:2611)`).
- **Second spin systems** of one metabolite (Data 2: glutamine H7b, glutamate H6a; Data 3: glutamine H7b, sarcosine H4) reuse the first system's draw and add one or more further draws.
- The recipes work on the stream values directly, so the predicted columns do not depend on the printed (15-digit) observed ones. The paper does not say any of the values were simulated.
- Cells are printed with 15 significant digits. `replay.py` accepts a difference of at most 2e-14; the largest is 1.2e-14, and 15,127 of 16,218 cells are equal to the printed digits exactly (the rest differ by floating-point rounding of the sum).

`python replay.py` prints:

```
16218 of 16218 cells reproduced (tolerance 2e-14 ppm) in 239 block columns of 228 sheets.
```

## Published vs generated values

Shown to 10 decimals; `compare.csv` has full precision. Supplementary Data 2, sheet "acetate H4 (s)" (rows 3, 4, 5 and 42 of 3–42):

<table>
<tr><th rowspan="2">Row</th><th colspan="2">Observed (δobs)</th><th colspan="2">Predicted: concentration-pH values</th><th colspan="2">Predicted: "navigator" signals</th><th colspan="2">Predicted: indirectly from "navigator"</th></tr>
<tr><th>published</th><th>generated</th><th>published</th><th>generated</th><th>published</th><th>generated</th><th>published</th><th>generated</th></tr>
<tr><td>3</td><td>1.9287030658</td><td>1.9287030658</td><td>1.9286785635</td><td>1.9286785635</td><td>1.9286585637</td><td>1.9286585637</td><td>1.9285457269</td><td>1.9285457269</td></tr>
<tr><td>4</td><td>1.9293405436</td><td>1.9293405436</td><td>1.9292931669</td><td>1.9292931669</td><td>1.9294397921</td><td>1.9294397921</td><td>1.9295253028</td><td>1.9295253028</td></tr>
<tr><td>5</td><td>1.9238889077</td><td>1.9238889077</td><td>1.9239951144</td><td>1.9239951144</td><td>1.9239144869</td><td>1.9239144869</td><td>1.9236907614</td><td>1.9236907614</td></tr>
<tr><td>42</td><td>1.9232411226</td><td>1.9232411226</td><td>1.9232304381</td><td>1.9232304381</td><td>1.9232239260</td><td>1.9232239260</td><td>1.9230856037</td><td>1.9230856037</td></tr>
</table>

Supplementary Data 3, sheet "3-hydroxybutyrate H3 (d)" (rows 2–121):

<table>
<tr><th rowspan="2">Row</th><th colspan="2">Predicted (δpred)</th><th colspan="2">Observed (δobs)</th></tr>
<tr><th>published</th><th>generated</th><th>published</th><th>generated</th></tr>
<tr><td>2</td><td>1.2074762686</td><td>1.2074762686</td><td>1.2076664884</td><td>1.2076664884</td></tr>
<tr><td>3</td><td>1.2069446792</td><td>1.2069446792</td><td>1.2069763193</td><td>1.2069763193</td></tr>
<tr><td>4</td><td>1.2049406029</td><td>1.2049406029</td><td>1.2048760430</td><td>1.2048760430</td></tr>
<tr><td>121</td><td>1.2073259607</td><td>1.2073259607</td><td>1.2073326278</td><td>1.2073326278</td></tr>
</table>

Supplementary Data 4, sheet "L-alanine H6 (d)" (rows 1013–1357):

<table>
<tr><th rowspan="2">Row</th><th colspan="2">Predicted (δpred)</th><th colspan="2">Observed (δobs)</th></tr>
<tr><th>published</th><th>generated</th><th>published</th><th>generated</th></tr>
<tr><td>1013</td><td>1.4853195215</td><td>1.4853195215</td><td>1.4849759908</td><td>1.4849759908</td></tr>
<tr><td>1014</td><td>1.4871126271</td><td>1.4871126271</td><td>1.4864302694</td><td>1.4864302694</td></tr>
<tr><td>1015</td><td>1.4853729584</td><td>1.4853729584</td><td>1.4861213366</td><td>1.4861213366</td></tr>
<tr><td>1357</td><td>1.4907278598</td><td>1.4907278598</td><td>1.4910040821</td><td>1.4910040821</td></tr>
</table>

## Supporting observations (`python checks.py`)

1. **Counts.** Data 3 has 11,341 observed cells (paper: 11,280 measured shifts). Data 4 has 21,071 predicted and 20,965 observed cells (paper: 28,983 signals).
2. **Precision.** Data 3 column C has 15 digits in 2,638 of 11,341 cells (2,400 reproduced) and 4 decimals elsewhere. In Data 4 sheet "L-alanine H6 (d)", column B has 4 decimals in rows 2–1012 and 15 digits from row 1013; column C has 15 digits throughout.
3. **Shared draws.** Five pairs of different metabolites use the same stream block: L-alanine H6 and L-serine H3 (Data 2); L-aspartate H6 and propylene glycol H5, betaine H3 and 3-hydroxybutyrate H3 (r = −1), erythritol H5 and N,N-dimethylglycine H4, D-glucose H11 and sarcosine H6 (Data 3). Their observed columns correlate at |r| = 1.000000.
4. **No co-variation.** The paper says pH is a main source of shift variability. The 49 generated Data 2 columns have a median |r| of 0.11 between sheets, the same as independent uniform samples (0.11). In Data 3 the 68 observed columns that are not reproduced have median |r| = 0.24, the 20 generated ones 0.07 (independent: 0.06).
5. **Error shape.** For (prediction − observation), the largest deviation from the mean is at most 1.94 sd in the 20 generated Data 3 sheets (median 1.85; a bounded, uniform shape). In 48 Data 3 sheets with 4-decimal observed values it has median 3.20 sd and reaches 5.94.
6. **Identical columns.** In Data 2, L-alanine H6 columns C and D, and L-threonine H4 columns D and E, are identical to 15 digits.

## Technical notes

MATLAB's `rand` doubles are NumPy's `RandomState(5489).random_sample()` doubles (two 32-bit words each). `find_recipes.py` correlates each block column with every window of the first 100,000 draws, refines by least squares and rounds the coefficients to the fewest decimals that still reproduce every cell. Windows lie at positions 0–7439 (Data 2), 0–2639 (Data 3) and 910–13302 (Data 4). `recipes.csv` has one row per block column (`const`, then up to four coefficient/offset pairs).

## Not explained

- **Data 2:** 440 of 8,000 cells. Seven columns in four sheets match the observed draw plus one error block but keep a residual of up to 9e-5 ppm (check 10) (guanidoacetate H4 D, E; myoinositol H4,6 C, E; trimethylamine-N-oxide E; taurine H6 D, E). The 3-methylhistidine H5 sheet (header "Real urine test sample") has no recipe in its four columns.
- **Data 3:** 69 sheets have no recipe, 65 with 4-decimal observed values. Four sheets with 15-digit cells (3-aminoisobutyrate H7, dimethyl sulfone H4,5, L-glutamate H6a, L-lysine H8) were not reproduced (`unexplained_blocks.csv`).
- **Data 4:** 19,457 column C cells printed with 15 digits have no recipe: the upper rows of every sheet, and column C of hippurate H10 and H6,2 (842 cells) in the lower block.
- How the blocks relate to one program (why windows sit where they do; why only some sheets) is not reconstructed. Possible explanations: placeholder values later replaced, a demonstration table, or values generated for sheets lacking data.

## Open checks

- Whether Supplementary Fig. 2 and 4, and Fig. 5 and 7 plot cells from the reproduced sheets.
- Supplementary Data 1 (concentrations, pH and temperature of 4,501 mixtures) was not examined here: a generic `rngdetect screen` of it timed out without a result.
- The paper states "All linear regressions show R values of 98.8 or better"; the Pearson r between columns B and C of Data 3 is below 0.988 in 22 of 89 sheets (smallest 0.957), so the sentence may refer to another quantity.
- No earlier version of the work (thesis, preprint) was searched for.

## Status

- Found with `rngdetect` version 0.1.0 (PMC Open Access supplementary-spreadsheet screen, 2026-11-12).
- Reviewer verdict: *pending*.
- The authors and the journal have not been contacted.

This repository documents a reproducible numerical match and does not establish how or why the values entered the paper.

## About this reproduction

> This repository documents one paper. A short script reproduces values that the paper
> presents as data or results exactly from a standard random-number generator with a
> well-known seed. The scripts are self-contained (NumPy, and MATLAB/GNU Octave or R where the
> authors probably used that language), so you do not need to trust any detection tool: run
> them and compare the output with the published values.
>
> The match was replayed independently and reviewed against the paper's text. The scripts and
> this write-up were prepared with AI assistance (Claude Sonnet 5.5); `replay.py` fails unless every
> cell it reports as reproduced equals the published value, and any published cell that does
> not reproduce is listed under "Not explained".
>
> **Reading it.** A reproduced column shows that the published numbers equal a generator's
> output. It does not show how they got there. There can be innocent explanations, such as a
> placeholder table left in by mistake, a disclosed simulation we missed, or undisclosed
> anonymisation. The sections above state what the paper says about the values and what is
> still unexplained.

<!-- rngdetect-kit:start -->
## Generator details

Every block the `rngdetect` screen matched in this paper, with the call that regenerates it.
`rngdetect_replay_kit/` replays each block in a fresh session and checks it cell by cell against the
published values (`published_values.csv` gives each value's sheet and cell). The kit is
written automatically from the screen's fits and covers only those blocks; the sections above
cover the rest of the reproduction.

| block | where | Python (NumPy) | MATLAB / R | stream positions | values reproduced |
|---|---|---|---|---|---|
| F1B1 | 41467_2017_1587_MOESM4_ESM.xlsx [3-aminoisobutyrate H7 (d)], column 'Observed chemical shift value (δobs) (ppm | `np.random.seed(5489)`, then `1.195 + 0.0056 * np.random.random_sample(400)` | `rng('default')`, then `1.195 + 0.0056 * rand(400, 1)` | 360–399 | 40 of 40 |
| F2B1 | 41467_2017_1587_MOESM4_ESM.xlsx [D-glucose H11 (dd)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `3.905 + 0.007 * np.random.random_sample(2600)` | `rng('default')`, then `3.905 + 0.007 * rand(2600, 1)` | 2560–2599 | 40 of 40 |
| F3B1 | 41467_2017_1587_MOESM4_ESM.xlsx [D-glucose part of H4 (t)], column 'Observed chemical shift value (δobs) (ppm) | `np.random.seed(5489)`, then `3.4984 + 0.0138 * np.random.random_sample(2760)` | `rng('default')`, then `3.4984 + 0.0138 * rand(2760, 1)` | 2720–2759 | 40 of 40 |
| F4B1 | 41467_2017_1587_MOESM4_ESM.xlsx [L-alanine H6 (d)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `1.4831 + 0.0092 * np.random.random_sample(200)` | `rng('default')`, then `1.4831 + 0.0092 * rand(200, 1)` | 160–199 | 40 of 40 |
| F5B1 | 41467_2017_1587_MOESM4_ESM.xlsx [L-asparagine H6a (m)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `2.8638 + 0.0342 * np.random.random_sample(560)` | `rng('default')`, then `2.8638 + 0.0342 * rand(560, 1)` | 520–559 | 40 of 40 |
| F6B1 | 41467_2017_1587_MOESM4_ESM.xlsx [L-asparagine H6b (m)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `2.9506 + 0.0161 * np.random.random_sample(720)` | `rng('default')`, then `2.9506 + 0.0161 * rand(720, 1)` | 680–719 | 40 of 40 |
| F7B1 | 41467_2017_1587_MOESM4_ESM.xlsx [L-aspartate H6 (dd)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `2.81 + 0.0116 * np.random.random_sample(960)` | `rng('default')`, then `2.81 + 0.0116 * rand(960, 1)` | 920–959 | 40 of 40 |
| F8B1 | 41467_2017_1587_MOESM4_ESM.xlsx [L-glutamate H6b (m)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `2.3366 + 0.0129 * np.random.random_sample(3320)` | `rng('default')`, then `2.3366 + 0.0129 * rand(3320, 1)` | 3280–3319 | 40 of 40 |
| F9B1 | 41467_2017_1587_MOESM4_ESM.xlsx [L-glutamine H7a (m) ], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `2.4386 + 0.0091 * np.random.random_sample(2920)` | `rng('default')`, then `2.4386 + 0.0091 * rand(2920, 1)` | 2880–2919 | 40 of 40 |
| F10B1 | 41467_2017_1587_MOESM4_ESM.xlsx [L-histidine H5 (s)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `7.084 + 0.136 * np.random.random_sample(120)` | `rng('default')`, then `7.084 + 0.136 * rand(120, 1)` | 80–119 | 40 of 40 |
| F11B1 | 41467_2017_1587_MOESM4_ESM.xlsx [L-lysine H8 (m)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `1.732 + 0.0068 * np.random.random_sample(4920)` | `rng('default')`, then `1.732 + 0.0068 * rand(4920, 1)` | 4880–4919 | 40 of 40 |
| F12B1 | 41467_2017_1587_MOESM4_ESM.xlsx [L-serine H3 (dd)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `3.854 + 0.017 * np.random.random_sample(200)` | `rng('default')`, then `3.854 + 0.017 * rand(200, 1)` | 160–199 | 40 of 40 |
| F13B1 | 41467_2017_1587_MOESM4_ESM.xlsx [L-threonine H4 (m)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `4.261 + 0.02 * np.random.random_sample(160)` | `rng('default')`, then `4.261 + 0.02 * rand(160, 1)` | 120–159 | 40 of 40 |
| F14B1 | 41467_2017_1587_MOESM4_ESM.xlsx [L-threonine H6 (d)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `3.5998 + 0.023 * np.random.random_sample(7000)` | `rng('default')`, then `3.5998 + 0.023 * rand(7000, 1)` | 6960–6999 | 40 of 40 |
| F15B1 | 41467_2017_1587_MOESM4_ESM.xlsx [acetate H4 (s)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `1.923 + 0.007 * np.random.random_sample(40)` | `rng('default')`, then `1.923 + 0.007 * rand(40, 1)` | 0–39 | 40 of 40 |
| F16B1 | 41467_2017_1587_MOESM4_ESM.xlsx [allantoin H4 (s)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `5.39 + 0.015 * np.random.random_sample(7160)` | `rng('default')`, then `5.39 + 0.015 * rand(7160, 1)` | 7120–7159 | 40 of 40 |
| F17B1 | 41467_2017_1587_MOESM4_ESM.xlsx [betaine H3 (s)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `3.9033 + 0.009 * np.random.random_sample(1280)` | `rng('default')`, then `3.9033 + 0.009 * rand(1280, 1)` | 1240–1279 | 40 of 40 |
| F18B1 | 41467_2017_1587_MOESM4_ESM.xlsx [betaine H5,7,8 (s)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `3.2663 + 0.0063 * np.random.random_sample(1120)` | `rng('default')`, then `3.2663 + 0.0063 * rand(1120, 1)` | 1080–1119 | 40 of 40 |
| F19B1 | 41467_2017_1587_MOESM4_ESM.xlsx [creatine H4 (s)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `3.9332 + 0.01 * np.random.random_sample(1440)` | `rng('default')`, then `3.9332 + 0.01 * rand(1440, 1)` | 1400–1439 | 40 of 40 |
| F20B1 | 41467_2017_1587_MOESM4_ESM.xlsx [creatine H6 (s)], column 'Directly from the "navigator" signals' | `np.random.seed(5489)`, then `3.0395 + 0.0067 * np.random.random_sample(1600)` | `rng('default')`, then `3.0395 + 0.0067 * rand(1600, 1)` | 1560–1599 | 40 of 40 |
| F21B1 | 41467_2017_1587_MOESM4_ESM.xlsx [cystine H4,7 (dd)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `4.099 + 0.0375 * np.random.random_sample(320)` | `rng('default')`, then `4.099 + 0.0375 * rand(320, 1)` | 280–319 | 40 of 40 |
| F22B1 | 41467_2017_1587_MOESM4_ESM.xlsx [dimethyl sulfone H4,5 (s)], column 'Observed chemical shift value (δobs) (ppm | `np.random.seed(5489)`, then `3.1581 + 0.0057 * np.random.random_sample(1760)` | `rng('default')`, then `3.1581 + 0.0057 * rand(1760, 1)` | 1720–1759 | 40 of 40 |
| F23B1 | 41467_2017_1587_MOESM4_ESM.xlsx [dimethylamine H2,3 (s)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `2.7207 + 0.0103 * np.random.random_sample(1920)` | `rng('default')`, then `2.7207 + 0.0103 * rand(1920, 1)` | 1880–1919 | 40 of 40 |
| F24B1 | 41467_2017_1587_MOESM4_ESM.xlsx [erythritol part of H5 (m)], column 'Observed chemical shift value (δobs) (ppm | `np.random.seed(5489)`, then `3.6889 + 0.0139 * np.random.random_sample(2080)` | `rng('default')`, then `3.6889 + 0.0139 * rand(2080, 1)` | 2040–2079 | 40 of 40 |
| F25B1 | 41467_2017_1587_MOESM4_ESM.xlsx [ethanolamine H2 (t)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `3.8317 + 0.01 * np.random.random_sample(2280)` | `rng('default')`, then `3.8317 + 0.01 * rand(2280, 1)` | 2240–2279 | 40 of 40 |
| F26B1 | 41467_2017_1587_MOESM4_ESM.xlsx [formate H2 (s)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `8.459 + 0.0112 * np.random.random_sample(2440)` | `rng('default')`, then `8.459 + 0.0112 * rand(2440, 1)` | 2400–2439 | 40 of 40 |
| F27B1 | 41467_2017_1587_MOESM4_ESM.xlsx [glycerol H3,5a (m)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `3.5677 + 0.0053 * np.random.random_sample(3640)` | `rng('default')`, then `3.5677 + 0.0053 * rand(3640, 1)` | 3600–3639 | 40 of 40 |
| F28B1 | 41467_2017_1587_MOESM4_ESM.xlsx [glycerol H3,5b (m)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `3.6611 + 0.0076 * np.random.random_sample(3800)` | `rng('default')`, then `3.6611 + 0.0076 * rand(3800, 1)` | 3760–3799 | 40 of 40 |
| F29B1 | 41467_2017_1587_MOESM4_ESM.xlsx [glycolate H2 (s)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `3.9496 + 0.0229 * np.random.random_sample(4040)` | `rng('default')`, then `3.9496 + 0.0229 * rand(4040, 1)` | 4000–4039 | 40 of 40 |
| F30B1 | 41467_2017_1587_MOESM4_ESM.xlsx [guanidoacetate H4 (s)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `3.7994 + 0.0073 * np.random.random_sample(4200)` | `rng('default')`, then `3.7994 + 0.0073 * rand(4200, 1)` | 4160–4199 | 40 of 40 |
| F31B1 | 41467_2017_1587_MOESM4_ESM.xlsx [hippurate H10 (d)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `3.9693 + 0.0069 * np.random.random_sample(4440)` | `rng('default')`, then `3.9693 + 0.0069 * rand(4440, 1)` | 4400–4439 | 40 of 40 |
| F32B1 | 41467_2017_1587_MOESM4_ESM.xlsx [hippurate H3,5 (m)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `7.5485 + 0.0157 * np.random.random_sample(4600)` | `rng('default')`, then `7.5485 + 0.0157 * rand(4600, 1)` | 4560–4599 | 40 of 40 |
| F33B1 | 41467_2017_1587_MOESM4_ESM.xlsx [hippurate H6,2 (m)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `7.6359 + 0.0158 * np.random.random_sample(4760)` | `rng('default')`, then `7.6359 + 0.0158 * rand(4760, 1)` | 4720–4759 | 40 of 40 |
| F34B1 | 41467_2017_1587_MOESM4_ESM.xlsx [lactate H3 (d)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `1.3329 + 0.0103 * np.random.random_sample(7320)` | `rng('default')`, then `1.3329 + 0.0103 * rand(7320, 1)` | 7280–7319 | 40 of 40 |
| F35B1 | 41467_2017_1587_MOESM4_ESM.xlsx [methanol H2 (s)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `3.365 + 0.006 * np.random.random_sample(5080)` | `rng('default')`, then `3.365 + 0.006 * rand(5080, 1)` | 5040–5079 | 40 of 40 |
| F36B1 | 41467_2017_1587_MOESM4_ESM.xlsx [myoinositol H1,3 (t)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `3.6283 + 0.0108 * np.random.random_sample(5640)` | `rng('default')`, then `3.6283 + 0.0108 * rand(5640, 1)` | 5600–5639 | 40 of 40 |
| F37B1 | 41467_2017_1587_MOESM4_ESM.xlsx [myoinositol H2 (t)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `3.288 + 0.019 * np.random.random_sample(5480)` | `rng('default')`, then `3.288 + 0.019 * rand(5480, 1)` | 5440–5479 | 40 of 40 |
| F38B1 | 41467_2017_1587_MOESM4_ESM.xlsx [myoinositol H4,6 (dd)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `3.5434 + 0.0142 * np.random.random_sample(5240)` | `rng('default')`, then `3.5434 + 0.0142 * rand(5240, 1)` | 5200–5239 | 40 of 40 |
| F39B1 | 41467_2017_1587_MOESM4_ESM.xlsx [propylene glycol H5 (d)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `1.1452 + 0.0048 * np.random.random_sample(5800)` | `rng('default')`, then `1.1452 + 0.0048 * rand(5800, 1)` | 5760–5799 | 40 of 40 |
| F40B1 | 41467_2017_1587_MOESM4_ESM.xlsx [succinate H4,5 (s)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `2.4071 + 0.0129 * np.random.random_sample(5960)` | `rng('default')`, then `2.4071 + 0.0129 * rand(5960, 1)` | 5920–5959 | 40 of 40 |
| F41B1 | 41467_2017_1587_MOESM4_ESM.xlsx [tartrate H4,6 (s)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `4.339 + 0.026 * np.random.random_sample(280)` | `rng('default')`, then `4.339 + 0.026 * rand(280, 1)` | 240–279 | 40 of 40 |
| F42B1 | 41467_2017_1587_MOESM4_ESM.xlsx [taurine H5 (t)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `3.2665 + 0.0075 * np.random.random_sample(6280)` | `rng('default')`, then `3.2665 + 0.0075 * rand(6280, 1)` | 6240–6279 | 40 of 40 |
| F43B1 | 41467_2017_1587_MOESM4_ESM.xlsx [taurine H6 (t)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `3.422 + 0.0208 * np.random.random_sample(6440)` | `rng('default')`, then `3.422 + 0.0208 * rand(6440, 1)` | 6400–6439 | 40 of 40 |
| F44B1 | 41467_2017_1587_MOESM4_ESM.xlsx [trans-aconitate H5 (s)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `6.587 + 0.0321 * np.random.random_sample(80)` | `rng('default')`, then `6.587 + 0.0321 * rand(80, 1)` | 40–79 | 40 of 40 |
| F45B1 | 41467_2017_1587_MOESM4_ESM.xlsx [trigonelline H1 (s)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `9.12 + 0.0106 * np.random.random_sample(6840)` | `rng('default')`, then `9.12 + 0.0106 * rand(6840, 1)` | 6800–6839 | 40 of 40 |
| F46B1 | 41467_2017_1587_MOESM4_ESM.xlsx [trigonelline H9 (s)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `4.4413 + 0.0107 * np.random.random_sample(6680)` | `rng('default')`, then `4.4413 + 0.0107 * rand(6680, 1)` | 6640–6679 | 40 of 40 |
| F47B1 | 41467_2017_1587_MOESM4_ESM.xlsx [trimethylamine-N-oxide H1,3,4 s], column 'Observed chemical shift value (δobs | `np.random.seed(5489)`, then `3.2692 + 0.0098 * np.random.random_sample(6120)` | `rng('default')`, then `3.2692 + 0.0098 * rand(6120, 1)` | 6080–6119 | 40 of 40 |
| F48B1 | 41467_2017_1587_MOESM5_ESM.xlsx [3-hydroxybutyrate H3 (d)], column 'Observed chemical shift value (δobs) (ppm) | `np.random.seed(5489)`, then `1.208 + -0.0039 * np.random.random_sample(360)` | `rng('default')`, then `1.208 + -0.0039 * rand(360, 1)` | 240–359 | 120 of 120 |
| F49B1 | 41467_2017_1587_MOESM5_ESM.xlsx [3-hydroxybutyrate H4a (m)], column 'Observed chemical shift value (δobs) (ppm | `np.random.seed(5489)`, then `2.312 + 0.006 * np.random.random_sample(600)` | `rng('default')`, then `2.312 + 0.006 * rand(600, 1)` | 480–599 | 120 of 120 |
| F50B1 | 41467_2017_1587_MOESM5_ESM.xlsx [D-glucose H11 (dd)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `3.9055 + 0.0045 * np.random.random_sample(2040)` | `rng('default')`, then `3.9055 + 0.0045 * rand(2040, 1)` | 1920–2039 | 120 of 120 |
| F51B1 | 41467_2017_1587_MOESM5_ESM.xlsx [D-glucose part of H4 (t)], column 'Observed chemical shift value (δobs) (ppm) | `np.random.seed(5489)`, then `3.5055 + 0.0065 * np.random.random_sample(2280)` | `rng('default')`, then `3.5055 + 0.0065 * rand(2280, 1)` | 2160–2279 | 120 of 120 |
| F52B1 | 41467_2017_1587_MOESM5_ESM.xlsx [L-aspartate H6 (dd)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `2.8148 + 0.0072 * np.random.random_sample(120)` | `rng('default')`, then `2.8148 + 0.0072 * rand(120, 1)` | 0–119 | 120 of 120 |
| F53B1 | 41467_2017_1587_MOESM5_ESM.xlsx [L-glutamine H7a (m) ], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `2.4401 + 0.0069 * np.random.random_sample(2400)` | `rng('default')`, then `2.4401 + 0.0069 * rand(2400, 1)` | 2280–2399 | 120 of 120 |
| F54B1 | 41467_2017_1587_MOESM5_ESM.xlsx [N,N-dimethylglycine H4 (s)], column 'Observed chemical shift value (δobs) (pp | `np.random.seed(5489)`, then `3.7264 + 0.0058 * np.random.random_sample(1320)` | `rng('default')`, then `3.7264 + 0.0058 * rand(1320, 1)` | 1200–1319 | 120 of 120 |
| F55B1 | 41467_2017_1587_MOESM5_ESM.xlsx [N,N-dimethylglycine H6,7 (s)], column 'Observed chemical shift value (δobs) ( | `np.random.seed(5489)`, then `2.931 + 0.0055 * np.random.random_sample(1080)` | `rng('default')`, then `2.931 + 0.0055 * rand(1080, 1)` | 960–1079 | 120 of 120 |
| F56B1 | 41467_2017_1587_MOESM5_ESM.xlsx [acetone H3,4 (s)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `2.2374 + 0.005 * np.random.random_sample(840)` | `rng('default')`, then `2.2374 + 0.005 * rand(840, 1)` | 720–839 | 120 of 120 |
| F57B1 | 41467_2017_1587_MOESM5_ESM.xlsx [betaine H3 (s)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `3.9053 + 0.0034 * np.random.random_sample(360)` | `rng('default')`, then `3.9053 + 0.0034 * rand(360, 1)` | 240–359 | 120 of 120 |
| F58B1 | 41467_2017_1587_MOESM5_ESM.xlsx [creatine H4 (s)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `3.934 + 0.0067 * np.random.random_sample(720)` | `rng('default')`, then `3.934 + 0.0067 * rand(720, 1)` | 600–719 | 120 of 120 |
| F59B1 | 41467_2017_1587_MOESM5_ESM.xlsx [creatine H6 (s)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `3.0393 + 0.0037 * np.random.random_sample(960)` | `rng('default')`, then `3.0393 + 0.0037 * rand(960, 1)` | 840–959 | 120 of 120 |
| F60B1 | 41467_2017_1587_MOESM5_ESM.xlsx [erythritol part of H5 (m)], column 'Observed chemical shift value (δobs) (ppm | `np.random.seed(5489)`, then `3.6924 + 0.0094 * np.random.random_sample(1320)` | `rng('default')`, then `3.6924 + 0.0094 * rand(1320, 1)` | 1200–1319 | 120 of 120 |
| F61B1 | 41467_2017_1587_MOESM5_ESM.xlsx [ethanol H3 (t)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `1.189 + 0.0032 * np.random.random_sample(1680)` | `rng('default')`, then `1.189 + 0.0032 * rand(1680, 1)` | 1560–1679 | 120 of 120 |
| F62B1 | 41467_2017_1587_MOESM5_ESM.xlsx [ethanolamine H2 (t)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `3.8337 + 0.0071 * np.random.random_sample(1560)` | `rng('default')`, then `3.8337 + 0.0071 * rand(1560, 1)` | 1440–1559 | 120 of 120 |
| F63B1 | 41467_2017_1587_MOESM5_ESM.xlsx [formate H2 (s)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `8.4616 + 0.0102 * np.random.random_sample(1800)` | `rng('default')`, then `8.4616 + 0.0102 * rand(1800, 1)` | 1680–1799 | 120 of 120 |
| F64B1 | 41467_2017_1587_MOESM5_ESM.xlsx [propylene glycol H5 (d)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `1.1485 + 0.0019 * np.random.random_sample(120)` | `rng('default')`, then `1.1485 + 0.0019 * rand(120, 1)` | 0–119 | 120 of 120 |
| F65B1 | 41467_2017_1587_MOESM5_ESM.xlsx [sarcosine H6 (s)], column 'Observed chemical shift value (δobs) (ppm)' | `np.random.seed(5489)`, then `2.744 + 0.008 * np.random.random_sample(2040)` | `rng('default')`, then `2.744 + 0.008 * rand(2040, 1)` | 1920–2039 | 120 of 120 |
| F66B1 | 41467_2017_1587_MOESM6_ESM.xlsx [L-alanine H6 (d)], column 'Predicted chemical shift value (δpred) (ppm)' | `np.random.seed(5489)`, then `1.4841 + 0.0079 * np.random.random_sample(1255)` | `rng('default')`, then `1.4841 + 0.0079 * rand(1255, 1)` | 910–1254 | 345 of 345 |
| F67B1 | 41467_2017_1587_MOESM6_ESM.xlsx [dimethylamine H2,3 (s)], column 'Predicted chemical shift value (δpred) (ppm) | `np.random.seed(5489)`, then `2.722 + 0.0154 * np.random.random_sample(4916)` | `rng('default')`, then `2.722 + 0.0154 * rand(4916, 1)` | 4520–4915 | 396 of 396 |
| F68B1 | 41467_2017_1587_MOESM6_ESM.xlsx [formate H2 (s)], column 'Predicted chemical shift value (δpred) (ppm)' | `np.random.seed(5489)`, then `8.4588 + 0.0117 * np.random.random_sample(6705)` | `rng('default')`, then `8.4588 + 0.0117 * rand(6705, 1)` | 6359–6704 | 346 of 346 |
| F69B1 | 41467_2017_1587_MOESM6_ESM.xlsx [hippurate H3,5 (m)], column 'Predicted chemical shift value (δpred) (ppm)' | `np.random.seed(5489)`, then `7.5483 + 0.0175 * np.random.random_sample(11666)` | `rng('default')`, then `7.5483 + 0.0175 * rand(11666, 1)` | 11245–11665 | 421 of 421 |
| F70B1 | 41467_2017_1587_MOESM6_ESM.xlsx [hippurate H6,2 (m)], column 'Predicted chemical shift value (δpred) (ppm)' | `np.random.seed(5489)`, then `7.6345 + 0.019 * np.random.random_sample(13303)` | `rng('default')`, then `7.6345 + 0.019 * rand(13303, 1)` | 12882–13302 | 421 of 421 |

- **Stream positions** are 0-based draws after seeding. A block starting at position *k* takes
  the values that follow the first *k* draws; the code draws through the block's last position
  and keeps the block's slice (see `replay.py`).
- **Consecutive blocks.** Blocks under one seed whose positions follow on from each other are
  consistent with one run of the generator drawing them in order.
- **MATLAB.** `rng(seed); rand` gives the same stream as NumPy's `RandomState(seed).random_sample`;
  `rng('default')` is seed 5489. `replay.m` runs in MATLAB and in GNU Octave (Octave loads the
  MT19937 state file).
<!-- rngdetect-kit:end -->

## Files

| file | contents |
|---|---|
| `replay.py` | regenerates the cells with NumPy, writes `compare.csv` and `summary_by_block.csv`, exits non-zero on any mismatch |
| `generate.m` | the complete generating program in MATLAB: one seed, one `rand(13303, 1)`, one line per block column (runs in MATLAB; in Octave replace the `rng('default')` line by the `rand('state', ...)` line of `replay.m`) |
| `replay.m`, `mt19937_seed5489_state.txt` | the same in MATLAB / GNU Octave (the state file is for Octave) |
| `checks.py`, `checks_output.txt` | consistency checks without a generator, and their output |
| `recipes.csv` | the recipes: one row per reproduced block column |
| `summary_by_block.csv` | the recipes in readable form, with the largest difference per block |
| `compare.csv` | published, generated and difference for each of the 16,218 cells |
| `supplementary_values.csv`, `sheets.csv` | transcription of columns B–E of every sheet of Data 2, 3 and 4, and the sheet names and headers |
| `unexplained_blocks.csv` | 15-digit blocks without a recipe |
| `transcribe.py`, `find_recipes.py` | build the two transcription files from `sources/` (needs openpyxl) and the recipes from them |
| `rngdetect_replay_kit/` | the `rngdetect` replay kit: `published_values.csv` (each matched value with its sheet and cell), `replay.py`, `replay.m` (MATLAB/Octave), and the `compare.csv` they write |

## Run

```
pip install -r requirements.txt
python replay.py
python checks.py
octave --no-gui --quiet replay.m
cd rngdetect_replay_kit && python replay.py && octave --no-gui --quiet replay.m
```

**Funding stated** (Acknowledgements). "This work was partly supported by the European Commission funded H2020 projects, PhenoMeNal (654241) and PROPAG-AGEING (634821)."
