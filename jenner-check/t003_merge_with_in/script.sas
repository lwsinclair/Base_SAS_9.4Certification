/* From BASE_SAS_Practise_Set2.sas Q4 — MERGE with IN= flags + BY,
 * exclusive-OR style filtering.
 * Result: students in Profile but not Exam, plus students in Exam but not Profile. */
data Profile;
    input Student $ Gender $ Grade;
    datalines;
SID0001 M 7
SID0004 F 7
SID0002 F 7
SID0003 M 8
SID0007 M 6
SID0008 M 6
;
run;

data Exam;
    input Student $ Result;
    datalines;
SID0009 70
SID0001 78
SID0004 99
SID0002 90
SID0003 81
SID0007 67
;
run;

proc sort data=Profile; by Student; run;
proc sort data=Exam;    by Student; run;

data profile_exam;
    merge Profile(in=P) Exam(in=E);
    by Student;
    if (P and not E) or (E and not P);
run;

proc print data=profile_exam;
    title "Students in only one of Profile/Exam (XOR via IN= flags)";
run;
