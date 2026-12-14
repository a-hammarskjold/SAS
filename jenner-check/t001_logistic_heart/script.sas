/*Exercise 3*/
proc logistic data=sashelp.heart;
	class sex ;
	model bp_status = AgeAtStart Weight Sex / link=alogit;
	ods select ResponseProfile ParameterEstimates OddsRatios;
run;
