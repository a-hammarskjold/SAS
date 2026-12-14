/*Exercise 5*/
data real_estate;
	set sasprg.real_estate;
	price = price/1000;
run;

proc logistic data=real_estate;
	model qual = price sq_ft pool / link=alogit;
	ods select ResponseProfile ParameterEstimates OddsRatios;
run;

