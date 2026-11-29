/* #7 Convert S_MRACE_6986 to numeric.*/

%macro transform_dataset(dsname);

    data &dsname;
        set &dsname;
        /* Create a new numeric variable from the character variable */
        S_MRACE_6986_num = input(S_MRACE_6986, 1.);
        /* Drop the original character variable */
        drop S_MRACE_6986;
        /* Rename the new numeric variable back to the original variable name */
        rename S_MRACE_6986_num = S_MRACE_6986;
    run;

%mend;

%transform_dataset(on.Ncube_Birth_StudyVars_1982);
%transform_dataset(on.Ncube_Birth_StudyVars_1988);
%transform_dataset(on.Ncube_Birth_StudyVars_1989);
%transform_dataset(on.Ncube_Birth_StudyVars_1990);
%transform_dataset(on.Ncube_Birth_StudyVars_1992);
%transform_dataset(on.Ncube_Birth_StudyVars_1993);
%transform_dataset(on.Ncube_Birth_StudyVars_1998);
%transform_dataset(on.Ncube_Birth_StudyVars_2001);
%transform_dataset(on.Ncube_Birth_StudyVars_2004);
%transform_dataset(on.Ncube_Birth_StudyVars_2005);
%transform_dataset(on.Ncube_Birth_StudyVars_2006);
%transform_dataset(on.Ncube_Birth_StudyVars_2007);
%transform_dataset(on.Ncube_Birth_StudyVars_2008);
%transform_dataset(on.Ncube_Birth_StudyVars_2009);
%transform_dataset(on.Ncube_Birth_StudyVars_2010);

/* #8  convert B_INFANT_SEX to numeric.*/

%macro transform_variables_two;
  %let datasets = 	Ncube_Birth_StudyVars_2012 
					Ncube_Birth_StudyVars_2013
					Ncube_Birth_StudyVars_2014
					Ncube_Birth_StudyVars_2015
					Ncube_Birth_StudyVars_2016
					Ncube_Birth_StudyVars_2017
					Ncube_Birth_StudyVars_2018
					Ncube_Birth_StudyVars_2019;

  %do i = 1 %to %sysfunc(countw(&datasets));
    %let ds = %scan(&datasets, &i);
    
    DATA on.&ds;
        SET on.&ds;
        IF B_INFANT_SEX = 'M' THEN B_INFANT_SEX_num = 1;
        ELSE IF B_INFANT_SEX = 'F' THEN B_INFANT_SEX_num = 2;
        ELSE IF B_INFANT_SEX = 'U' THEN B_INFANT_SEX_num = 3;
        ELSE IF B_INFANT_SEX = '9' THEN B_INFANT_SEX_num = 9;
        ELSE B_INFANT_SEX_num = .; /* Handle other cases as needed */
        
        DROP B_INFANT_SEX;
        RENAME B_INFANT_SEX_num = B_INFANT_SEX;
    RUN;
  %end;
%mend;
%transform_variables_two;
