/* cap input rows for the captured run */
options obs=100;

/* sample tab-delimited month files (header row + data) in the working directory */
%macro mkfile(name);
  data _null_;
    file "&name..txt" dlm='09'x;
    put 'City' '09'x 'Department' '09'x 'Personnel' '09'x 'Equipment' '09'x 'Material' '09'x 'Incidental';
    put 'Wilmington' '09'x 'Parks' '09'x '1200' '09'x '300' '09'x '150' '09'x '40';
    put 'Raleigh' '09'x 'Public Works' '09'x '2200' '09'x '900' '09'x '410' '09'x '75';
    put 'Durham' '09'x 'Fire' '09'x '3100' '09'x '1250' '09'x '220' '09'x '90';
  run;
%mend;
%mkfile(Month1)
%mkfile(Month2)
%mkfile(Month3)
%mkfile(month1)
%mkfile(month2)
%mkfile(month3)
