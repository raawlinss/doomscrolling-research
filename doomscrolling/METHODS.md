# Data and methods

The repository supports two entry points. To rerun the estimates and graphics from the supplied analytical datasets, start at [Analyze the supplied files](#analyze-the-supplied-files). To rerun the data preparation, start at [Rebuild from OSF](#rebuild-from-osf).

## Analyze the supplied files

From the folder containing the README, run the following command with R on your path. The scripts use base R. The `assets` and `results` folders are included.

```bash
Rscript code/analyze.R
```

For IBM SPSS Statistics, open a Syntax Editor, enter the path to the folder containing this document, and select **Run → All**. Use forward slashes in the example path on Windows.

```spss
CD 'C:/path/to/doomscrolling'.
INSERT FILE='code/analyze.sps'.
INSERT FILE='code/headlines.sps'.
```

The two SPSS jobs write statistical tables in HTML, which open in a browser. They also print to the SPSS Output Viewer when run from the graphical editor. R uses the compact SPSS group-summary export when present to compare counts, means, and standard deviations. The calculations were run in **R 4.6.2** and **IBM SPSS Statistics 27.0.1**. [R session information](results/r_session_info.txt) · [R and SPSS group-summary audit](results/r_spss_audit.csv) · [SPSS mood tables](results/spss_tables.html) · [SPSS headline tables](results/spss_headline_tables.html)

## Rebuild from OSF

Download the source files before running preparation. In PowerShell, from the package root, the included downloader checks each SHA-256 before assigning the final filename.

```powershell
./code/fetch-data.ps1
```

On another platform, save the public downloads under the names listed below in `data/raw/` and verify the published archive hashes with the platform’s SHA-256 command.

| Local source file | SHA-256 | Download |
| --- | --- | --- |
| `data/raw/twitter.sav` | `639b18c96558332996f75d3dd162c45257b7ba0ee6779c6c6e92284885d3b344` | [OSF Twitter data](https://osf.io/download/2vs6y/) |
| `data/raw/youtube.sav` | `900e51c844f1456d815b7bb973b225321eef4cbd4f97924ce3383258f915745a` | [OSF YouTube data](https://osf.io/download/wn3g7/) |
| `data/raw/upworthy.csv` | `cd614a31bba6da999d3767d93f2bc96c7f6abecbe4f36f98e22dc5cd4349933b` | [OSF Upworthy regression input](https://osf.io/download/fyuqb/) |

Run the SPSS preparation script before `analyze.sps`. Run the R headline preparation script before `headlines.sps` and `analyze.R`.

```spss
CD 'C:/path/to/doomscrolling'.
INSERT FILE='code/prepare.sps'.
```

```bash
Rscript code/prepare-headlines.R
Rscript code/analyze.R
```

### Experiment scores

The SPSS preparation reconstructs the three published arms using the exposure timers and no-treatment condition. It checks the archived consent items, age eligibility, survey progress and attention checks. It applies the archived YouTube rule excluding previous Twitter-study participation, excludes the amusement arm, and exports only rows with at least one observed outcome. The archived Twitter file uses `AmusementTimer_First_Click` where the posted syntax names `CatsTimer_First_Click`. The archived file omits the contact field used for a test-case exclusion in the posted syntax. Excluding the outcome-empty record yields the 299 and 603 cases in the paper. Missing age and attention-check items are handled as in the posted scripts. All 902 retained rows have all three derived scores. [Twitter source syntax](https://osf.io/download/3hpue/) · [YouTube source syntax](https://osf.io/download/smfj3/) · [Published eligibility and outcomes](https://doi.org/10.1371/journal.pone.0257728)

| CSV field | Meaning |
| --- | --- |
| `study` | `1` Twitter or `2` YouTube. |
| `arm` | `1` COVID-related kindness, `2` COVID news, `4` no exposure. |
| `positive` | Mean of the six positive-affect SPANE items available for that row. |
| `negative` | Mean of the six negative-affect SPANE items available for that row. |
| `optimism` | Mean of the seven State Optimism Measure items available for that row. |

Scores retain the 1–5 scale. `MEAN` uses available items and returns a system-missing value when all the specified items are missing. Arm summaries and contrasts use available scores outcome by outcome. The published omnibus F statistics are reproduced to two decimals for both studies. The sampled arms and exposure time differ by study, so the report gives study-specific estimates. [Experiment dataset](data/experiment_scores.csv) · [IBM SPSS preparation](code/prepare.sps) · [R ANOVA table](results/r_anova.csv)

### Upworthy headline tests

One source row is an aggregated headline variant in a randomized test. `clickability_test_id` identifies the test, `eyecatcher_id` identifies the associated image identifier, and `clicks` and `impressions` are counts. `liwc_negemo` is the authors’ supplied headline measure for words classed as negative emotion. The secondary analysis marks a headline as containing negative terms when that measure exceeds zero. It uses the authors’ exported classification and counts. The raw archive contains headline text and other fields that the scripts can omit. [Archive documentation](https://upworthy.natematias.com/about-the-archive) · [Robertson et al. code and data](https://osf.io/uscpf/)

1. Within a test, sum clicks and impressions by negative-word status. Keep tests offering both types of headline. Compute a click rate for each status, weighted by impressions within each test.
2. For a sensitivity check, repeat within each observed test-and-image combination that offers both headline types. Take the arithmetic mean of the eligible image-stratum rates of each type in a test.
3. Compute the paired difference in rates for each test. Average test differences with equal weight for each test and use a paired t interval. The reported uncertainty treats tests as separate units. It leaves dependencies from repeated stories or audiences across tests unmodeled.

| Paired CSV field | Meaning |
| --- | --- |
| `analysis` | `1` compares headlines within a test. `2` additionally requires the same image within a comparison. |
| `test_id` | Test identifier from the authors’ archived regression input. |
| `comparable_strata` | Count of eligible strata contributing to the paired rates. The first specification has one stratum per eligible test. |
| `zero_ctr` | Rate for headlines with zero measured negative terms, in percent. |
| `negative_ctr` | Rate for headlines with at least one measured negative term, in percent. |

Same-image matching controls the recorded image within test, and headline variants can still differ in length, specificity, or wording. This contrast describes headline variants as shown in the original A/B tests. The paper estimates a continuous sentiment measure with a different model and covariates. [R data preparation](code/prepare-headlines.R) · [Headline archive totals](data/headline_archive_totals.csv) · [Paired data](data/headline_trial_pairs.csv) · [Paired R estimates](results/headline_contrasts.csv)

### Survey input

The survey CSV contains four printed values from Satici et al. Study III. It records the outcome name, reported Pearson `r`, reported sample size `n`, and source location. The intervals use the rounded published coefficients and assume `n = 460` for each estimate as reported for Study III. Survey observations remain at the aggregate level. [Satici et al. full article](https://pmc.ncbi.nlm.nih.gov/articles/PMC9580444/) · [Entered values](data/survey_correlations.csv)

## How each reported quantity is calculated

| Quantity | Calculation | Output |
| --- | --- | --- |
| Sample mean and SD | For observed outcomes, `mean = sum(x)/n`. The sample SD is `sqrt(sum((x−mean)^2)/(n−1))`. The 95% mean interval is `mean ± qt(.975, n−1) × SD/sqrt(n)`. | [Group summaries](results/r_group_summary.csv) |
| Omnibus F and eta squared | Fit `aov(score ~ factor(arm))` by study and outcome. `F = (SS_arm / df_arm) / (SS_residual / df_residual)`. `eta² = SS_arm / (SS_arm + SS_residual)`. | [R ANOVA](results/r_anova.csv) |
| Arm contrast | `difference = mean_arm − mean_control`. With `A = var_arm/n_arm` and `B = var_control/n_control`, `SE = sqrt(A+B)` and `df = (A+B)^2 / (A^2/(n_arm−1)+B^2/(n_control−1))`. The interval is `difference ± qt(.975, df) × SE`. The two-sided p value is `2 × pt(−abs(difference/SE), df)`. | [R Welch contrasts](results/welch_contrasts.csv) |
| Hedges’ g | Divide the arm difference by the pooled SD, `sqrt(((n_arm−1)×var_arm + (n_control−1)×var_control)/(n_arm+n_control−2))`. Multiply by `1−3/(4×(n_arm+n_control−2)−1)`. | [R Welch contrasts](results/welch_contrasts.csv) |
| Holm adjustment | Sort the six p values in each study. Multiply in order by `6, 5, …, 1`, take the cumulative maximum, cap at 1, and restore the original order. Implemented with `p.adjust`. The displayed Welch intervals are unadjusted. | [R Welch contrasts](results/welch_contrasts.csv) |
| Headline paired difference | Compute `CTR = 100 × sum(clicks)/sum(impressions)` in each category and stratum. Compute `d_i = negative_ctr_i − zero_ctr_i` for each test. The interval is `mean(d) ± qt(.975, n−1) × sd(d)/sqrt(n)`. | [Headline contrasts](results/headline_contrasts.csv) |
| Survey confidence interval | `z = atanh(r)`, `SE = 1/sqrt(n−3)`, and `CI = tanh(z ± qnorm(.975) × SE)`. These are approximate pointwise intervals for printed correlations. | [Survey intervals](results/survey_intervals.csv) |

[`analyze.R`](code/analyze.R) and the script it calls, [`analyze-headlines.R`](code/analyze-headlines.R), implement these calculations and generate the five PNGs. The photographs have their own attribution in the README. The ranking diagram is a proposed mechanism and contains no estimated coefficients.
