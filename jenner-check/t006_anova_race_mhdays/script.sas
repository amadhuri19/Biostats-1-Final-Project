/* Adapted from FinalProject-AdhoraMadhuri.sas (demographics-vs-outcome
   section): tests whether poor-mental-health days (MHdays) differ across
   the race/ethnicity groups (EthRace5_2022) used in the source analysis,
   with a Tukey post-hoc comparison. Source reads the SHAPE survey export
   via PROC IMPORT from a hardcoded cloud-IDE path; this bundle
   substitutes a small synthetic sample with the same two columns so the
   PROC MEANS / PROC ANOVA logic runs unmodified. */
data SHAPEMH;
  input EthRace5_2022 $ MHdays @@;
  datalines;
White 3      White 2      White 4      White 1      White 3      White 2
Black 6      Black 7      Black 5      Black 8      Black 6      Black 7
NativeAm 9   NativeAm 10  NativeAm 8   NativeAm 11  NativeAm 9   NativeAm 10
;
run;

proc means data=SHAPEMH;
  class EthRace5_2022;
  var MHdays;
  output out=RaceSummary n=n Mean=Mean Std=SD;
run;

proc anova data=SHAPEMH;
  class EthRace5_2022;
  model MHdays = EthRace5_2022;
  means EthRace5_2022 / tukey;
run;
quit;
