/* Adapted from Project_OO.sas (DamilolaOwolabi/DS-6371-Project) */
/* Original read trainData from a hardcoded PROC IMPORT of train.csv; here a
   25-row sample of the same columns (taken from this repo's own train.csv)
   is inlined via DATALINES, then we run the same simple linear regression
   (SalePrice ~ GrLivArea) plus the outlier-removal step (dropping two
   observations by _n_) exactly as the original does, scaled to this
   bundle's row count. */

data trainData;
	input Id GrLivArea SalePrice OverallQual FullBath;
	datalines;
1 1710 208500 7 2
2 1262 181500 6 2
3 1786 223500 7 2
4 1717 140000 7 1
5 2198 250000 8 2
6 1362 143000 5 1
7 1694 307000 8 2
8 2090 200000 7 2
9 1774 129900 7 2
10 1077 118000 5 1
11 1040 129500 5 1
12 2324 345000 9 3
13 912 144000 5 1
14 1494 279500 7 2
15 1253 157000 6 1
16 854 132000 7 1
17 1004 149000 6 1
18 1296 90000 4 2
19 1114 159000 5 1
20 1339 139000 5 1
21 2376 325300 8 3
22 1108 139400 7 1
23 1795 230000 8 2
24 1060 129900 5 1
25 1060 154000 5 1
;
run;

*Creating the Simple Linear Regression;
proc reg data = trainData;
model SalePrice = GrLivArea;
run;

*Getting the labelled cooks data and leverages;
proc reg data=trainData plots(only label) =(CooksD RStudentByLeverage);
   model SalePrice = GrLivArea; /* can also use INFLUENCE option */
run;

data NewtrainData;
set trainData;
if _n_ = 12 then delete;
if _n_ = 3 then delete;
run;

proc print data = NewtrainData;
run;

proc reg data = NewtrainData;
model SalePrice = GrLivArea;
run;
