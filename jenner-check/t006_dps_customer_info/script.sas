/* Adapted from "TXT IMPORTED.sas" (dps_customer_info block, lines 244-265 of the original).
   The original reads a pipe-delimited extract via a hardcoded production INFILE path
   (/usr/sasmeta/Lev1/SASApp/DEPOSE_FIC_TEXTE/SHAREDATA/SIGNANDGO/output_sql_table_info/).
   Here INFILE is swapped for inline DATALINES of fabricated sample rows so the block is
   self-contained; every INFORMAT/INPUT column (80 fields), in original order and width,
   is reproduced verbatim from OneyOperationSupport/TXT-IMPORTED. All row values below are
   synthetic placeholders (MockCustomerN / MOCKIDxxxxxxxxxxxx / example.test emails) -
   no real customer data of any kind is used. */

data work.dps_customer_info;
infile datalines dlm = "|";
informat APPLYCODE $ 16. AGE  8. BUSIRENTAL  8. CHANGEHOMENUM $ 16. CHANGEWORKNUM $ 16. CHILDRENNUM  8. COMADDRESS $ 160.
COMCITY $ 16. COMCURRLENGTH  8. COMDISTRICT $ 50. COMPROV $ 50. COMROAD $ 50. COMTYPE  8. COMZIP  6. COMPANYNAME $ 160.
CREDITCARDNUM  8. CREDITNUM  8. CURRADDRESS $ 160. CURRCITY $ 32. CURRDISTRICT $ 32. CURRISSAMEREG  8. CURRLENGTH  8.
CURRPROV $ 32. CURRROAD $ 32. CURRYEAR  8. CURRZIP  6. CUSTNO $ 16. DEPARTMENT $ 16. EDULEVEL  8. EMAIL $ 32.
EXPIRYDATE $ 32. EXTPHONE  8. FIXEDPHONE  $ 12. FMADD  $ 160. FMINCOME  10. FMNAME $ 16. FMPHONE $ 11. FMRELASHIP  8.
FULLNAME $ 16. GENDER  8. HASCREDITCARD  8. HOMEPHONE  $ 12. HOUSERENTAL  10. HOUSESTATUS  8. IDISSUED $ 160.
IDNO $ 18. IDTYPE  8. IDVERSION  8. INDUSTRY  8. ISMONTHEND  8. ISREADCARD  8. ISRENT  8. ISSTAFF  8. MAILISSAMECURR  8.
MARITALSTATUS  8. MEMBERNO  8. MOBILE  $ 11. MONTHLYEXPENSE  10. MONTHLYINCOME  10. OCNAME $ 16. OCPHONE $ 11. OCRELASHIP  8.
OTHERINCOME  10. PHONEREGNAME $ 16. POSITION  8. READDRESS $ 160. RECITY $ 160. REDISTRICT $ 160. REPROV $ 160.
REROAD $ 160. REZIP  6. SALARYDATE  8. SPOUSEMOBILE $ 11. SPOUSENAME $ 16. SSISTUNO  8. UPDATEDATE $ 16. WORKSTATUS  8.
WORKINGEXPI  8. ID $ 16. SESAMESCORE $ 16.;
input APPLYCODE AGE BUSIRENTAL CHANGEHOMENUM CHANGEWORKNUM CHILDRENNUM COMADDRESS COMCITY COMCURRLENGTH COMDISTRICT
COMPROV COMROAD COMTYPE COMZIP COMPANYNAME CREDITCARDNUM CREDITNUM CURRADDRESS CURRCITY CURRDISTRICT CURRISSAMEREG
CURRLENGTH CURRPROV CURRROAD CURRYEAR CURRZIP CUSTNO DEPARTMENT EDULEVEL EMAIL EXPIRYDATE EXTPHONE FIXEDPHONE
FMADD FMINCOME FMNAME FMPHONE FMRELASHIP FULLNAME GENDER HASCREDITCARD HOMEPHONE HOUSERENTAL HOUSESTATUS
IDISSUED IDNO IDTYPE IDVERSION INDUSTRY ISMONTHEND ISREADCARD ISRENT ISSTAFF MAILISSAMECURR MARITALSTATUS
MEMBERNO MOBILE MONTHLYEXPENSE MONTHLYINCOME OCNAME OCPHONE OCRELASHIP OTHERINCOME PHONEREGNAME POSITION
READDRESS RECITY REDISTRICT REPROV REROAD REZIP SALARYDATE SPOUSEMOBILE SPOUSENAME SSISTUNO UPDATEDATE WORKSTATUS
WORKINGEXPI ID SESAMESCORE;
datalines;
AP00000001|1|1|0|0|1|Sample Work Address 1 Test District|Sample City B|1|Sample District|Sample Prov B|Sample Road|1|1|Sample Employer 1|1|1|Sample Current Address 1 Test District|Sample City B|Sample District|1|1|Sample Prov B|Sample Road|1|1|CUST00000001|Sample Dept|1|mock.customer1@example.test|20300101|1|0210000001|Sample Family Address 1 Test District|3300|MockRelative1|13900000001|1|MockCustomer1|1|1|0210000001|1|1|Sample Issuing Authority|MOCKID000000000001|1|1|1|1|1|1|1|1|1|1|13800000001|2100|5500|MockContact1|13700000001|1|0|MockRegName1|1|Sample Registered Address 1 Test District|Sample City B|Sample District|Sample Prov B|Sample Road|1|1|13600000001|MockSpouse1|1|20260115|1|1|CI000001|610
AP00000002|2|2|0|0|2|Sample Work Address 2 Test District|Sample City C|2|Sample District|Sample Prov A|Sample Road|2|2|Sample Employer 2|2|2|Sample Current Address 2 Test District|Sample City C|Sample District|2|2|Sample Prov A|Sample Road|2|2|CUST00000002|Sample Dept|2|mock.customer2@example.test|20300101|2|0210000002|Sample Family Address 2 Test District|3600|MockRelative2|13900000002|2|MockCustomer2|0|2|0210000002|2|2|Sample Issuing Authority|MOCKID000000000002|2|2|2|2|2|2|2|2|2|2|13800000002|2200|6000|MockContact2|13700000002|2|0|MockRegName2|2|Sample Registered Address 2 Test District|Sample City C|Sample District|Sample Prov A|Sample Road|2|2|13600000002|MockSpouse2|2|20260115|2|2|CI000002|620
AP00000003|3|3|0|0|3|Sample Work Address 3 Test District|Sample City A|3|Sample District|Sample Prov B|Sample Road|3|3|Sample Employer 3|3|3|Sample Current Address 3 Test District|Sample City A|Sample District|3|3|Sample Prov B|Sample Road|3|3|CUST00000003|Sample Dept|3|mock.customer3@example.test|20300101|3|0210000003|Sample Family Address 3 Test District|3900|MockRelative3|13900000003|3|MockCustomer3|1|3|0210000003|3|3|Sample Issuing Authority|MOCKID000000000003|3|3|3|3|3|3|3|3|3|3|13800000003|2300|6500|MockContact3|13700000003|3|0|MockRegName3|3|Sample Registered Address 3 Test District|Sample City A|Sample District|Sample Prov B|Sample Road|3|3|13600000003|MockSpouse3|3|20260115|3|3|CI000003|630
AP00000004|4|4|0|0|4|Sample Work Address 4 Test District|Sample City B|4|Sample District|Sample Prov A|Sample Road|4|4|Sample Employer 4|4|4|Sample Current Address 4 Test District|Sample City B|Sample District|4|4|Sample Prov A|Sample Road|4|4|CUST00000004|Sample Dept|4|mock.customer4@example.test|20300101|4|0210000004|Sample Family Address 4 Test District|4200|MockRelative4|13900000004|4|MockCustomer4|0|4|0210000004|4|4|Sample Issuing Authority|MOCKID000000000004|4|4|4|4|4|4|4|4|4|4|13800000004|2400|7000|MockContact4|13700000004|4|0|MockRegName4|4|Sample Registered Address 4 Test District|Sample City B|Sample District|Sample Prov A|Sample Road|4|4|13600000004|MockSpouse4|4|20260115|4|4|CI000004|640
AP00000005|5|5|0|0|5|Sample Work Address 5 Test District|Sample City C|5|Sample District|Sample Prov B|Sample Road|5|5|Sample Employer 5|5|5|Sample Current Address 5 Test District|Sample City C|Sample District|5|5|Sample Prov B|Sample Road|5|5|CUST00000005|Sample Dept|5|mock.customer5@example.test|20300101|5|0210000005|Sample Family Address 5 Test District|4500|MockRelative5|13900000005|5|MockCustomer5|1|5|0210000005|5|5|Sample Issuing Authority|MOCKID000000000005|5|5|5|5|5|5|5|5|5|5|13800000005|2500|7500|MockContact5|13700000005|5|0|MockRegName5|5|Sample Registered Address 5 Test District|Sample City C|Sample District|Sample Prov B|Sample Road|5|5|13600000005|MockSpouse5|5|20260115|5|5|CI000005|650
AP00000006|0|0|0|0|0|Sample Work Address 6 Test District|Sample City A|0|Sample District|Sample Prov A|Sample Road|0|0|Sample Employer 6|0|0|Sample Current Address 6 Test District|Sample City A|Sample District|0|0|Sample Prov A|Sample Road|0|0|CUST00000006|Sample Dept|0|mock.customer6@example.test|20300101|0|0210000006|Sample Family Address 6 Test District|4800|MockRelative6|13900000006|0|MockCustomer6|0|0|0210000006|0|0|Sample Issuing Authority|MOCKID000000000006|0|0|0|0|0|0|0|0|0|0|13800000006|2600|8000|MockContact6|13700000006|0|0|MockRegName6|0|Sample Registered Address 6 Test District|Sample City A|Sample District|Sample Prov A|Sample Road|0|0|13600000006|MockSpouse6|0|20260115|0|0|CI000006|660
AP00000007|1|1|0|0|1|Sample Work Address 7 Test District|Sample City B|1|Sample District|Sample Prov B|Sample Road|1|1|Sample Employer 7|1|1|Sample Current Address 7 Test District|Sample City B|Sample District|1|1|Sample Prov B|Sample Road|1|1|CUST00000007|Sample Dept|1|mock.customer7@example.test|20300101|1|0210000007|Sample Family Address 7 Test District|5100|MockRelative7|13900000007|1|MockCustomer7|1|1|0210000007|1|1|Sample Issuing Authority|MOCKID000000000007|1|1|1|1|1|1|1|1|1|1|13800000007|2700|8500|MockContact7|13700000007|1|0|MockRegName7|1|Sample Registered Address 7 Test District|Sample City B|Sample District|Sample Prov B|Sample Road|1|1|13600000007|MockSpouse7|1|20260115|1|1|CI000007|670
AP00000008|2|2|0|0|2|Sample Work Address 8 Test District|Sample City C|2|Sample District|Sample Prov A|Sample Road|2|2|Sample Employer 8|2|2|Sample Current Address 8 Test District|Sample City C|Sample District|2|2|Sample Prov A|Sample Road|2|2|CUST00000008|Sample Dept|2|mock.customer8@example.test|20300101|2|0210000008|Sample Family Address 8 Test District|5400|MockRelative8|13900000008|2|MockCustomer8|0|2|0210000008|2|2|Sample Issuing Authority|MOCKID000000000008|2|2|2|2|2|2|2|2|2|2|13800000008|2800|9000|MockContact8|13700000008|2|0|MockRegName8|2|Sample Registered Address 8 Test District|Sample City C|Sample District|Sample Prov A|Sample Road|2|2|13600000008|MockSpouse8|2|20260115|2|2|CI000008|680
AP00000009|3|3|0|0|3|Sample Work Address 9 Test District|Sample City A|3|Sample District|Sample Prov B|Sample Road|3|3|Sample Employer 9|3|3|Sample Current Address 9 Test District|Sample City A|Sample District|3|3|Sample Prov B|Sample Road|3|3|CUST00000009|Sample Dept|3|mock.customer9@example.test|20300101|3|0210000009|Sample Family Address 9 Test District|5700|MockRelative9|13900000009|3|MockCustomer9|1|3|0210000009|3|3|Sample Issuing Authority|MOCKID000000000009|3|3|3|3|3|3|3|3|3|3|13800000009|2900|9500|MockContact9|13700000009|3|0|MockRegName9|3|Sample Registered Address 9 Test District|Sample City A|Sample District|Sample Prov B|Sample Road|3|3|13600000009|MockSpouse9|3|20260115|3|3|CI000009|690
AP00000010|4|4|0|0|4|Sample Work Address 10 Test District|Sample City B|4|Sample District|Sample Prov A|Sample Road|4|4|Sample Employer 10|4|4|Sample Current Address 10 Test District|Sample City B|Sample District|4|4|Sample Prov A|Sample Road|4|4|CUST00000010|Sample Dept|4|mock.customer10@example.test|20300101|4|0210000010|Sample Family Address 10 Test District|6000|MockRelative10|13900000010|4|MockCustomer10|0|4|0210000010|4|4|Sample Issuing Authority|MOCKID000000000010|4|4|4|4|4|4|4|4|4|4|13800000010|3000|10000|MockContact10|13700000010|4|0|MockRegName10|4|Sample Registered Address 10 Test District|Sample City B|Sample District|Sample Prov A|Sample Road|4|4|13600000010|MockSpouse10|4|20260115|4|4|CI000010|700
;
run;

proc print data=work.dps_customer_info(obs=5) noobs;
  var CUSTNO FULLNAME AGE GENDER MONTHLYINCOME COMCITY;
run;

proc means data=work.dps_customer_info n mean min max;
  var AGE MONTHLYINCOME FMINCOME MONTHLYEXPENSE;
run;
