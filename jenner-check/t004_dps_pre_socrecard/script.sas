/* Adapted from "TXT IMPORTED.sas" (dps_pre_socrecard block, lines 236-242 of the original).
   The original reads a pipe-delimited extract via a hardcoded production INFILE path
   (/usr/sasmeta/Lev1/SASApp/DEPOSE_FIC_TEXTE/SHAREDATA/SIGNANDGO/output_sql_table_info/).
   Here INFILE is swapped for inline DATALINES of fabricated sample rows so the block is
   self-contained; every INFORMAT/INPUT column, in original order, type and width
   (note SCORE is declared as a $27. character informat in the source, not numeric,
   and that is preserved here), is reproduced verbatim from OneyOperationSupport/TXT-IMPORTED. */

DATA work.dps_pre_socrecard;
infile datalines dlm = "|";
informat id $32.descisioncategory $7.descisiontext $18.process $1.reasoncode $9.score $27.
scorecardid $4.scorecardindex $1.applycode $16.createtime $23.;
INPUT id descisioncategory descisiontext process reasoncode score
scorecardid scorecardindex applycode createtime ;
datalines;
SC0000001|APPROVE|Sample decision text one|A|R001|685|SCRD|1|AP00000001|20260101090000000
SC0000002|APPROVE|Sample decision text two|A|R001|712|SCRD|1|AP00000002|20260102090000000
SC0000003|REFER  |Sample decision text three|B|R014|598|SCRD|2|AP00000003|20260103090000000
SC0000004|DECLINE|Sample decision text four|C|R022|455|SCRD|1|AP00000004|20260104090000000
SC0000005|APPROVE|Sample decision text five|A|R001|733|SCRD|1|AP00000005|20260105090000000
SC0000006|APPROVE|Sample decision text six|A|R001|701|SCRD|2|AP00000006|20260106090000000
SC0000007|REFER  |Sample decision text seven|B|R014|612|SCRD|1|AP00000007|20260107090000000
SC0000008|DECLINE|Sample decision text eight|C|R022|402|SCRD|1|AP00000008|20260108090000000
SC0000009|APPROVE|Sample decision text nine|A|R001|689|SCRD|2|AP00000009|20260109090000000
SC0000010|APPROVE|Sample decision text ten|A|R001|745|SCRD|1|AP00000010|20260110090000000
;
run;

proc print data=work.dps_pre_socrecard; run;

proc freq data=work.dps_pre_socrecard;
  tables descisioncategory process;
run;
