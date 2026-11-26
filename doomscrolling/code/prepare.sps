* Reconstruct the analysis set from the two public OSF .sav files.
* Run with the package root as the working directory.
SET PRINTBACK=OFF DECIMAL=DOT.

DEFINE !prepare (file=!TOKENS(1) /site=!TOKENS(1) /kind=!TOKENS(1)
    /news=!TOKENS(1) /amusement=!TOKENS(1)).
GET FILE=!file.
FILTER OFF.
WEIGHT OFF.
SPLIT FILE OFF.

* The source scripts count a missing attention-check item as a pass.
RECODE SOM_8 (3=1) (MISSING=1) (ELSE=0) INTO check1.
RECODE WAS_4 (5=1) (MISSING=1) (ELSE=0) INTO check2.
RECODE NSC_10 (5=1) (MISSING=1) (ELSE=0) INTO check3.
RECODE IAS_5 (3=1) (MISSING=1) (ELSE=0) INTO check4.
RECODE PSA_B_3 (7=1) (MISSING=1) (ELSE=0) INTO check5.
COMPUTE checks_passed=SUM(check1,check2,check3,check4,check5).
RECODE age (MISSING=1) (0 THRU 17=0) (ELSE=1) INTO age_eligible.
COMPUTE consent_total=Consent_1+Consent_2+Consent_3+Consent_4+Consent_5+Consent_6.

COMPUTE arm=$SYSMIS.
IF RANGE(!kind,0,1000000) arm=1.
IF RANGE(!news,0,1000000) arm=2.
IF RANGE(!amusement,0,1000000) arm=3.
IF condition='no-treatment' arm=4.

!IF (!site !EQ 1) !THEN
COMPUTE study_eligible=1.
!ELSE
COMPUTE study_eligible=(PastStudy=1).
!IFEND

COMPUTE study=!site.
COMPUTE positive=MEAN(SPANE_Positive,SPANE_Pleasant,SPANE_Happy,
    SPANE_Joyful,SPANE_Good,SPANE_Contented).
COMPUTE negative=MEAN(SPANE_Bad,SPANE_Unpleasant,SPANE_Afraid,
    SPANE_Negative,SPANE_Angry,SPANE_Sad).
COMPUTE optimism=MEAN(SOM_1,SOM_2,SOM_3,SOM_4,SOM_5,SOM_6,SOM_7).
SELECT IF age_eligible=1 AND consent_total=6 AND checks_passed>=3
    AND Progress>95 AND study_eligible=1 AND ANY(arm,1,2,4)
    AND NVALID(positive,negative,optimism)>0.
FORMATS study arm (F1.0) positive negative optimism (F12.8).
VALUE LABELS study 1 'Twitter' 2 'YouTube' /arm 1 'Kindness' 2 'News' 4 'Control'.
!ENDDEFINE.

!prepare file='data/raw/twitter.sav' site=1 kind=KindTimer_First_Click
    news=CovidTimer_First_Click amusement=AmusementTimer_First_Click.
DATASET NAME Twitter.
MATCH FILES /FILE=* /KEEP=study arm positive negative optimism.
EXECUTE.

!prepare file='data/raw/youtube.sav' site=2 kind=Q52_First_Click
    news=Q53_First_Click amusement=Q54_First_Click.
DATASET NAME YouTube.
MATCH FILES /FILE=* /KEEP=study arm positive negative optimism.
EXECUTE.

ADD FILES /FILE=Twitter /FILE=YouTube.
SORT CASES BY study arm.
SAVE TRANSLATE OUTFILE='data/experiment_scores.csv'
    /TYPE=CSV /REPLACE /FIELDNAMES /CELLS=VALUES.
