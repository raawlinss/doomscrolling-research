* Open from the package root or set that directory with CD first.
SET PRINTBACK=OFF DECIMAL=DOT.
GET DATA /TYPE=TXT /FILE='data/experiment_scores.csv'
    /ENCODING='UTF8' /ARRANGEMENT=DELIMITED /DELCASE=LINE
    /DELIMITERS=',' /QUALIFIER='"' /FIRSTCASE=2 /IMPORTCASE=ALL
    /VARIABLES=study F1.0 arm F1.0 positive F12.8 negative F12.8 optimism F12.8.
DATASET NAME Experiment.
VARIABLE LABELS positive 'Positive affect' negative 'Negative affect' optimism 'State optimism'.
VALUE LABELS study 1 'Twitter' 2 'YouTube' /arm 1 'Kindness' 2 'News' 4 'Control'.
FORMATS positive negative optimism (F9.4).
SORT CASES BY study.
SPLIT FILE LAYERED BY study.

OMS /SELECT TABLES /EXCEPTIF SUBTYPES=['Notes']
    /DESTINATION FORMAT=HTML OUTFILE='results/spss_tables.html' /TAG='results'.
ONEWAY positive negative optimism BY arm
    /STATISTICS DESCRIPTIVES HOMOGENEITY WELCH
    /MISSING ANALYSIS
    /POSTHOC=BONFERRONI ALPHA(.05).
T-TEST GROUPS=arm(2 4) /VARIABLES=positive negative optimism
    /MISSING=ANALYSIS /CRITERIA=CI(.95).
T-TEST GROUPS=arm(1 4) /VARIABLES=positive negative optimism
    /MISSING=ANALYSIS /CRITERIA=CI(.95).
OMSEND TAG='results'.
SPLIT FILE OFF.

* Export a compact copy of IBM SPSS group summaries for the R audit.
AGGREGATE /OUTFILE=* /BREAK=study arm
    /n_positive=N(positive) /mean_positive=MEAN(positive) /sd_positive=SD(positive)
    /n_negative=N(negative) /mean_negative=MEAN(negative) /sd_negative=SD(negative)
    /n_optimism=N(optimism) /mean_optimism=MEAN(optimism) /sd_optimism=SD(optimism).
FORMATS n_positive n_negative n_optimism (F6.0)
    mean_positive sd_positive mean_negative sd_negative mean_optimism sd_optimism (F14.10).
SAVE TRANSLATE OUTFILE='results/spss_group_summary.csv'
    /TYPE=CSV /REPLACE /FIELDNAMES /CELLS=VALUES.
