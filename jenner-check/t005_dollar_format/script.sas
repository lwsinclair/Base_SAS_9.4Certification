/* From BASE_SAS_Practise_Set6.sas Q3/Q4 — DOLLAR informat + format,
 * computed salary using base + overtime, and sum() across columns
 * (handles missing values). */
data Accounting;
    input EmployeeID $ Base OTHours Rate;
    Emp_sal = Base + (OTHours * Rate);
    format Emp_sal Base dollar10.;
    datalines;
ID0001 6300 4 40
ID0002 4500 8 35
ID0003 8800 5 45
ID0004 8900 4 60
ID0005 5600 3 55
ID0006 6000 9 45
ID0007 7600 2 35
;
run;

proc print data=Accounting;
    title "Computed employee salary (Base + OTHours x Rate)";
run;

proc means data=Accounting n mean min max sum;
    var Emp_sal Base OTHours Rate;
    title "Salary statistics across the team";
run;

/* Weekly totals with missing values — sum() of ... ignores missing */
data Sales;
    input StoreID $ Mon Tue Wed Thr Fri;
    total_sales = sum(of Mon, Tue, Wed, Thr, Fri);
    datalines;
STR001 890  750  760  950  1150
STR002 650  450  520  760  970
STR003 1420 1250 1300 1425 1890
STR004 830  .    710  810  1040
STR005 760  550  780  980  1230
STR006 430  530  560  .    970
STR007 1010 980  .    890  1230
;
run;

proc print data=Sales;
    title "Weekly sales totals — sum() handles missing daily values";
run;
