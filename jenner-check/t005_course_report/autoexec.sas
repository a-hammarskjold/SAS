/* cap input rows for the captured run */
options obs=100;

/* sample stand-ins for the course library's courses, schedule and register tables */
options dlcreatedir;
libname sasprg "%sysfunc(pathname(work))/sasprg";
data sasprg.courses;
  length course_code $4 course_title $30;
  input course_number course_code $ course_title & $30. fee;
  datalines;
1 C001  Basic Statistics  650
2 C002  SAS Macro Language  800
3 C003  Data Visualization  720
;
data sasprg.schedule;
  length course_code $4 location $20;
  input course_code $ location & $20. begin_date : date9.;
  datalines;
C001  Wilmington  01MAR2021
C002  Raleigh  15MAR2021
C003  Durham  05APR2021
;
data sasprg.register;
  length student_name $20 paid $1;
  input course_number student_name & $20. paid $;
  datalines;
1 Adams, Pat  Y
1 Brown, Lee  N
1 Clark, Sam  Y
2 Diaz, Ana  Y
2 Evans, Kim  N
3 Ford, Jo  Y
;
