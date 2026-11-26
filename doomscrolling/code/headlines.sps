* Analyze the paired click-through rates produced by prepare-headlines.R.
SET PRINTBACK=OFF DECIMAL=DOT.
GET DATA /TYPE=TXT /FILE='data/headline_trial_pairs.csv'
    /ENCODING='UTF8' /ARRANGEMENT=DELIMITED /DELCASE=LINE
    /DELIMITERS=',' /QUALIFIER='"' /FIRSTCASE=2 /IMPORTCASE=ALL
    /VARIABLES=analysis F1.0 test_id A24 comparable_strata F7.0
    zero_ctr F20.14 negative_ctr F20.14.
DATASET NAME HeadlinePairs.
VALUE LABELS analysis 1 'Within test' 2 'Within test and image'.
VARIABLE LABELS negative_ctr 'Click-through rate for headlines with negative terms'
    zero_ctr 'Click-through rate for headlines with zero negative terms'.
FORMATS negative_ctr zero_ctr (F10.5).
SORT CASES BY analysis.
SPLIT FILE LAYERED BY analysis.
OMS /SELECT TABLES /EXCEPTIF SUBTYPES=['Notes'] /DESTINATION FORMAT=HTML
    OUTFILE='results/spss_headline_tables.html' /TAG='headlines'.
T-TEST PAIRS=negative_ctr WITH zero_ctr (PAIRED) /CRITERIA=CI(.95).
OMSEND TAG='headlines'.
SPLIT FILE OFF.
