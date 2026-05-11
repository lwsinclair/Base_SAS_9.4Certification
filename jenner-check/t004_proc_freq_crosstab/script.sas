/* From BASE_SAS_Practise_Set6.sas Q1 — demographic table built from
 * DATALINES, then PROC FREQ to summarise Race x Gender. */
data Demo;
    length ID $6 Race $9 Gender $6;
    input ID $ Race $ Gender $ Age;
    datalines;
APP001 Black     Male   30
APP002 Caucasian Female 25
APP003 Asian     Male   24
APP004 Black     Female 32
APP005 Caucasian Female 26
APP006 Asian     Female 28
APP007 Black     Male   35
APP008 Caucasian Male   41
APP009 Asian     Male   22
APP010 Black     Female 29
;
run;

proc print data=Demo;
    title "Applicant demographics (raw)";
run;

proc freq data=Demo;
    tables Race Gender Race*Gender;
    title "Frequency tables and Race x Gender crosstab";
run;
