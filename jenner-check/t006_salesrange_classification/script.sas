/* Adapted from Project_Practise_Ques.sas — Project 1.
 *
 * Original reads SASHELP.SHOES (not present in Jenner's library set).
 * The logic exercised is unchanged: classify rows into three sales
 * tiers via IF/ELSE-IF on a numeric column, then summarise with
 * PROC FREQ and PROC MEANS CLASS=.
 *
 * Sample data substituted with inline DATALINES that mirrors the
 * shoe-store product layout: Product (char) + Sales (numeric). */
data shoes_sample;
    length Product $ 14;
    input Product $ Sales;
    datalines;
Sneaker        75000
Sandal         98000
Boot          150000
Slipper       180000
Sport_Shoe    220000
Slipper        90000
Boot          250000
Sandal        135000
Boot          175000
Sneaker       125000
Sport_Shoe    310000
Slipper        55000
Sandal        165000
Boot          185000
Sneaker       195000
;
run;

data work.salesrange;
    set shoes_sample;
    length salescat $ 10;
    if sales lt 100000 and sales ne . then salescat = 'class_A';
    else if sales le 200000             then salescat = 'class_AA';
    else if sales gt 200000             then salescat = 'class_AAA';
run;

proc print data=work.salesrange;
    title "Salesrange classification (substituted inline data)";
run;

proc freq data=work.salesrange;
    tables salescat;
    title "How many rows per salescat tier?";
run;

proc means data=work.salesrange n mean min max;
    var sales;
    class salescat;
    title "Sales statistics by tier (mean per CLASS group)";
run;
