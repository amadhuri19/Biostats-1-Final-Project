/* Adapted from FinalProject-AdhoraMadhuri.sas (demographics-vs-discrimination
   section): chi-square / relative-risk association between the trans-status
   indicator (TransGender) and healthcare discrimination (Discrim2) used in
   the source analysis, plus the same custom PROC FORMAT the script defines
   for that table. Source reads the SHAPE survey export via PROC IMPORT
   from a hardcoded cloud-IDE path; this bundle substitutes a small
   synthetic sample with the same two columns so the PROC FORMAT / PROC
   FREQ logic runs unmodified. */
data SHAPEMH;
  input TransGender Discrim2 @@;
  datalines;
0 0  0 0  0 0  0 0  0 1  0 0  0 0  0 1  0 0  0 0
1 1  1 1  1 0  1 1  1 1  1 0  1 1  1 1  1 1  1 0
;
run;

proc format;
  VALUE trans 0="nottrans" 1="Trans";
run;

proc freq data=SHAPEMH order=formatted;
  FORMAT TransGender trans.;
  TABLE TransGender * Discrim2 / chisq expected relrisk;
run;
