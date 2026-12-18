/* cap input rows for the captured run */
options obs=100;

/* mock insurance_t_bin (90 rows) standing in for the course dataset */
libname lrhw1 '.';
/* mock insurance_t_bin (90 rows): binary flags, small ordinal bins, and the INS target */
data lrhw1.insurance_t_bin;
	do i = 1 to 90;
		dda = (mod(i,5) ne 0);
		cashbk = (mod(i,17)=0) + 2*(i in (30,60));
		dirdep = (mod(i,4)=0);
		nsf = (mod(i,9)=0);
		sav = (mod(i,3)=0);
		atm = (mod(i,2)=0);
		ira = (mod(i,12)=0);
		mm = (mod(i,11)=0);
		mmcred = mm*(1+mod(i,3)) + 5*(i=88);
		mtg = (mod(i,13)=0);
		cc = (mod(i,3)=1);
		if mod(i,10)=0 then cc = .;
		ccpurc = cc*mod(i,4);
		if cc = . then ccpurc = .;
		branch = byte(65 + mod(i,5));
		res = substr('RSU',1+mod(i,3),1);
		ddabal_bin = 1 + mod(i,4);
		acctage_bin = 1 + mod(i*3,4);
		checks_bin = 1 + mod(i*5,4);
		savbal_bin = 1 + mod(i*7,4);
		ins = (mod(i,3)=0 and dda=1) or (mod(i,7)=0) or (mod(i,10)=0 and ddabal_bin>2);
		if cashbk = 2 or mmcred = 5 then ins = 0;
		output;
	end;
	drop i;
run;
