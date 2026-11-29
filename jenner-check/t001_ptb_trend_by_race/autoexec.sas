/* cap input rows for the captured run */
options obs=100;

/* Stand-in for the author's yearly birth files: a few rows per year, same column names. */
libname on '.';

%macro mock_year(yr);
  data on.Ncube_Birth_StudyVars_&yr;
    length year 8;
    year = &yr;
    do k = 1 to 8;
      %if &yr <= 2010 %then %do;
        S_MRACE_6986 = choosen(mod(k + &yr, 6) + 1, 1, 2, 4, 5, 7, 8);
        S_INFANT_GEST_CALC = 30 + mod(k * 3 + &yr, 13);
      %end;
      %else %do;
        length MRACEGROUP $12;
        MRACEGROUP = choosec(mod(k + &yr, 6) + 1, "Hispanic", "White NH", "Black NH", "Aindian", "Asian/PI NH", "Unknown");
        %if &yr = 2011 %then %do; ACALCGESTAGE = 30 + mod(k * 3 + &yr, 13); %end;
        %else %do; S_INFANT_GEST_CALC = 30 + mod(k * 3 + &yr, 13); %end;
      %end;
      output;
    end;
    drop k;
  run;
%mend;

%macro mock_all;
  %do y = 1975 %to 2019;
    %if &y ne 1983 %then %mock_year(&y);
  %end;
%mend;
%mock_all;
