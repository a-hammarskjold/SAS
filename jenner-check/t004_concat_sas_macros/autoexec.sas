/* cap input rows for the captured run */
options obs=100;

/* sample monthly data sets standing in for the course's SASDat library */
options dlcreatedir;
libname sasdat "%sysfunc(pathname(work))/sasdat";
%macro mk(name, base);
  data sasdat.&name;
    City='Wilmington'; Department='Parks'; Personnel=&base; Equipment=&base/2; output;
    City='Raleigh'; Department='Fire'; Personnel=&base*2; Equipment=&base; output;
  run;
%mend;
%mk(january,100)
%mk(february,110)
%mk(march,120)
%mk(april,130)
%mk(may,140)
%mk(june,150)
