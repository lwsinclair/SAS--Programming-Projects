/*****************************************************************************
* Name: Pranav Bhagat
* Assignment:  Lab 13 (sample data inlined for standalone execution)
*****************************************************************************/

/* inline sample matching the babies.txt schema used in the original lab */
data babies;
    input bwt gestation parity age height weight smoke;
    datalines;
120 284 0 27 62 100 0
113 282 0 33 64 135 0
128 279 0 28 64  77 0
123 999 0 36 69 148 0
108 282 0 23 67 125 1
136 286 0 25 62  93 0
138 244 0 33 62 178 0
132 245 0 20 65 140 0
120 289 0 25 62 125 1
143 299 0 30 66 136 0
140 351 0 27 68 120 0
144 282 0 32 64 124 0
141 279 0 23 63 128 0
110 281 0 36 66 166 1
128 276 0 30 62 110 0
130 293 0 25 62 113 0
125 288 0 32 68 116 1
117 297 0 23 62 121 0
119 279 0 27 62 125 1
122 281 0 29 62 108 0
;
run;

/*---------------------------------------------------------------------------
Question 3: summary statistics by smoking status
---------------------------------------------------------------------------*/
proc means data=babies n mean std;
    class smoke;
    var bwt;
    output out=summarystats;
run;

proc print data=summarystats; run;

proc transpose data=summarystats out=summarystats2;
by smoke;
var bwt;
id _stat_;
where smoke ne .;
run;

proc print data=summarystats2; run;

proc format;
value smk  0="Non-smoking mothers"
           1="Smoking mothers";
run;

data summarystats3;
    set summarystats2;
    format smoke smk. mean 5.1 std 5.1;
    drop _name_;
run;

proc print data=summarystats3; run;

/*---------------------------------------------------------------------------
Question 4: linear regression of birth weight
---------------------------------------------------------------------------*/
proc reg data=babies;
    model bwt = gestation parity age height weight smoke;
    output out=reg_results predicted=yhat residual=resid;
run;

proc sort data=reg_results; by resid; run;

proc print data=reg_results (obs=10);
title "Baby birth weight regression results (first 10 by residual)";
run;
