/* cap input rows for the captured run */
options obs=100;

/* sample stand-in for the course library's real_estate table */
libname sasprg "%sysfunc(pathname(work))";
data sasprg.real_estate;
  call streaminit(7);
  do i=1 to 60;
    sq_ft = round(900 + rand('uniform')*2100);
    pool = (rand('uniform') > 0.7);
    price = round(sq_ft*95 + pool*8000 + rand('normal')*20000);
    u = (price-80000)/200000 + rand('normal')*0.25;
    qual = 1 + (u > 0.35) + (u > 0.6);
    output;
  end;
  drop i u;
run;
