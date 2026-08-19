/* Adapted from FinalProject-AdhoraMadhuri.sas ("Model 3"): a multiple
   regression of log-transformed poor-mental-health days on both predictors
   used in the source analysis (Insecurity2 and Discrim2) together. Source
   reads the SHAPE survey export via PROC IMPORT from a hardcoded cloud-IDE
   path; this bundle substitutes a small synthetic sample with the same
   columns so the PROC REG logic runs unmodified. */
data SHAPEMH;
  input Insecurity2 Discrim2 MHdays @@;
  datalines;
0 0 1   0 0 0   1 0 2   1 0 3   2 0 3   2 0 5   3 0 4   3 0 6   4 0 6   4 0 5
5 1 9   5 1 10  6 1 11  6 1 12  7 1 13  7 1 14  8 1 15  8 1 16  9 1 17  9 1 18
;
run;

data SHAPEMH2;
  set SHAPEMH;
  log_MHDays = log(MHDays + 1);
run;

proc reg data=SHAPEMH2;
  model log_MHDays = Insecurity2 Discrim2;
  output out=residuals_log p=residuals;
run;
quit;
