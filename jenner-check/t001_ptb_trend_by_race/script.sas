/* #9  Transfroming race categories in year 1975 - 2010 */

%macro transform_datasets_race;
  %let datasets = 	Ncube_Birth_StudyVars_1975
                    Ncube_Birth_StudyVars_1976
					Ncube_Birth_StudyVars_1977
					Ncube_Birth_StudyVars_1978
					Ncube_Birth_StudyVars_1979

					Ncube_Birth_StudyVars_1980
					Ncube_Birth_StudyVars_1981
					Ncube_Birth_StudyVars_1982
					Ncube_Birth_StudyVars_1984
					Ncube_Birth_StudyVars_1985
					Ncube_Birth_StudyVars_1986
					Ncube_Birth_StudyVars_1987
					Ncube_Birth_StudyVars_1988
					Ncube_Birth_StudyVars_1989

					Ncube_Birth_StudyVars_1990
					Ncube_Birth_StudyVars_1991
					Ncube_Birth_StudyVars_1992
					Ncube_Birth_StudyVars_1993
					Ncube_Birth_StudyVars_1994
					Ncube_Birth_StudyVars_1995
					Ncube_Birth_StudyVars_1996
					Ncube_Birth_StudyVars_1997
					Ncube_Birth_StudyVars_1998
					Ncube_Birth_StudyVars_1999

					Ncube_Birth_StudyVars_2000
					Ncube_Birth_StudyVars_2001
					Ncube_Birth_StudyVars_2002
					Ncube_Birth_StudyVars_2003
					Ncube_Birth_StudyVars_2004
					Ncube_Birth_StudyVars_2005
					Ncube_Birth_StudyVars_2006
					Ncube_Birth_StudyVars_2007
					Ncube_Birth_StudyVars_2008
					Ncube_Birth_StudyVars_2009

					Ncube_Birth_StudyVars_2010;

  %do i = 1 %to %sysfunc(countw(&datasets));
    %let ds = %scan(&datasets, &i);

    data on.&ds;
        set on.&ds;

        /* Reassign the values for the race variable */
        if S_MRACE_6986 in (4, 5, 6, 8) then S_MRACE_6986 = 4;
		if S_MRACE_6986 = 7 then S_MRACE_6986 = 9;
    run;
  %end;
%mend;

%transform_datasets_race;

/* #10  Transforming race categories in year 2011 */

data on.Ncube_Birth_StudyVars_2011;
    set on.Ncube_Birth_StudyVars_2011;

    /* Reassign values for MRACEGROUP */
    if MRACEGROUP = "Hispanic" then MRACEGROUP_NUM = 0;
    else if MRACEGROUP = "White NH" then MRACEGROUP_NUM = 1;
    else if MRACEGROUP = "Black NH" then MRACEGROUP_NUM = 2;
    else if MRACEGROUP = "Aindian" then MRACEGROUP_NUM = 3;
    else if MRACEGROUP = "Asian/PI NH" then MRACEGROUP_NUM = 4;
    else if MRACEGROUP in ("Other NH", "Unknown") then MRACEGROUP_NUM = 9;

    /* Drop the original variable and rename the new one */
    drop MRACEGROUP;
    rename MRACEGROUP_NUM = S_MRACE_6986;
run;

/* #11  Transforming race categories 2012-2019 */

%macro transform_race(year_start=, year_end=);

%do year = &year_start %to &year_end;

    data on.Ncube_Birth_StudyVars_&year.;
        set on.Ncube_Birth_StudyVars_&year.;

        /* Reassign values for MRACEGROUP */
        if MRACEGROUP = "Hispanic" then MRACEGROUP_NUM = 0;
        else if MRACEGROUP = "White NH" then MRACEGROUP_NUM = 1;
        else if MRACEGROUP = "Black NH" then MRACEGROUP_NUM = 2;
        else if MRACEGROUP = "Aindian" then MRACEGROUP_NUM = 3;
        else if MRACEGROUP = "Asian/PI NH" then MRACEGROUP_NUM = 4;
        else if MRACEGROUP in ("Other NH", "Unknown") then MRACEGROUP_NUM = 9;

        /* Drop the original variable and rename the new one */
        drop MRACEGROUP;
        rename MRACEGROUP_NUM = S_MRACE_6986;
    run;

%end;

%mend transform_race;

%transform_race(year_start=2012, year_end=2019);

/* #12  renaming  gestational age variable in the year 2011 */
data on.Ncube_Birth_StudyVars_2011;
    set on.Ncube_Birth_StudyVars_2011 (rename=(ACALCGESTAGE=S_INFANT_GEST_CALC));
run;


/* #13  Set Merger: Vertical merger */

data on.C_merged; 
set 	on.Ncube_Birth_StudyVars_1975
		on.Ncube_Birth_StudyVars_1976
		on.Ncube_Birth_StudyVars_1977
		on.Ncube_Birth_StudyVars_1978
		on.Ncube_Birth_StudyVars_1979

		on.Ncube_Birth_StudyVars_1980
		on.Ncube_Birth_StudyVars_1981
		on.Ncube_Birth_StudyVars_1982
		on.Ncube_Birth_StudyVars_1984
		on.Ncube_Birth_StudyVars_1985
		on.Ncube_Birth_StudyVars_1986
		on.Ncube_Birth_StudyVars_1987
		on.Ncube_Birth_StudyVars_1988
		on.Ncube_Birth_StudyVars_1989

		on.Ncube_Birth_StudyVars_1990
		on.Ncube_Birth_StudyVars_1991
		on.Ncube_Birth_StudyVars_1992
		on.Ncube_Birth_StudyVars_1993
		on.Ncube_Birth_StudyVars_1994
		on.Ncube_Birth_StudyVars_1995
		on.Ncube_Birth_StudyVars_1996
		on.Ncube_Birth_StudyVars_1997
		on.Ncube_Birth_StudyVars_1998
		on.Ncube_Birth_StudyVars_1999

		on.Ncube_Birth_StudyVars_2000
		on.Ncube_Birth_StudyVars_2001
		on.Ncube_Birth_StudyVars_2002
		on.Ncube_Birth_StudyVars_2003
		on.Ncube_Birth_StudyVars_2004
		on.Ncube_Birth_StudyVars_2005
		on.Ncube_Birth_StudyVars_2006
		on.Ncube_Birth_StudyVars_2007
		on.Ncube_Birth_StudyVars_2008
		on.Ncube_Birth_StudyVars_2009

		on.Ncube_Birth_StudyVars_2010
		on.Ncube_Birth_StudyVars_2011
		on.Ncube_Birth_StudyVars_2012
		on.Ncube_Birth_StudyVars_2013
		on.Ncube_Birth_StudyVars_2014
		on.Ncube_Birth_StudyVars_2015
		on.Ncube_Birth_StudyVars_2016
		on.Ncube_Birth_StudyVars_2017
		on.Ncube_Birth_StudyVars_2018
		on.Ncube_Birth_StudyVars_2019;
run;	


/* #14  creating PTB variable */


	* Create a temporary copy to manipulate; 
data on.C_M_manipulate; 
	set on.C_merged;
run;

	* Create new columns in the dataset;
data on.C_M_manipulate; 
set on.C_M_manipulate;

	*Create PTB variable as categorical; 
if S_INFANT_GEST_CALC < '36' & S_INFANT_GEST_CALC > '20' then PTB = "Yes";
else if S_INFANT_GEST_CALC >= '36' & S_INFANT_GEST_CALC < '43' then PTB = "No";
else PTB = .; 

*Create PTB variable as numeric; 
if PTB = "Yes" then ptb_num = 1;
else if PTB = "No" then ptb_num = 0;
else ptb_num = .; 
run;

/* #15  trends analysis */

	/* Aggregate the Data: Calculating the percentage of preterm births (ptb_num=1) for each race and year.*/

proc sql;
    create table aggregated as
    select 
        year,
        S_MRACE_6986 as race,
        sum(ptb_num) as num_preterm,
        count(ptb_num) as total_births,
        (sum(ptb_num)/count(ptb_num))*100 as percent_preterm
    from on.C_M_manipulate
    group by year, S_MRACE_6986;
quit;

/* rename the race values .*/
proc format;
    value racefmt
        0 = 'Hispanic'
        1 = 'White'
        2 = 'Black'
        4 = 'Asian/Pacific'
        9 = 'Unknown';
run;
data aggregated_2;
    set aggregated;
    format race racefmt.;
run;
