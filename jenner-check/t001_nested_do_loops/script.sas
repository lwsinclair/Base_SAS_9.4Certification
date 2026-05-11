/* From BASE_SAS_Practise_Set1.sas Q1 — nested DO loops counting iterations.
 * For a duration of 5 years, each year comprising 12 months,
 * the output will consist of 12 * 5 = 60 observations. */
data work.sales;
    do year = 1 to 5;
        do month = 1 to 12;
            x + 1;
            output;
        end;
    end;
run;

proc print data=work.sales(obs=8);
    title "First 8 rows — nested DO loop counter";
run;

proc means data=work.sales n max sum;
    var x;
    title "Total iterations (should be 60)";
run;
