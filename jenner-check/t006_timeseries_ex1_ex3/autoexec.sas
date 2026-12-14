/* cap input rows for the captured run */
options obs=100;

/* simulated monthly sales series standing in for the course's TS library */
options dlcreatedir;
libname ts "%sysfunc(pathname(work))/ts";
%macro mkts(n);
  data ts.ex&n;
    call streaminit(&n*11);
    format time monyy7.;
    array ee{4} _temporary_ (0 0 0 0);
    d1=0; d2=0; level=3000;
    do t=1 to 96;
      time = intnx('month','01JAN2014'd,t-1);
      e = rand('normal',0,4);
      d = 1 + 0.5*(d1-1) - 0.3*(d2-1) + e + 0.6*ee{1} + 0.5*ee{2} + 0.4*ee{3} + 0.5*ee{4};
      level = level + d;
      sales = level + 8*sin(2*constant('pi')*t/12);
      d2=d1; d1=d; ee{4}=ee{3}; ee{3}=ee{2}; ee{2}=ee{1}; ee{1}=e;
      output;
    end;
    keep time sales;
  run;
%mend;
%mkts(1)
%mkts(3)
