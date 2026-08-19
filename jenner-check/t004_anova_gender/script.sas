/* Adapted from FinalProject-AdhoraMadhuri.sas ("Project 1" demographic
   section): tests whether the basic-needs insecurity score (Insecurity2)
   differs across the Gender3 groups used in the source analysis, with a
   Tukey post-hoc comparison. Source reads the SHAPE survey export via
   PROC IMPORT from a hardcoded cloud-IDE path; this bundle substitutes a
   small synthetic sample with the same two columns so the PROC MEANS /
   PROC ANOVA logic runs unmodified. */
data SHAPEMH;
  input Gender3 $ Insecurity2 @@;
  datalines;
Man 2      Man 3      Man 1      Man 4      Man 2      Man 3
Woman 3    Woman 4    Woman 2    Woman 5    Woman 3    Woman 4
Nonbinary 6   Nonbinary 7   Nonbinary 5   Nonbinary 8   Nonbinary 6   Nonbinary 7
;
run;

proc means data=SHAPEMH;
  class Gender3;
  var Insecurity2;
  output out=GenderSummary n=n Mean=Mean Std=SD;
run;

proc anova data=SHAPEMH;
  class Gender3;
  model Insecurity2 = Gender3;
  means Gender3 / tukey;
run;
quit;
