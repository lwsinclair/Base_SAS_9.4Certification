/* From BASE_SAS_Practise_Set7.sas Q1 — extract numeric exam result
 * from text using INDEXC + SUBSTR. */
data MathExam;
    infile datalines dsd;
    input Comment $40.;
    datalines;
Mary's exam result is 89
Jonathan's exam result is 77
Ann's exam result is 97
Christopher's exam result is 68
Peter's exam result is 90
Jeev's exam result is 55
Tina's exam result is 86
Porter's exam result is 91
MaryAnn's exam result is 69
Tim's exam result is 72
;
run;

data math;
    set MathExam;
    Ind = indexc(Comment, "1234567890");
    Result = substr(Comment, Ind);
run;

proc print data=math;
    title "Extracted exam result via INDEXC + SUBSTR";
run;
