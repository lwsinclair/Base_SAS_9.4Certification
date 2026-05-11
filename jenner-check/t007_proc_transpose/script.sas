/* From BASE_SAS_Practise_Set10.sas Q1 — flight prices reshaped
 * from long form (one row per airline per route) to wide form
 * (one row per route, one column per airline) via PROC TRANSPOSE. */
data Flight;
    infile datalines dsd;
    input From : $30. To : $30. Airline : $30. Price;
    datalines;
Toronto,New York,Air_Canada,600
Toronto,New York,American_Airline,400
Toronto,New York,Virgin_Airline,700
Toronto,Calgary,Air_Canada,550
Toronto,Calgary,American_Airline,750
Toronto,Calgary,Air_Transat,600
Toronto,Hong Kong,Air_Canada,1950
Toronto,Hong Kong,Cathay_Pacific,1850
Toronto,Hong Kong,Hainan_Airline,1600
;
run;

proc print data=Flight;
    title "Flight prices (long form: one row per airline per route)";
run;

proc sort data=Flight out=flight_sort;
    by From To;
run;

proc transpose data=flight_sort out=flight_wide;
    id Airline;
    var Price;
    by From To;
run;

proc print data=flight_wide;
    title "Wide form via PROC TRANSPOSE: one column per airline";
run;
