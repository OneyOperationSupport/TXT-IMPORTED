/* Adapted from "TXT IMPORTED.sas" (dps_goods_content block, lines 228-234 of the original).
   The original reads a pipe-delimited extract via a hardcoded production INFILE path
   (/usr/sasmeta/Lev1/SASApp/DEPOSE_FIC_TEXTE/SHAREDATA/SIGNANDGO/output_sql_table_info/).
   Here INFILE is swapped for inline DATALINES of fabricated sample rows so the block is
   self-contained; every INFORMAT/INPUT column, in original order and width, is reproduced
   verbatim from OneyOperationSupport/TXT-IMPORTED. */

DATA work.dps_goods_content;
infile datalines dlm = "|";
informat id $32. applycode $16. brand $19. gatecode $12. category1st $12.category2nd $15.
category3rd $21.firstpayment 8. isreturn 8.model $31.price 8. defPrice 8.;
INPUT id applycode brand gatecode category1st category2nd category3rd firstpayment isreturn
model price defPrice;
datalines;
G0000001|AP00000001|SampleBrandA|GATE01|Electronics|Mobile Phones|Smartphones|1|0|ModelX100|2999|3199
G0000002|AP00000002|SampleBrandB|GATE02|Electronics|Laptops|Ultrabooks|1|0|ModelY200|5999|6299
G0000003|AP00000003|SampleBrandC|GATE01|Appliances|Kitchen|Refrigerators|1|1|ModelZ300|3499|3699
G0000004|AP00000004|SampleBrandA|GATE03|Electronics|Mobile Phones|Feature Phones|0|0|ModelX101|899|949
G0000005|AP00000005|SampleBrandD|GATE02|Furniture|Living Room|Sofas|1|0|ModelW400|4599|4799
G0000006|AP00000006|SampleBrandB|GATE01|Electronics|Laptops|Gaming|1|0|ModelY201|8999|9299
G0000007|AP00000007|SampleBrandC|GATE03|Appliances|Kitchen|Microwaves|0|0|ModelZ301|799|849
G0000008|AP00000008|SampleBrandA|GATE02|Electronics|Mobile Phones|Smartphones|1|1|ModelX102|3299|3499
G0000009|AP00000009|SampleBrandD|GATE01|Furniture|Bedroom|Mattresses|1|0|ModelW401|2199|2399
G0000010|AP00000010|SampleBrandB|GATE03|Electronics|Laptops|Ultrabooks|1|0|ModelY202|6499|6799
;
run;

proc print data=work.dps_goods_content; run;

proc means data=work.dps_goods_content n mean min max sum;
  class category1st;
  var price defPrice;
run;
