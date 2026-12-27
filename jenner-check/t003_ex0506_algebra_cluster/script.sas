/* Analyzes the data in Example 5.6 of Sampling: Design and Analysis, 2nd ed.
   by S. Lohr. Copyright 2008 by Sharon Lohr */

options ls=78 nocenter nodate;
data algebra;
   infile datalines delimiter= ',';
   input class Mi score;
   sampwt = 187/12;
datalines;
23,20,57
23,20,90
23,20,56
23,20,57
23,20,46
23,20,55
23,20,62
23,20,66
23,20,78
23,20,76
23,20,57
23,20,84
23,20,27
23,20,70
23,20,49
23,20,82
23,20,52
23,20,82
23,20,59
23,20,25
37,26,57
37,26,34
37,26,68
37,26,99
37,26,24
37,26,83
37,26,40
37,26,98
37,26,90
37,26,50
37,26,60
37,26,64
37,26,58
37,26,100
37,26,68
37,26,52
37,26,77
37,26,69
37,26,64
37,26,64
37,26,73
37,26,46
37,26,44
37,26,95
37,26,28
37,26,65
38,24,41
38,24,66
38,24,79
38,24,24
38,24,77
38,24,60
38,24,37
38,24,26
38,24,74
38,24,58
38,24,65
38,24,76
38,24,92
38,24,59
38,24,51
38,24,87
38,24,45
38,24,40
38,24,51
38,24,100
38,24,46
38,24,68
38,24,40
38,24,40
39,34,54
39,34,84
39,34,51
39,34,75
39,34,34
39,34,53
39,34,46
39,34,53
39,34,82
39,34,58
39,34,63
39,34,64
39,34,49
39,34,34
39,34,54
39,34,62
39,34,78
39,34,55
39,34,54
39,34,89
;
run;

proc surveymeans data=algebra total = 187 nobs mean sum clm clsum df; 
   cluster class;
   var score;
   weight sampwt;
   ods output Statistics=myout;
run;

proc print data=myout;
run;

proc glm data = algebra;
   class class;
   model score = class;
   means class;
run;
