/* Adapted from FinalProject-AdhoraMadhuri.sas ("Model 2"): a simple linear
   regression of poor-mental-health days (MHdays) on a basic-needs
   insecurity score (Insecurity2), then the same regression on a
   log-transformed outcome, matching the source script's approach. Source
   reads the SHAPE survey export via PROC IMPORT from a hardcoded cloud-IDE
   path; this bundle substitutes a small synthetic sample with the same two
   columns so the PROC CORR / PROC REG logic runs unmodified. */
data SHAPEMH;
  input Insecurity2 MHdays @@;
  datalines;
0 1   0 0   1 2   1 3   2 3   2 5   3 4   3 6   4 6   4 9
5 7   5 10  6 9   6 12  7 11  7 14  8 13  8 16  9 15  9 18
;
run;

proc corr data=SHAPEMH;
  var Insecurity2 MHdays;
run;

proc reg data=SHAPEMH;
  model MHdays = Insecurity2;
  title 'Linear Regression: MHdays ~ Insecurity2';
run;
quit;

data SHAPEMH2;
  set SHAPEMH;
  log_MHDays = log(MHDays + 1);
run;

proc reg data=SHAPEMH2;
  model log_MHDays = Insecurity2;
  output out=residuals_log p=residuals;
run;
quit;

proc corr data=SHAPEMH2;
  var Insecurity2 log_MHDays;
run;
