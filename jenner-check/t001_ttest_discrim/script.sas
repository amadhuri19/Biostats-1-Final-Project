/* Adapted from FinalProject-AdhoraMadhuri.sas ("Model 1"): tests whether
   self-reported poor mental health days (MHdays) differ by healthcare
   discrimination status (Discrim2). Source script reads the SHAPE survey
   export via PROC IMPORT from a hardcoded cloud-IDE path; this bundle
   substitutes a small synthetic sample with the same two columns so the
   PROC MEANS / PROC TTEST logic below runs unmodified. */
data SHAPEMH;
  input Discrim2 MHdays @@;
  datalines;
0 2   0 0   0 5   0 1   0 3   0 0   0 8   0 4   0 2   0 6   0 1   0 0
1 10  1 7   1 12  1 6   1 15  1 9   1 5   1 11  1 8   1 14  1 6   1 9
;
run;

proc means data=SHAPEMH n mean median std Q1 Q3;
  var MHdays;
  class Discrim2;
run;

proc ttest data=SHAPEMH;
  class Discrim2;
  var MHdays;
  title 'Confidence Interval for Difference in Means or Medians';
run;
