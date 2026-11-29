/* cap input rows for the captured run */
options obs=100;

/* Stand-in for the author's yearly birth files: character race code (and sex code from 2012 on), same column names. */
libname on '.';

%macro mock_year(yr, racechar, sexchar);
  data on.Ncube_Birth_StudyVars_&yr;
    length year 8;
    %if &racechar %then %do; length S_MRACE_6986 $1; %end;
    %if &sexchar %then %do; length B_INFANT_SEX $1; %end;
    year = &yr;
    do k = 1 to 6;
      %if &racechar %then %do; S_MRACE_6986 = put(mod(k, 4) + 1, 1.); %end;
      %if &sexchar %then %do; B_INFANT_SEX = scan('M F U 9 M F', k, ' '); %end;
      output;
    end;
    drop k;
  run;
%mend;

%macro mock_all;
  %let ry = 1982 1988 1989 1990 1992 1993 1998 2001 2004 2005 2006 2007 2008 2009 2010;
  %do i = 1 %to 15; %mock_year(%scan(&ry, &i), 1, 0); %end;
  %do y = 2012 %to 2019; %mock_year(&y, 0, 1); %end;
%mend;
%mock_all;
