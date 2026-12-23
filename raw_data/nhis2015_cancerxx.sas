*********************************************************************
 OCTOBER 26, 2017 12:19 PM
 
 This is an example of a SAS program that creates a SAS
 file from the 2015 NHIS Public Use CANCERXX.DAT ASCII file
 
 This is stored in CANCERXX.SAS
*********************************************************************;

* USER NOTE: PLACE NEXT STATEMENT IN SUBSEQUENT PROGRAMS;
LIBNAME  NHIS     "C:\NHIS2015";

* USER NOTE: PLACE NEXT STATEMENT IN SUBSEQUENT PROGRAMS
             IF YOU ALLOW PROGRAM TO PERMANENTLY STORE FORMATS;
LIBNAME  LIBRARY  "C:\NHIS2015";

FILENAME ASCIIDAT 'C:\NHIS2015\CANCERXX.dat';

* DEFINE VARIABLE VALUES FOR REPORTS;

*  USE THE STATEMENT "PROC FORMAT LIBRARY=LIBRARY"
     TO PERMANENTLY STORE THE FORMAT DEFINITIONS;

*  USE THE STATEMENT "PROC FORMAT" IF YOU DO NOT WISH
      TO PERMANENTLY STORE THE FORMATS;

PROC FORMAT LIBRARY=LIBRARY;
*PROC FORMAT;

   VALUE $GROUPC
      ' '< - HIGH   = "Range of Values"
   ;
   VALUE GROUPN
      LOW - HIGH   = "Range of Values"
   ;
   VALUE CAP001X
      10                 = "10 Household"
      20                 = "20 Person"
      25                 = "25 Income Imputation"
      30                 = "30 Sample Adult"
      31                 = "31 Sample Adult Cancer"
      38                 = "38 Functioning and Disability"
      40                 = "40 Sample Child"
      60                 = "60 Family"
      63                 = "63 Family Disability Questions"
      65                 = "65 Paradata"
      70                 = "70 Injury/Poisoning Episode"
      75                 = "75 Injury/Poisoning Verbatim"
   ;
   VALUE CAP002X
      .                   = '.'
      OTHER              = "Survey Year"
   ;
   VALUE CAP004X
      1                  = "1 Quarter 1"
      2                  = "2 Quarter 2"
      3                  = "3 Quarter 3"
      4                  = "4 Quarter 4"
   ;
   VALUE CAP005X
      01                 = "01 January"
      02                 = "02 February"
      03                 = "03 March"
      04                 = "04 April"
      05                 = "05 May"
      06                 = "06 June"
      07                 = "07 July"
      08                 = "08 August"
      09                 = "09 September"
      10                 = "10 October"
      11                 = "11 November"
      12                 = "12 December"
   ;
   VALUE CAP012X
      1                  = "1 Northeast"
      2                  = "2 Midwest"
      3                  = "3 South"
      4                  = "4 West"
   ;
   VALUE CAP013X
      0                  = "0 Under 14 years"
      1                  = "1 Married - spouse in household"
      2                  = "2 Married - spouse not in household"
      3                  = "3 Married - spouse in household unknown"
      4                  = "4 Widowed"
      5                  = "5 Divorced"
      6                  = "6 Separated"
      7                  = "7 Never married"
      8                  = "8 Living with partner"
      9                  = "9 Unknown marital status"
   ;
   VALUE CAP014X
      1                  = "1 Only Spanish"
      2                  = "2 Mostly Spanish"
      3                  = "3 Spanish and English about the same"
      4                  = "4 Mostly English"
      5                  = "5 Only English"
      6                  = 
"6 Only other, mostly other, or other and English about the same"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP015X
      000                = "000 Never"
      997                = "997 Refused"
      998                = "998 Not ascertained"
      999                = "999 Don't know"
   ;
   VALUE CAP016X
      0                  = "0 Never"
      1                  = "1 Day"
      2                  = "2 Week"
      3                  = "3 Month"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP017X
      032                = "032 CHEERIOS"
      040                = "040 CHEERIOS, HONEY NUT"
      076                = "076 CORN FLAKES"
      104                = "104 FROSTED FLAKES"
      129                = "129 GRANOLA"
      141                = "141 HONEY BUNCHES OF OAT HONEY ROASTED"
      224                = "224 RAISIN BRAN"
      238                = "238 SHREDDED WHEAT"
      246                = "246 SPECIAL K"
      307                = "307 OATMEAL"
      327                = "327 OTHER"
      997                = "997 Refused"
      998                = "998 Not ascertained"
      999                = "999 Don't know"
   ;
   VALUE CAP018X
      1                  = "1 Yes"
      2                  = "2 No"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP022X
      1                  = "1 Whole or regular milk"
      2                  = "2 2% fat or reduced-fat milk"
      3                  = 
'3 1% fat or low-fat milk (includes 0.5% fat milk or "low-fat" milk not further 
specified)'
      4                  = "4 Fat-free, skim or nonfat milk"
      5                  = "5 Other"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP073X
      97                 = "97 Refused"
      98                 = "98 Not ascertained"
      99                 = "99 Don't know"
   ;
   VALUE CAP078X
      1                  = "1 For OVERALL health"
      2                  = "2 For BONE health"
      3                  = "3 To prevent CANCER"
      4                  = "4 For some other reason"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP079X
      1                  = "1 Yes"
      2                  = "2 No"
      3                  = "3 Unable to walk"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP081X
      997                = "997 Refused"
      998                = "998 Not ascertained"
      999                = "999 Don't know"
   ;
   VALUE CAP082X
      1                  = "1 Minute(s)"
      2                  = "2 Hour(s)"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP087X
      1                  = "1 Every day"
      2                  = "2 Every 2-3 days"
      3                  = "3 About once a week"
      4                  = "4 Less than once a week"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP088X
      1                  = "1 Almost always"
      2                  = "2 Most of the time"
      3                  = "3 Some of the time"
      4                  = "4 A little of the time"
      5                  = "5 Never"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP098X
      1                  = "1 Menthol"
      2                  = "2 Non-menthol"
      3                  = "3 No usual type"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP099X
      95                 = "95 Varied"
      96                 = "96 Never smoked regularly"
      97                 = "97 Refused"
      98                 = "98 Not ascertained"
      99                 = "99 Don't know"
   ;
   VALUE CAP100X
      95                 = "95 95 or more cigarettes"
      97                 = "97 Refused"
      98                 = "98 Not ascertained"
      99                 = "99 Don't know"
   ;
   VALUE CAP121X
      1                  = "1 Every day"
      2                  = "2 Some days"
      3                  = "3 Not at all"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP133X
      01                 = "01 Beech-Nut"
      02                 = "02 Camel Snus"
      03                 = "03 Cope"
      04                 = "04 Copenhagen"
      05                 = "05 General Snus"
      06                 = "06 Grizzly"
      07                 = "07 Husky"
      08                 = "08 Kayak"
      09                 = "09 Kodiak"
      10                 = "10 Levi Garrett"
      11                 = "11 Longhorn"
      12                 = "12 Marlboro Snus"
      13                 = "13 Red Man"
      14                 = "14 Red Man Golden Blend"
      15                 = "15 Red Seal"
      16                 = "16 Skoal"
      17                 = "17 Skoal Snus"
      18                 = "18 Skoal X-tra"
      19                 = "19 Stoker's"
      20                 = "20 Timber Wolf"
      21                 = "21 Other (Specify)"
      97                 = "97 Refused"
      98                 = "98 Not ascertained"
      99                 = "99 Don't know"
   ;
   VALUE CAP135X
      1                  = "1 Mentioned"
      2                  = "2 Not mentioned"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP144X
      01                 = "01 First"
      02                 = "02 Second"
      03                 = "03 Third"
      04                 = "04 Fourth"
      05                 = "05 Fifth"
      06                 = "06 Sixth"
      07                 = "07 Seventh"
      08                 = "08 Eighth"
      09                 = "09 Ninth"
      97                 = "97 Refused"
      98                 = "98 Not ascertained"
      99                 = "99 Don't know"
   ;
   VALUE CAP145X
      1                  = "1 Stayed off rest of pregnancy"
      2                  = "2 Started again"
      3                  = "3 Never started again"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP146X
      01                 = "01 Get a severe sunburn with blisters"
      02                 = "02 Have a moderate sunburn with peeling"
      03                 = "03 Burn mildly with some or no darkening/tanning"
      04                 = "04 Turn darker without sunburn"
      05                 = "05 Nothing would happen to my skin"
      06                 = "06 Do not go out in the sun"
      07                 = "07 Other"
      97                 = "97 Refused"
      98                 = "98 Not ascertained"
      99                 = "99 Don't know"
   ;
   VALUE CAP147X
      01                 = "01 Very dark or deeply tanned"
      02                 = "02 Dark/Moderately tanned"
      03                 = "03 A little dark/Mildly tanned"
      04                 = "04 Freckled but still light skinned"
      05                 = 
"05 Burned repeatedly with little or no darkening or tanning---still light skinn
ed"
      06                 = "06 Don't go out in the sun"
      07                 = "07 Other"
      97                 = "97 Refused"
      98                 = "98 Not ascertained"
      99                 = "99 Don't know"
   ;
   VALUE CAP148X
      1                  = "1 Always"
      2                  = "2 Most of the time"
      3                  = "3 Sometimes"
      4                  = "4 Rarely"
      5                  = "5 Never"
      6                  = "6 Don't go out in the sun"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP154X
      50                 = "50 50+"
      96                 = "96 More than one, different ones, other"
      97                 = "97 Refused"
      98                 = "98 Not ascertained"
      99                 = "99 Don't know"
   ;
   VALUE CAP155X
      1                  = "1 1-14"
      2                  = "2 15+"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP156X
      000                = "000 None"
      997                = "997 Refused"
      998                = "998 Not ascertained"
      999                = "999 Don't know"
   ;
   VALUE CAP161X
      1                  = "1 Got a sunburn"
      2                  = "2 Got a rash"
      3                  = "3 Got a skin infection"
      4                  = "4 Experienced another problem"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP169X
      01                 = "01 January"
      02                 = "02 February"
      03                 = "03 March"
      04                 = "04 April"
      05                 = "05 May"
      06                 = "06 June"
      07                 = "07 July"
      08                 = "08 August"
      09                 = "09 September"
      10                 = "10 October"
      11                 = "11 November"
      12                 = "12 December"
      96                 = "96 Time period format"
      97                 = "97 Refused"
      98                 = "98 Not ascertained"
      99                 = "99 Don't know"
   ;
   VALUE CAP170X
      1931               = "1931 or earlier"
      9996               = "9996 Time period format"
      9997               = "9997 Refused"
      9998               = "9998 Not ascertained"
      9999               = "9999 Don't know"
   ;
   VALUE CAP172X
      1                  = "1 Day(s) ago"
      2                  = "2 Week(s) ago"
      3                  = "3 Month(s) ago"
      4                  = "4 Year(s) ago"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP173X
      1                  = "1 A year ago or less"
      2                  = "2 More than 1 year but not more than 2 years"
      3                  = "3 More than 2 years but not more than 3 years"
      4                  = "4 More than 3 years but not more than 5 years"
      5                  = "5 Over 5 years ago"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP174X
      1                  = "1 A year ago or less"
      2                  = "2 More than 1 year but not more than 2 years"
      3                  = "3 More than 2 years but not more than 3 years"
      4                  = "4 More than 3 years but not more than 5 years"
      5                  = "5 Over 5 years"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP176X
      1                  = "1 Part of a routine exam"
      2                  = "2 Because of a problem"
      3                  = "3 Other reason"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP177X
      00                 = "00 Haven't started"
      97                 = "97 Refused"
      98                 = "98 Not ascertained"
      99                 = "99 Don't know"
   ;
   VALUE CAP179X
      1                  = "1 year ago or less"
      2                  = "2 More than 1 year ago but less than 2 years ago"
      3                  = "3 2 years ago or more"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP181X
      6                  = "6 6+"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP182X
      15                 = "15 or younger"
      40                 = "40 40+"
      97                 = "97 Refused"
      98                 = "98 Not ascertained"
      99                 = "99 Don't know"
   ;
   VALUE CAP183X
      1931               = "1931 or earlier"
      9997               = "9997 Refused"
      9998               = "9998 Not ascertained"
      9999               = "9999 Don't know"
   ;
   VALUE CAP191X
      1                  = "1 A year ago or less"
      2                  = "2 More than 1 year but not more than 2 years ago"
      3                  = "3 More than 2 years but not more than 3 years ago"
      4                  = "4 More than 3 years but not more than 5 years ago"
      5                  = "5 Over 5 years ago"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP197X
      1                  = "1 Yes, Pap test not normal"
      2                  = "2 Yes, HPV test not normal"
      3                  = "3 Yes, both were not normal"
      4                  = "4 No"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP198X
      01                 = "01 No reason/never thought about it"
      02                 = 
"02 Didn't need it/didn't know I needed this type of test"
      03                 = "03 Doctor didn't order it/didn't say I needed it"
      04                 = "04 Haven't had any problems"
      05                 = "05 Put it off/didn't get around to it"
      06                 = "06 Too expensive/no insurance/cost"
      07                 = "07 Too painful, unpleasant, or embarrassing"
      08                 = "08 Had hysterectomy"
      09                 = "09 Don't have doctor"
      10                 = "10 Had HPV vaccine"
      11                 = "11 Other"
      97                 = "97 Refused"
      98                 = "98 Not ascertained"
      99                 = "99 Don't know"
   ;
   VALUE CAP199X
      1                  = "1 Yes"
      2                  = "2 No"
      3                  = "3 Did not see a doctor in the last 12 months"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP200X
      1                  = "1 None of the cost"
      2                  = "2 Part of the cost"
      3                  = "3 All of the cost"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP237X
      01                 = "01 No reason/never thought about it"
      02                 = "02 Put it off/didn't get around to it"
      03                 = "03 Too expensive/no insurance/cost"
      04                 = "04 Too painful, unpleasant, or embarrassing"
      05                 = "05 I'm too young"
      06                 = "06 Don't have doctor"
      07                 = "07 Fear"
      08                 = "08 Other reason"
      97                 = "97 Refused"
      98                 = "98 Not ascertained"
      99                 = "99 Don't know"
   ;
   VALUE CAP238X
      1                  = "1 In person"
      2                  = "2 Over the telephone"
   ;
   VALUE CAP240X
      1                  = "1 Yes"
      2                  = "2 No"
      3                  = "3 Lump removed was cancerous"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP243X
      1                  = "1 Yes, to check for lung cancer"
      2                  = "2 No, for some other reason"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP245X
      1                  = "1 Yes"
      2                  = "2 No"
      3                  = "3 Several areas of upper body region"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP249X
      1                  = "1 Less than a year from now"
      2                  = "2 One year from now"
      3                  = "3 More than one year from now"
      4                  = "4 When doctor recommends it"
      5                  = "5 Never"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP260X
      1                  = "1 For problems related to your prostate"
      2                  = "2 For male pattern baldness"
      3                  = 
"3 To reduce the chance that you may develop prostate cancer"
      4                  = "4 Other reason"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP263X
      1                  = "1 2 years ago or less"
      2                  = 
"2 more than 2 years ago but not more than 5 years ago"
      3                  = "3 more than 5 years ago"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP265X
      1                  = "1 As part of your treatment for breast cancer"
      2                  = 
"2 To reduce the chance that you may develop breast cancer"
      3                  = "3 Both"
      4                  = "4 Other reason"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP267X
      1                  = "1 As part of your treatment for osteoporosis"
      2                  = 
"2 To reduce the chance that you may develop breast cancer"
      3                  = "3 Both"
      4                  = "4 Other reason"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP278X
      1                  = "1 Self"
      2                  = "2 Doctor"
      3                  = "3 Someone else"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP288X
      1                  = "1 Days ago"
      2                  = "2 Weeks ago"
      3                  = "3 Months ago"
      4                  = "4 Years ago"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP289X
      1                  = "1 A year ago or less"
      2                  = "2 More than 1 year but not more than 2 years"
      3                  = "3 More than 2 years but not more than 3 years"
      4                  = "4 More than 3 years but not more than 5 years"
      5                  = "5 More than 5 years but not more than 10 years"
      6                  = "6 Over 10 years ago"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP292X
      1                  = "1 Part of a routine exam"
      2                  = "2 Because of a problem"
      3                  = 
"3 Follow-up test of an earlier test or screening exam"
      4                  = "4 Other reason"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP331X
      1                  = "1 A year ago or less"
      2                  = "2 More than 1 year but not more than 2 years"
      3                  = "3 More than 2 years but not more than 3 years"
      4                  = "4 More than 3 years but not more than 5 years"
      5                  = "5 More than 5 years but not more than 10 years"
      6                  = "6 Over 10 years"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP341X
      1                  = "1 Your doctor recommended it"
      2                  = "2 You requested it"
      3                  = "3 Family member suggested it"
      4                  = "4 You heard or read about it in the news"
      5                  = "5 Other"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP354X
      9996               = "9996 Time period format"
      9997               = "9997 Refused"
      9998               = "9998 Not ascertained"
      9999               = "9999 Don't know"
   ;
   VALUE CAP355X
      95                 = "95 95+"
      97                 = "97 Refused"
      98                 = "98 Not ascertained"
      99                 = "99 Don't know"
   ;
   VALUE CAP356X
      1                  = "1 Day(s)"
      2                  = "2 Week(s)"
      3                  = "3 Month(s)"
      4                  = "4 Year(s)"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP358X
      1                  = "1 More likely"
      2                  = "2 Less likely"
      3                  = "3 About as likely"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP360X
      1                  = "1 Yes"
      2                  = "2 No"
      3                  = "3 Adopted or don't know biological father"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP389X
      1                  = "1 Yes"
      2                  = "2 No"
      3                  = "3 Adopted or don't know biological mother"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP422X
      0                  = "0 None"
      3                  = "3 3+"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;
   VALUE CAP438X
      3                  = "3 3+"
      7                  = "7 Refused"
      8                  = "8 Not ascertained"
      9                  = "9 Don't know"
   ;

DATA NHIS.CANCERXX;
   * CREATE A SAS DATA SET;
   INFILE ASCIIDAT PAD LRECL=794;

   * DEFINE LENGTH OF ALL VARIABLES;

   LENGTH

      /* IDN LENGTHS */

      RECTYPE    3   SRVY_YR    4   HHX      $ 6   INTV_QRT   3
      INTV_MON   3   FMX      $ 2   FPX      $ 2   WTIA_SA    8
      WTFA_SA    8

      /* UCF LENGTHS */

      STRAT_P    4   PSU_P      3   REGION     3

      /* FID LENGTHS */

      R_MARITL   3

      /* NAC LENGTHS */

      SPSPEAK    3   CEREALNO   4   CEREALTP   3   CERTYNR    4
      CERTYP2    3   CERTY3NR   4   MILKNO     4   MILKTP     3
      MILKTYP    3   SODANO     4   SODATP     3   FRJUICNO   4
      FRJUICTP   3   COFFEEN1   4   COFFEET1   3   SPORDRNO   4
      SPORDRTP   3   FRTDRNO    4   FRTDRTP    3   FRUITNO    4
      FRUITTP    3   SALADNO    4   SALADTP    3   FRIESNO    4
      FRIESTP    3   POTATONO   4   POTATOTP   3   BEANSNO    4
      BEANSTP    3   BRRICENO   4   BRRICETP   3   OVEGNO     4
      OVEGTP     3   SALSANO    4   SALSATP    3   PIZZANO    4
      PIZZATP    3   TOMSAUNO   4   TOMSAUTP   3   CHEESENO   4
      CHEESETP   3   REDMETNO   4   REDMETTP   3   PROMETNO   4
      PROMETTP   3   BREADNO    4   BREADTP    3   CANDYNO    4
      CANDYTP    3   DONUTNO    4   DONUTTP    3   COOKIENO   4
      COOKIETP   3   ICECRNO    4   ICECRTP    3   POPCNNO    4
      POPCNTP    3   VITMIN     3   VITMULT    3   VITMULD    3
      CALCA      3   CALCD      3   VITD       3   VITDM      3
      VITDWHY    3

      /* NAD LENGTHS */

      AD11A      3   AD12A      3   AD13NO     4   AD13TP     3
      AD14A      3   AD15A      3   AD16NO     4   AD16TP     3
      PAHOME     3   PAWTHR     3   PAROAD     3   PASHOPS    3
      PATRANS    3   PAMOVIE    3   PARELAX    3   PASIDEW    3
      PATRAFF    3   PACRIME    3   PAANIMAL   3

      /* NAE LENGTHS */

      MENTHOLF   3   NUMCIGA    3   NUMCVAR    3   FQUITA_1   3
      FQUITA_2   3   FQUITA_3   3   FQUITA_4   3   FQUITA_5   3
      FQUITB_1   3   FQUITB_2   3   FQUITB_3   3   MENTHOL    3
      CSQEV      3   CQUITA_1   3   CQUITA_2   3   CQUITA_3   3
      CQUITA_4   3   CQUITA_5   3   CQUITB_1   3   CQUITB_2   3
      CQUITB_3   3   QWANT      3   ECIGEV1    3   ECIGCUR1   3
      ECIG30D    3   CIGAREV    3   CIGEV501   3   CIGCUR1    3
      CIG30D1    3   PIPEV1     3   PIPECUR1   3   SMKLSTOB   3
      SMKLS20    3   SMKLSCUR   3   SMKLS30D   3   SMKLBRND   3
      MDTOB3     3   HPTOB31    3   HPTOB32    3   HPTOB33    3
      HPTOB34    3   HPTOB35    3   LIVEBTH    3   SMKPREG    3
      SMKLST     3   QUTWK      3   MTHQUIT    3   STSMOK     3

      /* NAF LENGTHS */

      SUN1HR     3   SUNTAN     3   SUN1_SHA   3   SUN1_CAP   3
      SUN_HAT1   3   SUN2_LGS   3   SUN2_LGP   3   SUN2_SCR   3
      SPF        3   SPFSCALE   3   NBURN      4   SNEVER     3
      SNONCE     3   SNNUM1     4   SNPROB     3   SNPRTYP    4
      SNPRTYP1   3   SNPRTYP2   3   SNPRTYP3   3   SNPRTYP4   3
      STP12M     3   SPR12M     3   SKNX       3   RSKX1_MT   3
      RSKX1YR    4   RSKX1N     3   RSKX1T     3   RSKX2      3
      RSKX3A     3   RSKX3B     3   SKINREAS   3   MENSTAGE   3
      MENSTILL   3   MENLAST    3   BIRTHEV    3   NUMBIRTH   3
      BRTHAGE    3   BIRTHAG3   4   PAPHAD1    3   PAPFRST1   3
      PAP6YR1    3   RPAP1_M1   3   RPAP1Y1    4   RPAP1N1    3
      RPAP1T1    3   RPAP21     3   RPAP3A1    3   RPAP3B1    3
      HPVHRD     3   HPVPAP     3   PAPREA2    3   PAPABN3    3
      PAPNOT2    3   MDRECP1    3   PAPHPVPY   3   HYST       3
      RHYS1_MT   3   RHYS1YR    4   RHYS1N     3   RHYS1T     3
      RHYS2      3   OVARIES    3   OVARAGE    4   CBEHAD     3
      RCBE1_MT   3   RCBE1YR    4   RCBE1N     3   RCBE1T     3
      RCBE2      3   RCBE3A     3   RCBE3B     3   MAMHAD     3
      MAM6YR     3   RMAM1_MT   3   RMAM1YR    4   RMAM1N     3
      RMAM1T     3   RMAM2      3   RMAM3A     3   RMAM3B     3
      MAMPAY     3   MAMREAS    3   MDRECMAM   3   MAMDNBR    3
      MAMABN1    3   MFOLLOW0   3   MFOLLO01   3   MFOLLO02   3
      MFOLLO03   3   MFOLLO04   3   MFOLLO05   3   MNOTFOL1   3
      MAMMODE    3   MAMCAN1    3   LUMPEV2    3   LUMPNUM2   3
      CHESTX     3   CHESTREA   3   CATEVER    3   CATCHST1   3
      CATLUNG1   3   CATWHEN    3   CATNUM     3   CATNEXT    3
      ASPIRIN    3   ASPIR3M    3   ADVIL      3   ADVIL3M    3
      ACETOCT    3   ACETOC3M   3   ACETPR     3   ACETPR3M   3
      PROPECIA   3   PROPMTHS   3   PROPREAS   3   MEDHRT1    3
      HRTEVER    3   HRTSTOP    3   MEDTAMX1   3   TAMMAIN    3
      MEDRALX1   3   RALXREAS   3   MEDBC1     3   PSAHAD     3
      RPSA1_MT   3   RPSA1YR    4   RPSA1N     3   RPSA1T     3
      RPSA2      3   RPSA3A     3   RPSA3B     3   PSAREAS    3
      PSASUGG    3   PSA5YR     3   PSAADV     3   PSADISAV   3
      PSAEXP     3   COLDIS     3   COLHAD     3   COL_MT     3
      COLYR      4   COLN       3   COLT       3   COL2       3
      COL3A      3   COL3B      3   COLREAS    3   COLPAY     3
      SIGHAD     3   SIG_MT     3   SIGYR      4   SIGN       3
      SIGT       3   SIG2       3   SIG3A      3   SIG3B      3
      SIGREAS    3   CTHEARD    3   CTHADEV    3   CT_MT      3
      CTYR       4   CTN        3   CTT        3   CT2        3
      CT3A       3   CT3B       3   CTREAS     3   POLYP      3
      COLTOLD    3   COLGOOD    3   HFOBHAD1   3   RHFO2_MT   3
      RHFO2YR    4   RHFO2N     3   RHFO2T     3   RHFO2      3
      RHFOB3A    3   RHFOB3B    3   HFOBREA2   3   FOBHAD1    3
      RFOB2_MT   3   RFOB2YR    4   RFOB2N     3   RFOB2T     3
      RFOB2      3   ROFOB3A    3   ROFOB3B    3   RFOBRES1   3
      COLPROB1   3   COLKIN1    3   COLKIN2    3   COLKIN3    3
      COLKIN4    3   COLKIN5    3

      /* NAG LENGTHS */

      GCEVER     3   GCMREAS    3   GCBREAST   3   GCOVRN     3
      GCCOLON    3   GCANOTH    3   GTPOSS1    3   GTADVIS1   3
      GTGRISK1   3   GTBRE1     3   GTOVA1     3   GTCOL1     3
      GTOTH1     3   GTRK_MT1   3   GTRK_YR1   4   GTRSKN1    3
      GTRSKT1    3   GTRSK2     3   GTCCLOM    3   GTCBOM     3

      /* NAH LENGTHS */

      FHFCAN     3   FHFTYP10   3   FHFTYP12   3   FHFTYP14   3
      FHFTYP15   3   FHFTYP16   3   FHFTYP20   3   FHFTYP22   3
      FHFTYP23   3   FHFTYP25   3   FHFTYP26   3   FHFTYP28   3
      FHFTYP30   3   FHFTYP32   3   FHFTYP33   3   FHFAGE10   3
      FHFAGE12   3   FHFAGE14   3   FHFAGE15   3   FHFAGE16   3
      FHFAGE20   3   FHFAGE22   3   FHFAGE23   3   FHFAGE25   3
      FHFAGE26   3   FHFAGE28   3   FHFAGE30   3   FHFAGE32   3
      FHFAGE33   3   FHMCAN     3   FHMTYP5    3   FHMTYP6    3
      FHMTYP10   3   FHMTYP12   3   FHMTYP14   3   FHMTYP15   3
      FHMTYP16   3   FHMTYP18   3   FHMTYP22   3   FHMTYP23   3
      FHMTYP25   3   FHMTYP28   3   FHMTYP29   3   FHMTYP30   3
      FHMTYP32   3   FHMTYP33   3   FHMAGE05   3   FHMAGE06   3
      FHMAGE10   3   FHMAGE12   3   FHMAGE14   3   FHMAGE15   3
      FHMAGE16   3   FHMAGE18   3   FHMAGE22   3   FHMAGE23   3
      FHMAGE25   3   FHMAGE28   3   FHMAGE29   3   FHMAGE30   3
      FHMAGE32   3   FHMAGE33   3   FHB_NUM    3   FHB_CAN    3
      FHBTYP10   3   FHBTYP12   3   FHBTYP14   3   FHBTYP15   3
      FHBTYP16   3   FHBTYP20   3   FHBTYP22   3   FHBTYP23   3
      FHBTYP25   3   FHBTYP26   3   FHBTYP28   3   FHBTYP30   3
      FHBTYP32   3   FHBTYP33   3   FB_MAN10   3   FB_MAN12   3
      FB_MAN14   3   FB_MAN15   3   FB_MAN16   3   FB_MAN20   3
      FB_MAN22   3   FB_MAN23   3   FB_MAN25   3   FB_MAN26   3
      FB_MAN28   3   FB_MAN30   3   FB_MAN32   3   FB_MAN33   3
      FB_AGE10   3   FB_AGE12   3   FB_AGE14   3   FB_AGE15   3
      FB_AGE16   3   FB_AGE20   3   FB_AGE22   3   FB_AGE23   3
      FB_AGE25   3   FB_AGE26   3   FB_AGE28   3   FB_AGE30   3
      FB_AGE32   3   FB_AGE33   3   FHS_NUM    3   FHS_CAN    3
      FHSTYP5    3   FHSTYP6    3   FHSTYP10   3   FHSTYP12   3
      FHSTYP14   3   FHSTYP15   3   FHSTYP16   3   FHSTYP18   3
      FHSTYP22   3   FHSTYP23   3   FHSTYP25   3   FHSTYP28   3
      FHSTYP29   3   FHSTYP30   3   FHSTYP32   3   FHSTYP33   3
      FS_MAN05   3   FS_MAN06   3   FS_MAN10   3   FS_MAN12   3
      FS_MAN14   3   FS_MAN15   3   FS_MAN16   3   FS_MAN18   3
      FS_MAN22   3   FS_MAN23   3   FS_MAN25   3   FS_MAN28   3
      FS_MAN29   3   FS_MAN30   3   FS_MAN32   3   FS_MAN33   3
      FS_AGE05   3   FS_AGE06   3   FS_AGE10   3   FS_AGE12   3
      FS_AGE14   3   FS_AGE15   3   FS_AGE16   3   FS_AGE18   3
      FS_AGE22   3   FS_AGE23   3   FS_AGE25   3   FS_AGE28   3
      FS_AGE29   3   FS_AGE30   3   FS_AGE32   3   FS_AGE33   3
      FHN_CAN    3   FHNTYP10   3   FHNTYP12   3   FHNTYP14   3
      FHNTYP15   3   FHNTYP16   3   FHNTYP20   3   FHNTYP22   3
      FHNTYP23   3   FHNTYP25   3   FHNTYP26   3   FHNTYP28   3
      FHNTYP30   3   FHNTYP32   3   FHNTYP33   3   FN_MAN10   3
      FN_MAN12   3   FN_MAN14   3   FN_MAN15   3   FN_MAN16   3
      FN_MAN20   3   FN_MAN22   3   FN_MAN23   3   FN_MAN25   3
      FN_MAN26   3   FN_MAN28   3   FN_MAN30   3   FN_MAN32   3
      FN_MAN33   3   FN_AGE10   3   FN_AGE12   3   FN_AGE14   3
      FN_AGE15   3   FN_AGE16   3   FN_AGE20   3   FN_AGE22   3
      FN_AGE23   3   FN_AGE25   3   FN_AGE26   3   FN_AGE28   3
      FN_AGE30   3   FN_AGE32   3   FN_AGE33   3   FHD_CAN    3
      FHDTYP5    3   FHDTYP6    3   FHDTYP10   3   FHDTYP12   3
      FHDTYP14   3   FHDTYP15   3   FHDTYP16   3   FHDTYP18   3
      FHDTYP22   3   FHDTYP23   3   FHDTYP25   3   FHDTYP28   3
      FHDTYP29   3   FHDTYP30   3   FHDTYP32   3   FHDTYP33   3
      FD_MAN05   3   FD_MAN06   3   FD_MAN10   3   FD_MAN12   3
      FD_MAN14   3   FD_MAN15   3   FD_MAN16   3   FD_MAN18   3
      FD_MAN22   3   FD_MAN23   3   FD_MAN25   3   FD_MAN28   3
      FD_MAN29   3   FD_MAN30   3   FD_MAN32   3   FD_MAN33   3
      FD_AGE05   3   FD_AGE06   3   FD_AGE10   3   FD_AGE12   3
      FD_AGE14   3   FD_AGE15   3   FD_AGE16   3   FD_AGE18   3
      FD_AGE22   3   FD_AGE23   3   FD_AGE25   3   FD_AGE28   3
      FD_AGE29   3   FD_AGE30   3   FD_AGE32   3   FD_AGE33   3
      FHS_DBR    3   FHS_DBN    3   FHS_DOV    3 ;

   * INPUT ALL VARIABLES;

   INPUT

      /* IDN LOCATIONS */

      RECTYPE       1 -   2    SRVY_YR       3 -   6
      HHX      $    7 -  12    INTV_QRT     13 -  13
      INTV_MON     14 -  15    FMX      $   16 -  17
      FPX      $   18 -  19    WTIA_SA      20 -  26 .1
      WTFA_SA      27 -  32

      /* UCF LOCATIONS */

      STRAT_P      33 -  35    PSU_P        36 -  37
      REGION       38 -  38

      /* FID LOCATIONS */

      R_MARITL     39 -  39

      /* NAC LOCATIONS */

      SPSPEAK      40 -  40    CEREALNO     41 -  43
      CEREALTP     44 -  44    CERTYNR      45 -  47
      CERTYP2      48 -  48    CERTY3NR     49 -  51
      MILKNO       52 -  54    MILKTP       55 -  55
      MILKTYP      56 -  56    SODANO       57 -  59
      SODATP       60 -  60    FRJUICNO     61 -  63
      FRJUICTP     64 -  64    COFFEEN1     65 -  67
      COFFEET1     68 -  68    SPORDRNO     69 -  71
      SPORDRTP     72 -  72    FRTDRNO      73 -  75
      FRTDRTP      76 -  76    FRUITNO      77 -  79
      FRUITTP      80 -  80    SALADNO      81 -  83
      SALADTP      84 -  84    FRIESNO      85 -  87
      FRIESTP      88 -  88    POTATONO     89 -  91
      POTATOTP     92 -  92    BEANSNO      93 -  95
      BEANSTP      96 -  96    BRRICENO     97 -  99
      BRRICETP    100 - 100    OVEGNO      101 - 103
      OVEGTP      104 - 104    SALSANO     105 - 107
      SALSATP     108 - 108    PIZZANO     109 - 111
      PIZZATP     112 - 112    TOMSAUNO    113 - 115
      TOMSAUTP    116 - 116    CHEESENO    117 - 119
      CHEESETP    120 - 120    REDMETNO    121 - 123
      REDMETTP    124 - 124    PROMETNO    125 - 127
      PROMETTP    128 - 128    BREADNO     129 - 131
      BREADTP     132 - 132    CANDYNO     133 - 135
      CANDYTP     136 - 136    DONUTNO     137 - 139
      DONUTTP     140 - 140    COOKIENO    141 - 143
      COOKIETP    144 - 144    ICECRNO     145 - 147
      ICECRTP     148 - 148    POPCNNO     149 - 151
      POPCNTP     152 - 152    VITMIN      153 - 153
      VITMULT     154 - 154    VITMULD     155 - 156
      CALCA       157 - 157    CALCD       158 - 159
      VITD        160 - 160    VITDM       161 - 162
      VITDWHY     163 - 163

      /* NAD LOCATIONS */

      AD11A       164 - 164    AD12A       165 - 166
      AD13NO      167 - 169    AD13TP      170 - 170
      AD14A       171 - 171    AD15A       172 - 173
      AD16NO      174 - 176    AD16TP      177 - 177
      PAHOME      178 - 178    PAWTHR      179 - 179
      PAROAD      180 - 180    PASHOPS     181 - 181
      PATRANS     182 - 182    PAMOVIE     183 - 183
      PARELAX     184 - 184    PASIDEW     185 - 185
      PATRAFF     186 - 186    PACRIME     187 - 187
      PAANIMAL    188 - 188

      /* NAE LOCATIONS */

      MENTHOLF    189 - 189    NUMCIGA     190 - 191
      NUMCVAR     192 - 193    FQUITA_1    194 - 194
      FQUITA_2    195 - 195    FQUITA_3    196 - 196
      FQUITA_4    197 - 197    FQUITA_5    198 - 198
      FQUITB_1    199 - 199    FQUITB_2    200 - 200
      FQUITB_3    201 - 201    MENTHOL     202 - 202
      CSQEV       203 - 203    CQUITA_1    204 - 204
      CQUITA_2    205 - 205    CQUITA_3    206 - 206
      CQUITA_4    207 - 207    CQUITA_5    208 - 208
      CQUITB_1    209 - 209    CQUITB_2    210 - 210
      CQUITB_3    211 - 211    QWANT       212 - 212
      ECIGEV1     213 - 213    ECIGCUR1    214 - 214
      ECIG30D     215 - 216    CIGAREV     217 - 217
      CIGEV501    218 - 218    CIGCUR1     219 - 219
      CIG30D1     220 - 221    PIPEV1      222 - 222
      PIPECUR1    223 - 223    SMKLSTOB    224 - 224
      SMKLS20     225 - 225    SMKLSCUR    226 - 226
      SMKLS30D    227 - 228    SMKLBRND    229 - 230
      MDTOB3      231 - 231    HPTOB31     232 - 232
      HPTOB32     233 - 233    HPTOB33     234 - 234
      HPTOB34     235 - 235    HPTOB35     236 - 236
      LIVEBTH     237 - 237    SMKPREG     238 - 238
      SMKLST      239 - 239    QUTWK       240 - 240
      MTHQUIT     241 - 242    STSMOK      243 - 243


      /* NAF LOCATIONS */

      SUN1HR      244 - 245    SUNTAN      246 - 247
      SUN1_SHA    248 - 248    SUN1_CAP    249 - 249
      SUN_HAT1    250 - 250    SUN2_LGS    251 - 251
      SUN2_LGP    252 - 252    SUN2_SCR    253 - 253
      SPF         254 - 255    SPFSCALE    256 - 256
      NBURN       257 - 259    SNEVER      260 - 260
      SNONCE      261 - 261    SNNUM1      262 - 264
      SNPROB      265 - 265    SNPRTYP     266 - 269
      SNPRTYP1    270 - 270    SNPRTYP2    271 - 271
      SNPRTYP3    272 - 272    SNPRTYP4    273 - 273
      STP12M      274 - 274    SPR12M      275 - 275
      SKNX        276 - 276    RSKX1_MT    277 - 278
      RSKX1YR     279 - 282    RSKX1N      283 - 284
      RSKX1T      285 - 285    RSKX2       286 - 286
      RSKX3A      287 - 287    RSKX3B      288 - 288
      SKINREAS    289 - 289    MENSTAGE    290 - 291
      MENSTILL    292 - 292    MENLAST     293 - 293
      BIRTHEV     294 - 294    NUMBIRTH    295 - 296
      BRTHAGE     297 - 298    BIRTHAG3    299 - 302
      PAPHAD1     303 - 303    PAPFRST1    304 - 305
      PAP6YR1     306 - 307    RPAP1_M1    308 - 309
      RPAP1Y1     310 - 313    RPAP1N1     314 - 315
      RPAP1T1     316 - 316    RPAP21      317 - 317
      RPAP3A1     318 - 318    RPAP3B1     319 - 319
      HPVHRD      320 - 320    HPVPAP      321 - 321
      PAPREA2     322 - 322    PAPABN3     323 - 323
      PAPNOT2     324 - 325    MDRECP1     326 - 326
      PAPHPVPY    327 - 327    HYST        328 - 328
      RHYS1_MT    329 - 330    RHYS1YR     331 - 334
      RHYS1N      335 - 336    RHYS1T      337 - 337
      RHYS2       338 - 338    OVARIES     339 - 339
      OVARAGE     340 - 342    CBEHAD      343 - 343
      RCBE1_MT    344 - 345    RCBE1YR     346 - 349
      RCBE1N      350 - 351    RCBE1T      352 - 352
      RCBE2       353 - 353    RCBE3A      354 - 354
      RCBE3B      355 - 355    MAMHAD      356 - 356
      MAM6YR      357 - 358    RMAM1_MT    359 - 360
      RMAM1YR     361 - 364    RMAM1N      365 - 366
      RMAM1T      367 - 367    RMAM2       368 - 368
      RMAM3A      369 - 369    RMAM3B      370 - 370
      MAMPAY      371 - 371    MAMREAS     372 - 372
      MDRECMAM    373 - 373    MAMDNBR     374 - 374
      MAMABN1     375 - 375    MFOLLOW0    376 - 376
      MFOLLO01    377 - 377    MFOLLO02    378 - 378
      MFOLLO03    379 - 379    MFOLLO04    380 - 380
      MFOLLO05    381 - 381    MNOTFOL1    382 - 383
      MAMMODE     384 - 384    MAMCAN1     385 - 385
      LUMPEV2     386 - 386    LUMPNUM2    387 - 388
      CHESTX      389 - 389    CHESTREA    390 - 390
      CATEVER     391 - 391    CATCHST1    392 - 392
      CATLUNG1    393 - 393    CATWHEN     394 - 394
      CATNUM      395 - 396    CATNEXT     397 - 397
      ASPIRIN     398 - 398    ASPIR3M     399 - 399
      ADVIL       400 - 400    ADVIL3M     401 - 401
      ACETOCT     402 - 402    ACETOC3M    403 - 403
      ACETPR      404 - 404    ACETPR3M    405 - 405
      PROPECIA    406 - 406    PROPMTHS    407 - 407
      PROPREAS    408 - 408    MEDHRT1     409 - 409
      HRTEVER     410 - 410    HRTSTOP     411 - 411
      MEDTAMX1    412 - 412    TAMMAIN     413 - 413
      MEDRALX1    414 - 414    RALXREAS    415 - 415
      MEDBC1      416 - 416    PSAHAD      417 - 417
      RPSA1_MT    418 - 419    RPSA1YR     420 - 423
      RPSA1N      424 - 425    RPSA1T      426 - 426
      RPSA2       427 - 427    RPSA3A      428 - 428
      RPSA3B      429 - 429    PSAREAS     430 - 430
      PSASUGG     431 - 431    PSA5YR      432 - 433
      PSAADV      434 - 434    PSADISAV    435 - 435
      PSAEXP      436 - 436    COLDIS      437 - 437
      COLHAD      438 - 438    COL_MT      439 - 440
      COLYR       441 - 444    COLN        445 - 446
      COLT        447 - 447    COL2        448 - 448
      COL3A       449 - 449    COL3B       450 - 450
      COLREAS     451 - 451    COLPAY      452 - 452
      SIGHAD      453 - 453    SIG_MT      454 - 455
      SIGYR       456 - 459    SIGN        460 - 461
      SIGT        462 - 462    SIG2        463 - 463
      SIG3A       464 - 464    SIG3B       465 - 465
      SIGREAS     466 - 466    CTHEARD     467 - 467
      CTHADEV     468 - 468    CT_MT       469 - 470
      CTYR        471 - 474    CTN         475 - 476
      CTT         477 - 477    CT2         478 - 478
      CT3A        479 - 479    CT3B        480 - 480
      CTREAS      481 - 481    POLYP       482 - 482
      COLTOLD     483 - 483    COLGOOD     484 - 484
      HFOBHAD1    485 - 485    RHFO2_MT    486 - 487
      RHFO2YR     488 - 491    RHFO2N      492 - 493
      RHFO2T      494 - 494    RHFO2       495 - 495
      RHFOB3A     496 - 496    RHFOB3B     497 - 497
      HFOBREA2    498 - 498    FOBHAD1     499 - 499
      RFOB2_MT    500 - 501    RFOB2YR     502 - 505
      RFOB2N      506 - 507    RFOB2T      508 - 508
      RFOB2       509 - 509    ROFOB3A     510 - 510
      ROFOB3B     511 - 511    RFOBRES1    512 - 512
      COLPROB1    513 - 513    COLKIN1     514 - 514
      COLKIN2     515 - 515    COLKIN3     516 - 516
      COLKIN4     517 - 517    COLKIN5     518 - 518


      /* NAG LOCATIONS */

      GCEVER      519 - 519    GCMREAS     520 - 520
      GCBREAST    521 - 521    GCOVRN      522 - 522
      GCCOLON     523 - 523    GCANOTH     524 - 524
      GTPOSS1     525 - 525    GTADVIS1    526 - 526
      GTGRISK1    527 - 527    GTBRE1      528 - 528
      GTOVA1      529 - 529    GTCOL1      530 - 530
      GTOTH1      531 - 531    GTRK_MT1    532 - 533
      GTRK_YR1    534 - 537    GTRSKN1     538 - 539
      GTRSKT1     540 - 540    GTRSK2      541 - 541
      GTCCLOM     542 - 542    GTCBOM      543 - 543


      /* NAH LOCATIONS */

      FHFCAN      544 - 544    FHFTYP10    545 - 545
      FHFTYP12    546 - 546    FHFTYP14    547 - 547
      FHFTYP15    548 - 548    FHFTYP16    549 - 549
      FHFTYP20    550 - 550    FHFTYP22    551 - 551
      FHFTYP23    552 - 552    FHFTYP25    553 - 553
      FHFTYP26    554 - 554    FHFTYP28    555 - 555
      FHFTYP30    556 - 556    FHFTYP32    557 - 557
      FHFTYP33    558 - 558    FHFAGE10    559 - 559
      FHFAGE12    560 - 560    FHFAGE14    561 - 561
      FHFAGE15    562 - 562    FHFAGE16    563 - 563
      FHFAGE20    564 - 564    FHFAGE22    565 - 565
      FHFAGE23    566 - 566    FHFAGE25    567 - 567
      FHFAGE26    568 - 568    FHFAGE28    569 - 569
      FHFAGE30    570 - 570    FHFAGE32    571 - 571
      FHFAGE33    572 - 572    FHMCAN      573 - 573
      FHMTYP5     574 - 574    FHMTYP6     575 - 575
      FHMTYP10    576 - 576    FHMTYP12    577 - 577
      FHMTYP14    578 - 578    FHMTYP15    579 - 579
      FHMTYP16    580 - 580    FHMTYP18    581 - 581
      FHMTYP22    582 - 582    FHMTYP23    583 - 583
      FHMTYP25    584 - 584    FHMTYP28    585 - 585
      FHMTYP29    586 - 586    FHMTYP30    587 - 587
      FHMTYP32    588 - 588    FHMTYP33    589 - 589
      FHMAGE05    590 - 590    FHMAGE06    591 - 591
      FHMAGE10    592 - 592    FHMAGE12    593 - 593
      FHMAGE14    594 - 594    FHMAGE15    595 - 595
      FHMAGE16    596 - 596    FHMAGE18    597 - 597
      FHMAGE22    598 - 598    FHMAGE23    599 - 599
      FHMAGE25    600 - 600    FHMAGE28    601 - 601
      FHMAGE29    602 - 602    FHMAGE30    603 - 603
      FHMAGE32    604 - 604    FHMAGE33    605 - 605
      FHB_NUM     606 - 606    FHB_CAN     607 - 607
      FHBTYP10    608 - 608    FHBTYP12    609 - 609
      FHBTYP14    610 - 610    FHBTYP15    611 - 611
      FHBTYP16    612 - 612    FHBTYP20    613 - 613
      FHBTYP22    614 - 614    FHBTYP23    615 - 615
      FHBTYP25    616 - 616    FHBTYP26    617 - 617
      FHBTYP28    618 - 618    FHBTYP30    619 - 619
      FHBTYP32    620 - 620    FHBTYP33    621 - 621
      FB_MAN10    622 - 622    FB_MAN12    623 - 623
      FB_MAN14    624 - 624    FB_MAN15    625 - 625
      FB_MAN16    626 - 626    FB_MAN20    627 - 627
      FB_MAN22    628 - 628    FB_MAN23    629 - 629
      FB_MAN25    630 - 630    FB_MAN26    631 - 631
      FB_MAN28    632 - 632    FB_MAN30    633 - 633
      FB_MAN32    634 - 634    FB_MAN33    635 - 635
      FB_AGE10    636 - 636    FB_AGE12    637 - 637
      FB_AGE14    638 - 638    FB_AGE15    639 - 639
      FB_AGE16    640 - 640    FB_AGE20    641 - 641
      FB_AGE22    642 - 642    FB_AGE23    643 - 643
      FB_AGE25    644 - 644    FB_AGE26    645 - 645
      FB_AGE28    646 - 646    FB_AGE30    647 - 647
      FB_AGE32    648 - 648    FB_AGE33    649 - 649
      FHS_NUM     650 - 650    FHS_CAN     651 - 651
      FHSTYP5     652 - 652    FHSTYP6     653 - 653
      FHSTYP10    654 - 654    FHSTYP12    655 - 655
      FHSTYP14    656 - 656    FHSTYP15    657 - 657
      FHSTYP16    658 - 658    FHSTYP18    659 - 659
      FHSTYP22    660 - 660    FHSTYP23    661 - 661
      FHSTYP25    662 - 662    FHSTYP28    663 - 663
      FHSTYP29    664 - 664    FHSTYP30    665 - 665
      FHSTYP32    666 - 666    FHSTYP33    667 - 667
      FS_MAN05    668 - 668    FS_MAN06    669 - 669
      FS_MAN10    670 - 670    FS_MAN12    671 - 671
      FS_MAN14    672 - 672    FS_MAN15    673 - 673
      FS_MAN16    674 - 674    FS_MAN18    675 - 675
      FS_MAN22    676 - 676    FS_MAN23    677 - 677
      FS_MAN25    678 - 678    FS_MAN28    679 - 679
      FS_MAN29    680 - 680    FS_MAN30    681 - 681
      FS_MAN32    682 - 682    FS_MAN33    683 - 683
      FS_AGE05    684 - 684    FS_AGE06    685 - 685
      FS_AGE10    686 - 686    FS_AGE12    687 - 687
      FS_AGE14    688 - 688    FS_AGE15    689 - 689
      FS_AGE16    690 - 690    FS_AGE18    691 - 691
      FS_AGE22    692 - 692    FS_AGE23    693 - 693
      FS_AGE25    694 - 694    FS_AGE28    695 - 695
      FS_AGE29    696 - 696    FS_AGE30    697 - 697
      FS_AGE32    698 - 698    FS_AGE33    699 - 699
      FHN_CAN     700 - 700    FHNTYP10    701 - 701
      FHNTYP12    702 - 702    FHNTYP14    703 - 703
      FHNTYP15    704 - 704    FHNTYP16    705 - 705
      FHNTYP20    706 - 706    FHNTYP22    707 - 707
      FHNTYP23    708 - 708    FHNTYP25    709 - 709
      FHNTYP26    710 - 710    FHNTYP28    711 - 711
      FHNTYP30    712 - 712    FHNTYP32    713 - 713
      FHNTYP33    714 - 714    FN_MAN10    715 - 715
      FN_MAN12    716 - 716    FN_MAN14    717 - 717
      FN_MAN15    718 - 718    FN_MAN16    719 - 719
      FN_MAN20    720 - 720    FN_MAN22    721 - 721
      FN_MAN23    722 - 722    FN_MAN25    723 - 723
      FN_MAN26    724 - 724    FN_MAN28    725 - 725
      FN_MAN30    726 - 726    FN_MAN32    727 - 727
      FN_MAN33    728 - 728    FN_AGE10    729 - 729
      FN_AGE12    730 - 730    FN_AGE14    731 - 731
      FN_AGE15    732 - 732    FN_AGE16    733 - 733
      FN_AGE20    734 - 734    FN_AGE22    735 - 735
      FN_AGE23    736 - 736    FN_AGE25    737 - 737
      FN_AGE26    738 - 738    FN_AGE28    739 - 739
      FN_AGE30    740 - 740    FN_AGE32    741 - 741
      FN_AGE33    742 - 742    FHD_CAN     743 - 743
      FHDTYP5     744 - 744    FHDTYP6     745 - 745
      FHDTYP10    746 - 746    FHDTYP12    747 - 747
      FHDTYP14    748 - 748    FHDTYP15    749 - 749
      FHDTYP16    750 - 750    FHDTYP18    751 - 751
      FHDTYP22    752 - 752    FHDTYP23    753 - 753
      FHDTYP25    754 - 754    FHDTYP28    755 - 755
      FHDTYP29    756 - 756    FHDTYP30    757 - 757
      FHDTYP32    758 - 758    FHDTYP33    759 - 759
      FD_MAN05    760 - 760    FD_MAN06    761 - 761
      FD_MAN10    762 - 762    FD_MAN12    763 - 763
      FD_MAN14    764 - 764    FD_MAN15    765 - 765
      FD_MAN16    766 - 766    FD_MAN18    767 - 767
      FD_MAN22    768 - 768    FD_MAN23    769 - 769
      FD_MAN25    770 - 770    FD_MAN28    771 - 771
      FD_MAN29    772 - 772    FD_MAN30    773 - 773
      FD_MAN32    774 - 774    FD_MAN33    775 - 775
      FD_AGE05    776 - 776    FD_AGE06    777 - 777
      FD_AGE10    778 - 778    FD_AGE12    779 - 779
      FD_AGE14    780 - 780    FD_AGE15    781 - 781
      FD_AGE16    782 - 782    FD_AGE18    783 - 783
      FD_AGE22    784 - 784    FD_AGE23    785 - 785
      FD_AGE25    786 - 786    FD_AGE28    787 - 787
      FD_AGE29    788 - 788    FD_AGE30    789 - 789
      FD_AGE32    790 - 790    FD_AGE33    791 - 791
      FHS_DBR     792 - 792    FHS_DBN     793 - 793
      FHS_DOV     794 - 794;

   * DEFINE VARIABLE LABELS;

   LABEL

      /* IDN LABELS */

      RECTYPE    ="File type identifier"
      SRVY_YR    ="Year of National Health Interview Survey"
      HHX        ="Household Number"
      INTV_QRT   ="Interview Quarter"
      INTV_MON   ="Interview Month"
      FMX        ="Family Number"
      FPX        ="Person Number (Within family)"
      WTIA_SA    ="Weight - Interim Annual"
      WTFA_SA    ="Weight - Final Annual"

      /* UCF LABELS */

      STRAT_P    ="Pseudo-stratum for public use file variance estimation"
      PSU_P      ="Pseudo-PSU for public use file variance estimation"
      REGION     ="Region"

      /* FID LABELS */

      R_MARITL   ="Marital Status"

      /* NAC LABELS */

      SPSPEAK    ="Language used most often"
      CEREALNO   =
"Freq eating hot or cold cereals during the past month: # of units"
      CEREALTP   =
"Freq eating hot or cold cereals during the past month: Time units"
      CERTYNR    ="First kind of cereal eaten (number), recode"
      CERTYP2    ="Ate a second kind of cereal"
      CERTY3NR   ="Second kind of cereal eaten (number), recode"
      MILKNO     ="Freq drinking milk during the past month: # of units"
      MILKTP     ="Freq drinking milk during the past month: Time units"
      MILKTYP    ="Type of milk"
      SODANO     ="Freq drinking soda during the past month: # of units"
      SODATP     ="Freq drinking soda during the past month: Time units"
      FRJUICNO   ="Freq drinking fruit juice during the past month: # of units"
      FRJUICTP   ="Freq drinking fruit juice during the past month: Time units"
      COFFEEN1   ="Freq drinking coffee or tea during the past month: # of units
"
      COFFEET1   ="Freq drinking coffee or tea during the past month: Time units
"
      SPORDRNO   =
"Freq drinking sports and energy drinks during the past month: # of units"
      SPORDRTP   =
"Freq drinking sports and energy drinks during the past month: Time units"
      FRTDRNO    =
"Freq drinking sweetened fruit drinks during the past month: # of units"
      FRTDRTP    =
"Freq drinking sweetened fruit drinks during the past month: Time units"
      FRUITNO    ="Freq eating fruit during the past month: # of units"
      FRUITTP    ="Freq eating fruit during the past month: Time units"
      SALADNO    =
"Freq eating a green leafy or lettuce salad during the past month: # of units"
      SALADTP    =
"Freq eating a green leafy or lettuce salad during the past month: Time units"
      FRIESNO    ="Freq eating fried potatoes during the past month: # of units"
      FRIESTP    ="Freq eating fried potatoes during the past month: Time units"
      POTATONO   =
"Freq eating other kinds of potatoes during the past month: # of units"
      POTATOTP   =
"Freq eating other kinds of potatoes during the past month: Time units"
      BEANSNO    ="Freq eating beans during the past month: # of units"
      BEANSTP    ="Freq eating beans during the past month: Time units"
      BRRICENO   =
"Freq eating brown rice or cooked whole grains during the past month: # of units
"
      BRRICETP   =
"Freq eating brown rice or cooked whole grains during the past month: Time units
"
      OVEGNO     =
"Freq eating other vegetables during the past month: # of units"
      OVEGTP     =
"Freq eating other vegetables during the past month: Time units"
      SALSANO    ="Freq eating salsa during the past month: # of units"
      SALSATP    ="Freq eating salsa during the past month: Time units"
      PIZZANO    ="Freq eating pizza during the past month: # of units"
      PIZZATP    ="Freq eating pizza during the past month: Time units"
      TOMSAUNO   ="Freq eating tomato sauces during the past month: # of units"
      TOMSAUTP   ="Freq eating tomato sauces during the past month: Time units"
      CHEESENO   ="Freq eating cheese during the past month: # of units"
      CHEESETP   ="Freq eating cheese during the past month: Time units"
      REDMETNO   ="Freq eating red meat during the past month: # of units"
      REDMETTP   ="Freq eating red meat during the past month: Time units"
      PROMETNO   ="Freq eating processed meat during the past month: # of units"
      PROMETTP   ="Freq eating processed meat during the past month: Time units"
      BREADNO    =
"Freq eating whole grain bread during the past month: # of units"
      BREADTP    =
"Freq eating whole grain bread during the past month: Time units"
      CANDYNO    =
"Freq eating chocolate or candy during the past month: # of units"
      CANDYTP    =
"Freq eating chocolate or candy during the past month: Time units"
      DONUTNO    =
"Freq eating doughnuts, Danish, or sweet pastry during past month: # of units"
      DONUTTP    =
"Freq eating doughnuts, Danish, or sweet pastry during the past month: Time unit
s"
      COOKIENO   =
"Freq eating cookies, cake, pie, or brownies during the past month: # of units"
      COOKIETP   =
"Freq eating cookies, cake, pie, or brownies during the past month: Time units"
      ICECRNO    =
"Freq eating ice cream or other frozen desserts during the past month: # of unit
s"
      ICECRTP    =
"Freq eating ice cream or other frozen desserts during the past month: Time unit
s"
      POPCNNO    ="Freq eating popcorn during the past month: # of units"
      POPCNTP    ="Freq eating popcorn during the past month: Time units"
      VITMIN     ="Took vitamin or mineral supplements during the past month"
      VITMULT    ="Took any multi-vitamins during the past month"
      VITMULD    ="Number of days during past month took multi-vitamins"
      CALCA      ="Took calcium supplement during the past month"
      CALCD      ="Number of days during past month took calcium supplements"
      VITD       ="Took vitamin D pills or supplements during the past month"
      VITDM      ="Number of days during past month took vitamin D"
      VITDWHY    ="Main reason for taking vitamin D"

      /* NAD LABELS */

      AD11A      ="Walk for transportation during past 7 days"
      AD12A      ="Number of times walking for transportation in past 7 days"
      AD13NO     ="Duration of walking for transportation: # of units"
      AD13TP     ="Duration of walking for transportation: Time unit"
      AD14A      ="Walk for leisure during past 7 days"
      AD15A      ="Number of times walking for leisure in past 7 days"
      AD16NO     ="Duration of walking for leisure: # of units"
      AD16TP     ="Duration of walking for leisure: Time unit"
      PAHOME     ="How often people walking within sight of your home"
      PAWTHR     ="How often  weather make  less likely to walk"
      PAROAD     =
"are there roads, sidewalks, paths or trails where you can walk"
      PASHOPS    ="Are there shops, stores, or markets that you can walk to"
      PATRANS    ="Are there bus or transit stops that you can walk to"
      PAMOVIE    =
"Are there places like movies, libraries, or churches that you can walk to"
      PARELAX    =
"Are there places that you can walk to that help you relax, clear your mind, and
"
      PASIDEW    ="Do most streets have sidewalks"
      PATRAFF    ="Does traffic make it unsafe  to walk"
      PACRIME    ="Does crime make it unsafe to walk"
      PAANIMAL   ="Do dogs or other animals make it unsafe to walk"

      /* NAE LABELS */

      MENTHOLF   ="Usual cigarette menthol/non-menthol 12m before quitting"
      NUMCIGA    ="Number of cigarettes smoked daily"
      NUMCVAR    ="Average number of cigarettes during longest period smoked"
      FQUITA_1   ="Use nicotine patch to stop smoking"
      FQUITA_2   ="Use nicotine gum or lozenge to stop smoking"
      FQUITA_3   =
"Use nicotine containing nasal spray or inhaler to stop smoking"
      FQUITA_4   ="Use Chantix or Varenicline to stop smoking"
      FQUITA_5   ="Use Zyban, Bupropion, or Wellbutrin to stop smoking"
      FQUITB_1   ="Use telephone help/quit line to stop smoking"
      FQUITB_2   ="Use one-on-one counseling to stop smoking"
      FQUITB_3   =
"Use a stop smoking clinic, class, or support group to stop smoking"
      MENTHOL    ="Usual cigarette brand menthol/non-menthol"
      CSQEV      ="Stopped smoking one day or longer"
      CQUITA_1   ="Use nicotine patch to try to quit smoking"
      CQUITA_2   ="Use nicotine gum or lozenge to try to quit smoking"
      CQUITA_3   =
"Use nicotine containing spray or inhaler to try to quit smoking"
      CQUITA_4   ="Use Chantix or Varenicline to try to quit smoking"
      CQUITA_5   ="Use Zyban, Bupropion, or Wellbutrin to try to quit smoking"
      CQUITB_1   ="Use telephone help/quit line to try to quit smoking"
      CQUITB_2   ="Use one-on-one counseling to try to quit smoking"
      CQUITB_3   =
"Use a stop smoking clinic, class, or support group to try to quit smoking"
      QWANT      ="Like to completely quit smoking"
      ECIGEV1    ="Ever used electronic cigarettes (e-cig), even once"
      ECIGCUR1   ="E-cig freq: every day/some days/not at all"
      ECIG30D    ="Number of days used e-cigarettes, past 30 days"
      CIGAREV    =
"Ever smoked a regular cigar, cigarillo, or little filtered cigar, even once"
      CIGEV501   ="Ever smoked 50 cigars, cigarillos, or little filtered cigars"
      CIGCUR1    =
"Smoke freq:every day/some days/not at all-cigars,cigarillos,or lil’ filtered ci
g"
      CIG30D1    =
"Number of days smoked cigar, cigarillo, or little filtered cigar, past 30 days"
      PIPEV1     =
"Ever smoked pipe filled w/tobacco – either pipe,water pipe,or hookah,even once"
      PIPECUR1   =
"Smoke freq: every day/some days/not at all – either pipes,water pipes,or hookah
s"
      SMKLSTOB   ="Ever used smokeless tobacco products, even once"
      SMKLS20    ="Ever used smokeless tobacco products 20 times in entire life"
      SMKLSCUR   ="Smokeless tobacco freq: everyday/some days/not at all"
      SMKLS30D   =
"Number days used chewing tobacco,snuff,dip,snus,or dissolv’ tobacco,past 30 day
s"
      SMKLBRND   ="Smokeless tobacco brand used most often, past 30 days"
      MDTOB3     =
"Has dr,dentist,otr profess’ advised quit smking/using otr kinds of tob,past 12 
m"
      HPTOB31    =
"Health profess’ advised quit smking/using otr kinds of tob in past 12 m, Doctor
"
      HPTOB32    =
"Health profess’ advised quit smking/using otr kinds of tob in past 12 m, dentis
t"
      HPTOB33    =
"Health profess’ advised quit smking/using otr kinds of tob in past 12 m, nurse"
      HPTOB34    =
"Hth profess’ advised quit smking/using otr kinds tob past 12 m, dental hygienis
t"
      HPTOB35    =
"Hlth profess’ advised quit smking/using otr kinds of tob past 12 m, otr hlt pro
f"
      LIVEBTH    ="Had live birth in past 5 years"
      SMKPREG    ="Smoking when became pregnant with last child"
      SMKLST     ="Smoke any time during pregnancy with last child"
      QUTWK      ="Quit smoking for 7+ days during pregnancy with last child"
      MTHQUIT    ="Month of pregnancy quit smoking for 7+ days"
      STSMOK     ="Start smoking again during pregnancy"

      /* NAF LABELS */

      SUN1HR     ="In sun 1 hr, effect on skin"
      SUNTAN     ="In sun a long time, effect on skin"
      SUN1_SHA   ="Stay in shade on warm sunny day"
      SUN1_CAP   ="Wear baseball cap/visor on warm sunny day"
      SUN_HAT1   ="Wear wide-brimmed hat on warm sunny day"
      SUN2_LGS   ="Wear long sleeved shirt on warm sunny day"
      SUN2_LGP   ="Wear long clothing to ankles on warm sunny day"
      SUN2_SCR   ="Use sunscreen on warm sunny day"
      SPF        ="SPF of sunscreen used most often"
      SPFSCALE   ="SPF number of usual sunscreen"
      NBURN      ="Number of times sunburned during past 12 months"
      SNEVER     ="Ever used an indoor tanning device"
      SNONCE     ="Used indoor tanning device during past 12 months"
      SNNUM1     ="Number of times used tanning device during past 12 months"
      SNPROB     ="Skin problem from indoor tanning device"
      SNPRTYP    ="Type of skin problem from indoor tanning device"
      SNPRTYP1   ="Sunburn from indoor tanning device"
      SNPRTYP2   ="Rash from indoor tanning device"
      SNPRTYP3   ="Skin infection from indoor tanning device"
      SNPRTYP4   ="Other problem from indoor tanning device"
      STP12M     ="Used sunless tanning product in past 12 months"
      SPR12M     ="Used spray-on tan at a tanning salon"
      SKNX       ="Ever had skin cancer exam"
      RSKX1_MT   ="Month of most recent skin exam"
      RSKX1YR    ="Year of most recent skin exam"
      RSKX1N     ="Time ago date of most recent skin exam: # of units"
      RSKX1T     ="Time ago date of most recent skin exam: Time unit"
      RSKX2      ="Most recent skin exam, time categories"
      RSKX3A     ="Most recent skin exam, time categories (using 2005 method)"
      RSKX3B     ="Most recent skin exam, time categories (using 2000 method)"
      SKINREAS   ="Main reason for most recent skin exam"
      MENSTAGE   ="Age at first menstrual cycle"
      MENSTILL   ="Still have menstrual cycles"
      MENLAST    ="Time of last menstrual cycle"
      BIRTHEV    ="Ever gave birth to live born infant"
      NUMBIRTH   ="Total number of live births"
      BRTHAGE    ="Age when first child was born"
      BIRTHAG3   ="Year first child born"
      PAPHAD1    ="Ever had Pap smear/Pap test"
      PAPFRST1   ="Age when had first Pap test"
      PAP6YR1    ="Number of Pap tests, last 6 years"
      RPAP1_M1   ="Month of most recent Pap test"
      RPAP1Y1    ="Year of most recent Pap test"
      RPAP1N1    ="Time ago date of most recent Pap test: # of units"
      RPAP1T1    ="Time ago date of most recent Pap test:  Time unit"
      RPAP21     ="Most recent Pap test, time categories"
      RPAP3A1    ="Most recent Pap test, time categories (using 2005 method)"
      RPAP3B1    ="Most recent Pap test, time categories (using 2000 method)"
      HPVHRD     ="Ever heard of HPV"
      HPVPAP     ="Had HPV test with Pap test"
      PAPREA2    ="Main reason had Pap/Pap or HPV"
      PAPABN3    ="Had abnormal Pap test results in last 3 years"
      PAPNOT2    ="Most important reason never had Pap or HPV test"
      MDRECP1    ="Doctor recommended Pap test"
      PAPHPVPY   ="Paid for Pap or HPV test out of pocket"
      HYST       ="Ever had a hysterectomy"
      RHYS1_MT   ="Month of hysterectomy"
      RHYS1YR    ="Year of hysterectomy"
      RHYS1N     ="Time ago date of hysterectomy: # of units"
      RHYS1T     ="Time ago date of hysterectomy: Time unit"
      RHYS2      ="Date of hysterectomy, time categories"
      OVARIES    ="Had both ovaries removed"
      OVARAGE    ="Age when both ovaries were removed"
      CBEHAD     ="Ever had a breast exam"
      RCBE1_MT   ="Month of most recent breast exam"
      RCBE1YR    ="Year of most recent breast exam"
      RCBE1N     ="Time ago date of most recent breast exam: # of units"
      RCBE1T     ="Time ago date of most recent breast exam: Time unit"
      RCBE2      ="Most recent breast exam, time categories"
      RCBE3A     ="Most recent breast exam, time categories (using 2005 method)"
      RCBE3B     ="Most recent breast exam, time categories (using 2000 method)"
      MAMHAD     ="Ever had a mammogram"
      MAM6YR     ="Number of mammograms in last 6 years"
      RMAM1_MT   ="Month of most recent mammogram"
      RMAM1YR    ="Year of most recent mammogram"
      RMAM1N     ="Time ago date of most recent mammogram: # of units"
      RMAM1T     ="Time ago date of most recent mammogram: Time unit"
      RMAM2      ="Most recent mammogram, time categories"
      RMAM3A     ="Most recent mammogram, time categories (using 2005 method)"
      RMAM3B     ="Most recent mammogram, time categories (using 2000 method)"
      MAMPAY     ="Paid for mammogram out of pocket"
      MAMREAS    ="Main reason for most recent mammogram"
      MDRECMAM   ="Doctor recommended mammogram"
      MAMDNBR    ="Informed that mammogram has dense breast tissue"
      MAMABN1    ="Recommended to have more tests after most recent mammogram"
      MFOLLOW0   ="No follow up tests to mammogram"
      MFOLLO01   ="Ultrasound follow up test to mammogram"
      MFOLLO02   ="Breast MRI follow up test to mammogram"
      MFOLLO03   ="Additional mammogram follow up tests to mammogram"
      MFOLLO04   ="Biopsy follow up tests to mammogram"
      MFOLLO05   ="Other tests as follow up tests to mammogram"
      MNOTFOL1   ="Did not follow recommendation"
      MAMMODE    ="Mode of previous question"
      MAMCAN1    ="Additional tests indicated cancer"
      LUMPEV2    ="Had non-cancerous breast lump removed"
      LUMPNUM2   ="Total number of biopsies"
      CHESTX     ="Had a chest x-ray in last 12 months"
      CHESTREA   =
"Chest x-ray done in last 12 months for lung cancer/some other reason"
      CATEVER    ="Had a CT/CAT scan"
      CATCHST1   ="Had CT/CAT scan of chest"
      CATLUNG1   ="Cat scan to check for lung cancer"
      CATWHEN    ="Time of CT/CAT scan to check for lung cancer"
      CATNUM     =
"Number of CT/CAT scan to check for lung cancer in past 3 years"
      CATNEXT    ="Time of next CT/CAT scan to check for lung cancer"
      ASPIRIN    ="Take Aspirin, Bayer, Bufferin, or Excedrin regularly"
      ASPIR3M    ="Have taken these medications regularly for last 3 months"
      ADVIL      =
"Take Advil, Ibuprofen, Motrin, Nuprin, Aleve, Naprosyn, Naproxen, or Celebrex r
e"
      ADVIL3M    ="Have taken these medications regularly for last 3 months"
      ACETOCT    ="Take over the counter medications containing acetaminophen"
      ACETOC3M   =
"Take over the counter medications containing acetaminophen regularly"
      ACETPR     ="Take prescription pain medications containing acetaminophen"
      ACETPR3M   ="Take prescription acetaminophen regularly for three months"
      PROPECIA   ="Take Propecia, Proscar, or Finasteride regularly"
      PROPMTHS   =
"Have taken Propecia, Proscar, or Finasteride regularly for last 3 months"
      PROPREAS   ="Main reason for taking Propecia, Proscar or Finasteride"
      MEDHRT1    ="Currently taking HRT"
      HRTEVER    ="Ever taken HRT"
      HRTSTOP    ="Time since stopped using HRT"
      MEDTAMX1   ="Currently taking tamoxifen"
      TAMMAIN    ="Main reason taking tamoxifen"
      MEDRALX1   ="Currently taking raloxifene"
      RALXREAS   ="Main reason taking raloxifene"
      MEDBC1     ="Currently taking birth control pills, implants, shots"
      PSAHAD     ="Ever had a PSA test"
      RPSA1_MT   ="Month of most recent PSA test"
      RPSA1YR    ="Year of most recent PSA test"
      RPSA1N     ="Time ago date of most recent PSA test: # of units"
      RPSA1T     ="Time ago date of most recent PSA test: Time unit"
      RPSA2      ="Most recent PSA test, time categories"
      RPSA3A     ="Most recent PSA test, time categories (using 2005 method)"
      RPSA3B     ="Most recent PSA test, time categories (using 2000 method)"
      PSAREAS    ="Main reason for most recent PSA test"
      PSASUGG    ="Who suggested PSA test"
      PSA5YR     ="Number of PSA tests in last 5 years"
      PSAADV     ="Doctor talked to you about advantages of PSA test"
      PSADISAV   ="Doctor talked to you about disadvantages of PSA test"
      PSAEXP     =
"Doctor told you some experts disagree about whether men should have PSA tests"
      COLDIS     ="Discussed test for colon cancer"
      COLHAD     ="Ever had a colonoscopy"
      COL_MT     ="Month of most recent colonoscopy"
      COLYR      ="Year of most recent colonoscopy"
      COLN       ="Time ago date of most recent colonoscopy: # of units"
      COLT       ="Time ago date of most recent colonoscopy: Time unit"
      COL2       ="Most recent colonoscopy, time categories"
      COL3A      ="Most recent colonoscopy, time categories (using 2005 method)"
      COL3B      ="Most recent colonoscopy, time categories (using 2000 method)"
      COLREAS    ="Main reason for most recent colonoscopy"
      COLPAY     ="Amount paid out of pocket for recent colonoscopy"
      SIGHAD     ="Ever had a Sigmoidoscopy"
      SIG_MT     ="Month of most recent Sigmoidoscopy"
      SIGYR      ="Year of most recent Sigmoidoscopy"
      SIGN       ="Time ago date of most recent Sigmoidoscopy: # of units"
      SIGT       ="Time ago date of most recent Sigmoidoscopy: Time unit"
      SIG2       ="Most recent Sigmoidoscopy, time categories"
      SIG3A      =
"Most recent Sigmoidoscopy, time categories (using 2005 method)"
      SIG3B      =
"Most recent Sigmoidoscopy, time categories (using 2000 method)"
      SIGREAS    ="Main reason for most recent Sigmoidoscopy"
      CTHEARD    ="Ever heard of CT colonography or virtual colonoscopy"
      CTHADEV    ="Ever had a CT colonography or virtual colonoscopy"
      CT_MT      ="Month of most recent CT colonography or virtual colonoscopy"
      CTYR       ="Year of most recent CT colonography or virtual colonoscopy"
      CTN        =
"Time ago date of most recent CT colonography or virtual colonoscopy: # of units
"
      CTT        =
"Time ago date of most recent CT colonography or virtual colonoscopy: Time unit"
      CT2        =
"Most recent CT colonography or virtual colonoscopy, time categories"
      CT3A       =
"Most recent CT colonography or virtual colonoscopy, time categories (using 2005
"
      CT3B       =
"Most recent CT colonography or virtual colonoscopy, time categories (using 2000
"
      CTREAS     =
"Main reason for most recent CT colonography or virtual colonoscopy"
      POLYP      ="Doctor told you that you had polyps, past 10 years"
      COLTOLD    ="Doctor told about blood stool or occult tests"
      COLGOOD    ="Blood in the stool good test for colon cancer"
      HFOBHAD1   ="Had blood stool test using home test kit"
      RHFO2_MT   ="Month of last home blood stool or FIT test"
      RHFO2YR    ="Year of last home blood stool or FIT test"
      RHFO2N     ="Time (number format) since last home blood stool or FIT test"
      RHFO2T     ="Time period since last home blood stool or FIT test"
      RHFO2      ="Most recent home blood stool test, time categories"
      RHFOB3A    =
"Most recent home blood stool test, time categories (using 2005 method)"
      RHFOB3B    =
"Most recent home blood stool test, time categories (using 2000 method)"
      HFOBREA2   ="Main reason for home blood stool or FIT test"
      FOBHAD1    ="Had blood stool test collected during doctor office visit"
      RFOB2_MT   ="Month of most recent office blood stool test"
      RFOB2YR    ="Year of most recent office blood stool test"
      RFOB2N     =
"Time ago date of most recent office blood stool test: # of units"
      RFOB2T     =
"Time ago date of most recent office blood stool test: Time unit"
      RFOB2      ="Most recent office blood stool test, time categories"
      ROFOB3A    =
"Most recent office blood stool test, time categories (using 2005 method)"
      ROFOB3B    =
"Most recent office blood stool test, time categories (using 2000 method)"
      RFOBRES1   ="Main reason for office blood stool or FIT test"
      COLPROB1   ="Doctor recommend test for colon or rectum problems"
      COLKIN1    ="Recommended stool blood test/fecal occult blood test"
      COLKIN2    ="Recommended Sigmoidoscopy"
      COLKIN3    ="Recommended colonoscopy"
      COLKIN4    ="Recommended CT colonography/virtual colonoscopy"
      COLKIN5    ="Recommended other test"

      /* NAG LABELS */

      GCEVER     ="Ever had genetic counseling"
      GCMREAS    ="Main reason for genetic counseling"
      GCBREAST   ="Genetic counseling for breast cancer"
      GCOVRN     ="Genetic counseling for ovarian cancer"
      GCCOLON    ="Genetic counseling for colon/rectal cancer"
      GCANOTH    ="Genetic counseling for other cancer"
      GTPOSS1    ="Discussed genetic test with MD"
      GTADVIS1   ="Advised to have genetic test for cancer"
      GTGRISK1   ="Had genetic test for cancer risk"
      GTBRE1     ="Had genetic test for breast cancer risk"
      GTOVA1     ="Had genetic test for ovarian cancer risk"
      GTCOL1     ="Had genetic test for colon or rectal cancer risk"
      GTOTH1     ="Had genetic test for other cancer risk"
      GTRK_MT1   ="Month of last genetic test"
      GTRK_YR1   ="Year of last genetic test"
      GTRSKN1    ="Time ago date of genetic test: # of units"
      GTRSKT1    ="Time ago date of genetic test: Time unit"
      GTRSK2     ="How long since genetic testing (categories provided)"
      GTCCLOM    ="Risk of colon/rectal cancer compared to average man/woman"
      GTCBOM     ="Risk of breast cancer compared to average woman"

      /* NAH LABELS */

      FHFCAN     ="Biological father ever have cancer"
      FHFTYP10   ="Father had kidney cancer"
      FHFTYP12   ="Father had leukemia"
      FHFTYP14   ="Father had lung cancer"
      FHFTYP15   ="Father had lymphoma"
      FHFTYP16   ="Father had melanoma"
      FHFTYP20   ="Father had prostate cancer"
      FHFTYP22   ="Father had skin (non-melanoma) cancer"
      FHFTYP23   ="Father had skin (DK what kind) cancer"
      FHFTYP25   ="Father had stomach cancer"
      FHFTYP26   ="Father had testicular cancer"
      FHFTYP28   ="Father had thyroid cancer"
      FHFTYP30   ="Father had other kind of cancer"
      FHFTYP32   ="Father had colorectal cancer"
      FHFTYP33   ="Father had head and neck cancer"
      FHFAGE10   ="Father <50 when diagnosed with kidney cancer"
      FHFAGE12   ="Father <50 when diagnosed with leukemia"
      FHFAGE14   ="Father <50 when diagnosed with lung cancer"
      FHFAGE15   ="Father <50 when diagnosed with lymphoma"
      FHFAGE16   ="Father <50 when diagnosed with melanoma"
      FHFAGE20   ="Father <50 when diagnosed with prostate cancer"
      FHFAGE22   ="Father <50 when diagnosed with skin (non-melanoma) cancer"
      FHFAGE23   ="Father <50 when diagnosed with skin (DK what kind) cancer"
      FHFAGE25   ="Father <50 when diagnosed with stomach cancer"
      FHFAGE26   ="Father <50 when diagnosed with testicular cancer"
      FHFAGE28   ="Father <50 when diagnosed with thyroid cancer"
      FHFAGE30   ="Father <50 when diagnosed with other kind of cancer"
      FHFAGE32   ="Father <50 when diag colorectal cancer"
      FHFAGE33   ="Father <50 when diag head and neck cancer"
      FHMCAN     ="Biological mother ever have cancer"
      FHMTYP5    ="Mother had breast cancer"
      FHMTYP6    ="Mother had cervical cancer"
      FHMTYP10   ="Mother had kidney cancer"
      FHMTYP12   ="Mother had leukemia"
      FHMTYP14   ="Mother had lung cancer"
      FHMTYP15   ="Mother had lymphoma"
      FHMTYP16   ="Mother had melanoma"
      FHMTYP18   ="Mother had ovarian cancer"
      FHMTYP22   ="Mother had skin (non-melanoma) cancer"
      FHMTYP23   ="Mother had skin (DK what kind) cancer"
      FHMTYP25   ="Mother had stomach cancer"
      FHMTYP28   ="Mother had thyroid cancer"
      FHMTYP29   ="Mother had uterine cancer"
      FHMTYP30   ="Mother had other kind of cancer"
      FHMTYP32   ="Mother had colorectal cancer"
      FHMTYP33   ="Mother had head and neck cancer"
      FHMAGE05   ="Mother <50 when diagnosed with breast cancer"
      FHMAGE06   ="Mother <50 when diagnosed with cervical cancer"
      FHMAGE10   ="Mother <50 when diagnosed with kidney cancer"
      FHMAGE12   ="Mother <50 when diagnosed with leukemia"
      FHMAGE14   ="Mother <50 when diagnosed with lung cancer"
      FHMAGE15   ="Mother <50 when diagnosed with lymphoma"
      FHMAGE16   ="Mother <50 when diagnosed with melanoma"
      FHMAGE18   ="Mother <50 when diagnosed with ovarian cancer"
      FHMAGE22   ="Mother <50 when diagnosed with skin (non-melanoma) cancer"
      FHMAGE23   ="Mother <50 when diagnosed with skin (DK what kind) cancer"
      FHMAGE25   ="Mother <50 when diagnosed with stomach cancer"
      FHMAGE28   ="Mother <50 when diagnosed with thyroid cancer"
      FHMAGE29   ="Mother <50 when diagnosed with uterine cancer"
      FHMAGE30   ="Mother <50 when diagnosed with other kind of cancer"
      FHMAGE32   ="Mother <50 when diagnosed with colorectal cancer"
      FHMAGE33   ="Mother <50 when diagnosed with head and neck cancer"
      FHB_NUM    ="Number of full brothers"
      FHB_CAN    ="Number of full brothers who ever had cancer"
      FHBTYP10   ="Brother/brothers had kidney cancer"
      FHBTYP12   ="Brother/brothers had leukemia"
      FHBTYP14   ="Brother/brothers had lung cancer"
      FHBTYP15   ="Brother/brothers had lymphoma"
      FHBTYP16   ="Brother/brothers had melanoma"
      FHBTYP20   ="Brother/brothers had prostate cancer"
      FHBTYP22   ="Brother/brothers had skin (non-melanoma) cancer"
      FHBTYP23   ="Brother/brothers had skin (DK what kind) cancer"
      FHBTYP25   ="Brother/brothers had stomach cancer"
      FHBTYP26   ="Brother/brothers had testicular cancer"
      FHBTYP28   ="Brother/brothers had thyroid cancer"
      FHBTYP30   ="Brother/brothers had other kind of cancer"
      FHBTYP32   ="Brother/brothers had colorectal cancer"
      FHBTYP33   ="Brother/brothers had head and neck cancer"
      FB_MAN10   ="Number of brothers diagnosed with kidney cancer"
      FB_MAN12   ="Number of brothers diagnosed with leukemia"
      FB_MAN14   ="Number of brothers diagnosed with lung cancer"
      FB_MAN15   ="Number of brothers diagnosed with lymphoma"
      FB_MAN16   ="Number of brothers diagnosed with melanoma"
      FB_MAN20   ="Number of brothers diagnosed with prostate cancer"
      FB_MAN22   ="Number of brothers diagnosed with skin (non-melanoma) cancer"
      FB_MAN23   ="Number of brothers diagnosed with skin (DK what kind) cancer"
      FB_MAN25   ="Number of brothers diagnosed with stomach cancer"
      FB_MAN26   ="Number of brothers diagnosed with testicular cancer"
      FB_MAN28   ="Number of brothers diagnosed with thyroid cancer"
      FB_MAN30   ="Number of brothers diagnosed with other kind of cancer"
      FB_MAN32   ="Number of brothers diagnosed with colorectal cancer"
      FB_MAN33   ="Number of brothers diagnosed with head and neck cancer"
      FB_AGE10   ="Number of brothers <50 when diagnosed with kidney cancer"
      FB_AGE12   ="Number of brothers <50 when diagnosed with leukemia"
      FB_AGE14   ="Number of brothers <50 when diagnosed with lung cancer"
      FB_AGE15   ="Number of brothers <50 when diagnosed with lymphoma"
      FB_AGE16   ="Number of brothers <50 when diagnosed with melanoma"
      FB_AGE20   ="Number of brothers <50 when diagnosed with prostate cancer"
      FB_AGE22   =
"Number of brothers <50 when diagnosed with skin (non-melanoma) cancer"
      FB_AGE23   =
"Number of brothers <50 when diagnosed with skin (DK what kind) cancer"
      FB_AGE25   ="Number of brothers <50 when diagnosed with stomach cancer"
      FB_AGE26   ="Number of brothers <50 when diagnosed with testicular cancer"
      FB_AGE28   ="Number of brothers <50 when diagnosed with thyroid cancer"
      FB_AGE30   =
"Number of brothers <50 when diagnosed with other kind of cancer"
      FB_AGE32   ="Number of brothers <50 when diagnosed with colorectal cancer"
      FB_AGE33   =
"Number of brothers <50 when diagnosed with head and neck cancer"
      FHS_NUM    ="Number of full sisters"
      FHS_CAN    ="Number of full sisters who ever had cancer"
      FHSTYP5    ="Sister/sisters had breast cancer"
      FHSTYP6    ="Sister/sisters had cervical cancer"
      FHSTYP10   ="Sister/sisters had kidney cancer"
      FHSTYP12   ="Sister/sisters had leukemia"
      FHSTYP14   ="Sister/sisters had lung cancer"
      FHSTYP15   ="Sister/sisters had lymphoma"
      FHSTYP16   ="Sister/sisters had melanoma"
      FHSTYP18   ="Sister/sisters had ovarian cancer"
      FHSTYP22   ="Sister/sisters had skin (non-melanoma) cancer"
      FHSTYP23   ="Sister/sisters had skin (DK what kind) cancer"
      FHSTYP25   ="Sister/sisters had stomach cancer"
      FHSTYP28   ="Sister/sisters had thyroid cancer"
      FHSTYP29   ="Sister/sisters had uterine cancer"
      FHSTYP30   ="Sister/sisters had other kind of cancer"
      FHSTYP32   ="Sister/sisters had colorectal cancer"
      FHSTYP33   ="Sister/sisters had head and neck cancer"
      FS_MAN05   ="Number of sisters diagnosed with breast cancer"
      FS_MAN06   ="Number of sisters diagnosed with cervical cancer"
      FS_MAN10   ="Number of sisters diagnosed with kidney cancer"
      FS_MAN12   ="Number of sisters diagnosed with leukemia"
      FS_MAN14   ="Number of sisters diagnosed with lung cancer"
      FS_MAN15   ="Number of sisters diagnosed with lymphoma"
      FS_MAN16   ="Number of sisters diagnosed with melanoma"
      FS_MAN18   ="Number of sisters diagnosed with ovarian cancer"
      FS_MAN22   ="Number of sisters diagnosed with skin (non-melanoma) cancer"
      FS_MAN23   ="Number of sisters diagnosed with skin (DK what kind) cancer"
      FS_MAN25   ="Number of sisters diagnosed with stomach cancer"
      FS_MAN28   ="Number of sisters diagnosed with thyroid cancer"
      FS_MAN29   ="Number of sisters diagnosed with uterine cancer"
      FS_MAN30   ="Number of sisters diagnosed with other kind of cancer"
      FS_MAN32   ="Number of sisters diagnosed with colorectal cancer"
      FS_MAN33   ="Number of sisters diagnosed with head and neck cancer"
      FS_AGE05   ="Number of sisters <50 when diagnosed with breast cancer"
      FS_AGE06   ="Number of sisters<50 when diagnosed with cervical"
      FS_AGE10   ="Number of sisters <50 when diagnosed with kidney cancer"
      FS_AGE12   ="Number of sisters <50 when diagnosed with leukemia"
      FS_AGE14   ="Number of sisters <50 when diagnosed with lung cancer"
      FS_AGE15   ="Number of sisters<50 when diagnosed with"
      FS_AGE16   ="Number of sisters<50 when diagnosed with"
      FS_AGE18   ="Number of sisters <50 when diagnosed with ovarian cancer"
      FS_AGE22   =
"Number of sisters <50 when diagnosed with skin (non-melanoma) cancer"
      FS_AGE23   ="Number of sisters<50 when diagnosed with skin (DK what kind)"
      FS_AGE25   ="Number of sisters <50 when diagnosed with stomach cancer"
      FS_AGE28   ="Number of sisters <50 when diagnosed with thyroid cancer"
      FS_AGE29   ="Number of sisters<50 when diagnosed with uterine"
      FS_AGE30   =
"Number of sisters <50 when diagnosed with other kind of cancer"
      FS_AGE32   ="Number of sisters <50 when diagnosed colorectal cancer"
      FS_AGE33   ="Number of sisters <50 when diagnosed head and neck cancer"
      FHN_CAN    ="Number of sons who ever had cancer"
      FHNTYP10   ="Son/sons had kidney cancer"
      FHNTYP12   ="Son/sons had leukemia"
      FHNTYP14   ="Son/sons had lung cancer"
      FHNTYP15   ="Son/sons had lymphoma"
      FHNTYP16   ="Son/sons had melanoma"
      FHNTYP20   ="Son/sons had prostate cancer"
      FHNTYP22   ="Son/sons had skin (non-melanoma) cancer"
      FHNTYP23   ="Son/sons had skin (DK what kind) cancer"
      FHNTYP25   ="Son/sons had stomach cancer"
      FHNTYP26   ="Son/sons had testicular cancer"
      FHNTYP28   ="Son/sons had thyroid cancer"
      FHNTYP30   ="Son/sons had other kind of cancer"
      FHNTYP32   ="Son/sons had colorectal cancer"
      FHNTYP33   ="Son/sons had head and neck cancer"
      FN_MAN10   ="Number of sons diagnosed with kidney cancer"
      FN_MAN12   ="Number of sons diagnosed with leukemia"
      FN_MAN14   ="Number of sons diagnosed with lung cancer"
      FN_MAN15   ="Number of sons diagnosed with lymphoma"
      FN_MAN16   ="Number of sons diagnosed with melanoma"
      FN_MAN20   ="Number of sons diagnosed with prostate cancer"
      FN_MAN22   ="Number of sons diagnosed with skin (non-melanoma) cancer"
      FN_MAN23   ="Number of sons diagnosed with skin (DK what kind) cancer"
      FN_MAN25   ="Number of sons diagnosed with stomach cancer"
      FN_MAN26   ="Number of sons diagnosed with testicular cancer"
      FN_MAN28   ="Number of sons diagnosed with thyroid cancer"
      FN_MAN30   ="Number of sons diagnosed with other kind of cancer"
      FN_MAN32   ="Number of sons diagnosed colorectal cancer"
      FN_MAN33   ="Number of sons diagnosed head and neck cancer"
      FN_AGE10   ="Number of sons <50 when diagnosed with kidney cancer"
      FN_AGE12   ="Number of sons <50 when diagnosed with leukemia"
      FN_AGE14   ="Number of sons <50 when diagnosed with lung cancer"
      FN_AGE15   ="Number of sons<50 when diagnosed with"
      FN_AGE16   ="Number of sons<50 when diagnosed with"
      FN_AGE20   ="Number of sons <50 when diagnosed with prostate cancer"
      FN_AGE22   =
"Number of sons <50 when diagnosed with skin (non-melanoma) cancer"
      FN_AGE23   ="Number of sons<50 when diagnosed with skin (DK what kind)"
      FN_AGE25   ="Number of sons <50 when diagnosed with stomach cancer"
      FN_AGE26   ="Number of sons<50 when diagnosed with testicular"
      FN_AGE28   ="Number of sons <50 when diagnosed with thyroid cancer"
      FN_AGE30   ="Number of sons <50 when diagnosed with other kind of cancer"
      FN_AGE32   ="Number of sons <50 when diagnosed with colorectal cancer"
      FN_AGE33   ="Number of sons <50 when diagnosed with head and neck cancer"
      FHD_CAN    ="Number of daughters who ever had cancer"
      FHDTYP5    ="Daughter/daughters had breast cancer"
      FHDTYP6    ="Daughter/daughters had cervical cancer"
      FHDTYP10   ="Daughter/daughters had kidney cancer"
      FHDTYP12   ="Daughter/daughters had leukemia"
      FHDTYP14   ="Daughter/daughters had lung cancer"
      FHDTYP15   ="Daughter/daughters had lymphoma"
      FHDTYP16   ="Daughter/daughters had melanoma"
      FHDTYP18   ="Daughter/daughters had ovarian cancer"
      FHDTYP22   ="Daughter/daughters had skin (non-melanoma) cancer"
      FHDTYP23   ="Daughter/daughters had skin (DK what kind) cancer"
      FHDTYP25   ="Daughter/daughters had stomach cancer"
      FHDTYP28   ="Daughter/daughters had thyroid cancer"
      FHDTYP29   ="Daughter/daughters had uterine cancer"
      FHDTYP30   ="Daughter/daughters had other kind of cancer"
      FHDTYP32   ="Daughter/daughters had colorectal cancer"
      FHDTYP33   ="Daughter/daughters had head and neck cancer"
      FD_MAN05   ="Number of daughters diagnosed with breast cancer"
      FD_MAN06   ="Number of daughters diagnosed with cervical cancer"
      FD_MAN10   ="Number of daughters diagnosed with kidney cancer"
      FD_MAN12   ="Number of daughters diagnosed with leukemia"
      FD_MAN14   ="Number of daughters diagnosed with lung cancer"
      FD_MAN15   ="Number of daughters diagnosed with lymphoma"
      FD_MAN16   ="Number of daughters diagnosed with melanoma"
      FD_MAN18   ="Number of daughters diagnosed with ovarian cancer"
      FD_MAN22   ="Number of daughters diagnosed with skin (non-melanoma) cancer
"
      FD_MAN23   ="Number of daughters diagnosed with skin (DK what kind) cancer
"
      FD_MAN25   ="Number of daughters diagnosed with stomach cancer"
      FD_MAN28   ="Number of daughters diagnosed with thyroid cancer"
      FD_MAN29   ="Number of daughters diagnosed with uterine cancer"
      FD_MAN30   ="Number of daughters diagnosed with other kind of cancer"
      FD_MAN32   ="Number of daughters diagnosed with colorectal cancer"
      FD_MAN33   ="Number of daughters diagnosed with head and neck cancer"
      FD_AGE05   ="Number of daughters <50 when diagnosed with breast cancer"
      FD_AGE06   ="Number of daughters<50 when diagnosed with cervical"
      FD_AGE10   ="Number of daughters<50 when diagnosed with kidney"
      FD_AGE12   ="Number of daughters<50 when diagnosed with"
      FD_AGE14   ="Number of daughters<50 when diagnosed with lung"
      FD_AGE15   ="Number of daughters<50 when diagnosed with"
      FD_AGE16   ="Number of daughters<50 when diagnosed with"
      FD_AGE18   ="Number of daughters<50 when diagnosed with ovarian"
      FD_AGE22   =
"Number of daughters<50 when diagnosed with skin (non-melanoma)"
      FD_AGE23   =
"Number of daughters<50 when diagnosed with skin (DK what kind)"
      FD_AGE25   ="Number of daughters<50 when diagnosed with stomach"
      FD_AGE28   ="Number of daughters<50 when diagnosed with thyroid"
      FD_AGE29   ="Number of daughters<50 when diagnosed with uterine"
      FD_AGE30   ="Number of daughters<50 when diagnosed with other kind of"
      FD_AGE32   ="Number of daughters <50 when diagnosed with colorectal cancer
"
      FD_AGE33   =
"Number of daughters <50 when diagnosed with head and neck cancer"
      FHS_DBR    =
"Number of second-degree  relatives diagnosed with breast cancer"
      FHS_DBN    =
"Number of second-degree relatives <50 when diagnosed with breast cancer"
      FHS_DOV    =
"Number of second-degree  relatives diagnosed with ovarian cancer"
   ;

   * ASSOCIATE VARIABLES WITH FORMAT VALUES;
   *    (PUT ASTERISK (*) BEFORE WORD "FORMAT"
        IN NEXT STATEMENT TO PREVENT FORMAT
        ASSOCIATIONS BEING STORED WITH DATA SET);
   FORMAT

      /* IDN FORMAT ASSOCIATIONS */

      RECTYPE   CAP001X.   SRVY_YR   CAP002X.   HHX       $GROUPC.
      INTV_QRT  CAP004X.   INTV_MON  CAP005X.   WTIA_SA   GROUPN.
      WTFA_SA   GROUPN.

      /* UCF FORMAT ASSOCIATIONS */

      REGION    CAP012X.

      /* FID FORMAT ASSOCIATIONS */

      R_MARITL  CAP013X.

      /* NAC FORMAT ASSOCIATIONS */

      SPSPEAK   CAP014X.   CEREALNO  CAP015X.   CEREALTP  CAP016X.
      CERTYNR   CAP017X.   CERTYP2   CAP018X.   CERTY3NR  CAP017X.
      MILKNO    CAP015X.   MILKTP    CAP016X.   MILKTYP   CAP022X.
      SODANO    CAP015X.   SODATP    CAP016X.   FRJUICNO  CAP015X.
      FRJUICTP  CAP016X.   COFFEEN1  CAP015X.   COFFEET1  CAP016X.
      SPORDRNO  CAP015X.   SPORDRTP  CAP016X.   FRTDRNO   CAP015X.
      FRTDRTP   CAP016X.   FRUITNO   CAP015X.   FRUITTP   CAP016X.
      SALADNO   CAP015X.   SALADTP   CAP016X.   FRIESNO   CAP015X.
      FRIESTP   CAP016X.   POTATONO  CAP015X.   POTATOTP  CAP016X.
      BEANSNO   CAP015X.   BEANSTP   CAP016X.   BRRICENO  CAP015X.
      BRRICETP  CAP016X.   OVEGNO    CAP015X.   OVEGTP    CAP016X.
      SALSANO   CAP015X.   SALSATP   CAP016X.   PIZZANO   CAP015X.
      PIZZATP   CAP016X.   TOMSAUNO  CAP015X.   TOMSAUTP  CAP016X.
      CHEESENO  CAP015X.   CHEESETP  CAP016X.   REDMETNO  CAP015X.
      REDMETTP  CAP016X.   PROMETNO  CAP015X.   PROMETTP  CAP016X.
      BREADNO   CAP015X.   BREADTP   CAP016X.   CANDYNO   CAP015X.
      CANDYTP   CAP016X.   DONUTNO   CAP015X.   DONUTTP   CAP016X.
      COOKIENO  CAP015X.   COOKIETP  CAP016X.   ICECRNO   CAP015X.
      ICECRTP   CAP016X.   POPCNNO   CAP015X.   POPCNTP   CAP016X.
      VITMIN    CAP018X.   VITMULT   CAP018X.   VITMULD   CAP073X.
      CALCA     CAP018X.   CALCD     CAP073X.   VITD      CAP018X.
      VITDM     CAP073X.   VITDWHY   CAP078X.

      /* NAD FORMAT ASSOCIATIONS */

      AD11A     CAP079X.   AD12A     CAP073X.   AD13NO    CAP081X.
      AD13TP    CAP082X.   AD14A     CAP018X.   AD15A     CAP073X.
      AD16NO    CAP081X.   AD16TP    CAP082X.   PAHOME    CAP087X.
      PAWTHR    CAP088X.   PAROAD    CAP018X.   PASHOPS   CAP018X.
      PATRANS   CAP018X.   PAMOVIE   CAP018X.   PARELAX   CAP018X.
      PASIDEW   CAP018X.   PATRAFF   CAP018X.   PACRIME   CAP018X.
      PAANIMAL  CAP018X.

      /* NAE FORMAT ASSOCIATIONS */

      MENTHOLF  CAP098X.   NUMCIGA   CAP099X.   NUMCVAR   CAP100X.
      FQUITA_1  CAP018X.   FQUITA_2  CAP018X.   FQUITA_3  CAP018X.
      FQUITA_4  CAP018X.   FQUITA_5  CAP018X.   FQUITB_1  CAP018X.
      FQUITB_2  CAP018X.   FQUITB_3  CAP018X.   MENTHOL   CAP098X.
      CSQEV     CAP018X.   CQUITA_1  CAP018X.   CQUITA_2  CAP018X.
      CQUITA_3  CAP018X.   CQUITA_4  CAP018X.   CQUITA_5  CAP018X.
      CQUITB_1  CAP018X.   CQUITB_2  CAP018X.   CQUITB_3  CAP018X.
      QWANT     CAP018X.   ECIGEV1   CAP018X.   ECIGCUR1  CAP121X.
      ECIG30D   CAP073X.   CIGAREV   CAP018X.   CIGEV501  CAP018X.
      CIGCUR1   CAP121X.   CIG30D1   CAP073X.   PIPEV1    CAP018X.
      PIPECUR1  CAP121X.   SMKLSTOB  CAP018X.   SMKLS20   CAP018X.
      SMKLSCUR  CAP121X.   SMKLS30D  CAP073X.   SMKLBRND  CAP133X.
      MDTOB3    CAP018X.   HPTOB31   CAP135X.   HPTOB32   CAP135X.
      HPTOB33   CAP135X.   HPTOB34   CAP135X.   HPTOB35   CAP135X.
      LIVEBTH   CAP018X.   SMKPREG   CAP018X.   SMKLST    CAP018X.
      QUTWK     CAP018X.   MTHQUIT   CAP144X.   STSMOK    CAP145X.

      /* NAF FORMAT ASSOCIATIONS */

      SUN1HR    CAP146X.   SUNTAN    CAP147X.   SUN1_SHA  CAP148X.
      SUN1_CAP  CAP148X.   SUN_HAT1  CAP148X.   SUN2_LGS  CAP148X.
      SUN2_LGP  CAP148X.   SUN2_SCR  CAP148X.   SPF       CAP154X.
      SPFSCALE  CAP155X.   NBURN     CAP156X.   SNEVER    CAP018X.
      SNONCE    CAP018X.   SNNUM1    CAP081X.   SNPROB    CAP018X.
      SNPRTYP   CAP161X.   SNPRTYP1  CAP135X.   SNPRTYP2  CAP135X.
      SNPRTYP3  CAP135X.   SNPRTYP4  CAP135X.   STP12M    CAP018X.
      SPR12M    CAP018X.   SKNX      CAP018X.   RSKX1_MT  CAP169X.
      RSKX1YR   CAP170X.   RSKX1N    CAP073X.   RSKX1T    CAP172X.
      RSKX2     CAP173X.   RSKX3A    CAP174X.   RSKX3B    CAP174X.
      SKINREAS  CAP176X.   MENSTAGE  CAP177X.   MENSTILL  CAP018X.
      MENLAST   CAP179X.   BIRTHEV   CAP018X.   NUMBIRTH  CAP181X.
      BRTHAGE   CAP182X.   BIRTHAG3  CAP183X.   PAPHAD1   CAP018X.
      PAPFRST1  CAP073X.   PAP6YR1   CAP073X.   RPAP1_M1  CAP169X.
      RPAP1Y1   CAP170X.   RPAP1N1   CAP073X.   RPAP1T1   CAP172X.
      RPAP21    CAP191X.   RPAP3A1   CAP174X.   RPAP3B1   CAP174X.
      HPVHRD    CAP018X.   HPVPAP    CAP018X.   PAPREA2   CAP176X.
      PAPABN3   CAP197X.   PAPNOT2   CAP198X.   MDRECP1   CAP199X.
      PAPHPVPY  CAP200X.   HYST      CAP018X.   RHYS1_MT  CAP169X.
      RHYS1YR   CAP170X.   RHYS1N    CAP073X.   RHYS1T    CAP172X.
      RHYS2     CAP173X.   OVARIES   CAP018X.   OVARAGE   CAP081X.
      CBEHAD    CAP018X.   RCBE1_MT  CAP169X.   RCBE1YR   CAP170X.
      RCBE1N    CAP073X.   RCBE1T    CAP172X.   RCBE2     CAP173X.
      RCBE3A    CAP173X.   RCBE3B    CAP173X.   MAMHAD    CAP018X.
      MAM6YR    CAP073X.   RMAM1_MT  CAP169X.   RMAM1YR   CAP170X.
      RMAM1N    CAP073X.   RMAM1T    CAP172X.   RMAM2     CAP173X.
      RMAM3A    CAP173X.   RMAM3B    CAP173X.   MAMPAY    CAP200X.
      MAMREAS   CAP176X.   MDRECMAM  CAP199X.   MAMDNBR   CAP018X.
      MAMABN1   CAP018X.   MFOLLOW0  CAP135X.   MFOLLO01  CAP135X.
      MFOLLO02  CAP135X.   MFOLLO03  CAP135X.   MFOLLO04  CAP135X.
      MFOLLO05  CAP135X.   MNOTFOL1  CAP237X.   MAMMODE   CAP238X.
      MAMCAN1   CAP018X.   LUMPEV2   CAP240X.   LUMPNUM2  CAP073X.
      CHESTX    CAP018X.   CHESTREA  CAP243X.   CATEVER   CAP018X.
      CATCHST1  CAP245X.   CATLUNG1  CAP243X.   CATWHEN   CAP191X.
      CATNUM    CAP073X.   CATNEXT   CAP249X.   ASPIRIN   CAP018X.
      ASPIR3M   CAP018X.   ADVIL     CAP018X.   ADVIL3M   CAP018X.
      ACETOCT   CAP018X.   ACETOC3M  CAP018X.   ACETPR    CAP018X.
      ACETPR3M  CAP018X.   PROPECIA  CAP018X.   PROPMTHS  CAP018X.
      PROPREAS  CAP260X.   MEDHRT1   CAP018X.   HRTEVER   CAP018X.
      HRTSTOP   CAP263X.   MEDTAMX1  CAP018X.   TAMMAIN   CAP265X.
      MEDRALX1  CAP018X.   RALXREAS  CAP267X.   MEDBC1    CAP018X.
      PSAHAD    CAP018X.   RPSA1_MT  CAP169X.   RPSA1YR   CAP170X.
      RPSA1N    CAP073X.   RPSA1T    CAP172X.   RPSA2     CAP173X.
      RPSA3A    CAP173X.   RPSA3B    CAP173X.   PSAREAS   CAP176X.
      PSASUGG   CAP278X.   PSA5YR    CAP073X.   PSAADV    CAP018X.
      PSADISAV  CAP018X.   PSAEXP    CAP018X.   COLDIS    CAP018X.
      COLHAD    CAP018X.   COL_MT    CAP169X.   COLYR     CAP170X.
      COLN      CAP073X.   COLT      CAP288X.   COL2      CAP289X.
      COL3A     CAP289X.   COL3B     CAP289X.   COLREAS   CAP292X.
      COLPAY    CAP200X.   SIGHAD    CAP018X.   SIG_MT    CAP169X.
      SIGYR     CAP170X.   SIGN      CAP073X.   SIGT      CAP288X.
      SIG2      CAP289X.   SIG3A     CAP289X.   SIG3B     CAP289X.
      SIGREAS   CAP292X.   CTHEARD   CAP018X.   CTHADEV   CAP018X.
      CT_MT     CAP169X.   CTYR      CAP170X.   CTN       CAP073X.
      CTT       CAP288X.   CT2       CAP289X.   CT3A      CAP289X.
      CT3B      CAP289X.   CTREAS    CAP292X.   POLYP     CAP018X.
      COLTOLD   CAP018X.   COLGOOD   CAP018X.   HFOBHAD1  CAP018X.
      RHFO2_MT  CAP169X.   RHFO2YR   CAP170X.   RHFO2N    CAP073X.
      RHFO2T    CAP288X.   RHFO2     CAP289X.   RHFOB3A   CAP289X.
      RHFOB3B   CAP289X.   HFOBREA2  CAP176X.   FOBHAD1   CAP018X.
      RFOB2_MT  CAP169X.   RFOB2YR   CAP170X.   RFOB2N    CAP073X.
      RFOB2T    CAP288X.   RFOB2     CAP289X.   ROFOB3A   CAP331X.
      ROFOB3B   CAP331X.   RFOBRES1  CAP176X.   COLPROB1  CAP018X.
      COLKIN1   CAP135X.   COLKIN2   CAP135X.   COLKIN3   CAP135X.
      COLKIN4   CAP135X.   COLKIN5   CAP135X.

      /* NAG FORMAT ASSOCIATIONS */

      GCEVER    CAP018X.   GCMREAS   CAP341X.   GCBREAST  CAP018X.
      GCOVRN    CAP018X.   GCCOLON   CAP018X.   GCANOTH   CAP018X.
      GTPOSS1   CAP018X.   GTADVIS1  CAP018X.   GTGRISK1  CAP018X.
      GTBRE1    CAP018X.   GTOVA1    CAP018X.   GTCOL1    CAP018X.
      GTOTH1    CAP018X.   GTRK_MT1  CAP169X.   GTRK_YR1  CAP354X.
      GTRSKN1   CAP355X.   GTRSKT1   CAP356X.   GTRSK2    CAP173X.
      GTCCLOM   CAP358X.   GTCBOM    CAP358X.

      /* NAH FORMAT ASSOCIATIONS */

      FHFCAN    CAP360X.   FHFTYP10  CAP135X.   FHFTYP12  CAP135X.
      FHFTYP14  CAP135X.   FHFTYP15  CAP135X.   FHFTYP16  CAP135X.
      FHFTYP20  CAP135X.   FHFTYP22  CAP135X.   FHFTYP23  CAP135X.
      FHFTYP25  CAP135X.   FHFTYP26  CAP135X.   FHFTYP28  CAP135X.
      FHFTYP30  CAP135X.   FHFTYP32  CAP135X.   FHFTYP33  CAP135X.
      FHFAGE10  CAP018X.   FHFAGE12  CAP018X.   FHFAGE14  CAP018X.
      FHFAGE15  CAP018X.   FHFAGE16  CAP018X.   FHFAGE20  CAP018X.
      FHFAGE22  CAP018X.   FHFAGE23  CAP018X.   FHFAGE25  CAP018X.
      FHFAGE26  CAP018X.   FHFAGE28  CAP018X.   FHFAGE30  CAP018X.
      FHFAGE32  CAP018X.   FHFAGE33  CAP018X.   FHMCAN    CAP389X.
      FHMTYP5   CAP135X.   FHMTYP6   CAP135X.   FHMTYP10  CAP135X.
      FHMTYP12  CAP135X.   FHMTYP14  CAP135X.   FHMTYP15  CAP135X.
      FHMTYP16  CAP135X.   FHMTYP18  CAP135X.   FHMTYP22  CAP135X.
      FHMTYP23  CAP135X.   FHMTYP25  CAP135X.   FHMTYP28  CAP135X.
      FHMTYP29  CAP135X.   FHMTYP30  CAP135X.   FHMTYP32  CAP135X.
      FHMTYP33  CAP135X.   FHMAGE05  CAP018X.   FHMAGE06  CAP018X.
      FHMAGE10  CAP018X.   FHMAGE12  CAP018X.   FHMAGE14  CAP018X.
      FHMAGE15  CAP018X.   FHMAGE16  CAP018X.   FHMAGE18  CAP018X.
      FHMAGE22  CAP018X.   FHMAGE23  CAP018X.   FHMAGE25  CAP018X.
      FHMAGE28  CAP018X.   FHMAGE29  CAP018X.   FHMAGE30  CAP018X.
      FHMAGE32  CAP018X.   FHMAGE33  CAP018X.   FHB_NUM   CAP422X.
      FHB_CAN   CAP422X.   FHBTYP10  CAP135X.   FHBTYP12  CAP135X.
      FHBTYP14  CAP135X.   FHBTYP15  CAP135X.   FHBTYP16  CAP135X.
      FHBTYP20  CAP135X.   FHBTYP22  CAP135X.   FHBTYP23  CAP135X.
      FHBTYP25  CAP135X.   FHBTYP26  CAP135X.   FHBTYP28  CAP135X.
      FHBTYP30  CAP135X.   FHBTYP32  CAP135X.   FHBTYP33  CAP135X.
      FB_MAN10  CAP438X.   FB_MAN12  CAP438X.   FB_MAN14  CAP438X.
      FB_MAN15  CAP438X.   FB_MAN16  CAP438X.   FB_MAN20  CAP438X.
      FB_MAN22  CAP438X.   FB_MAN23  CAP438X.   FB_MAN25  CAP438X.
      FB_MAN26  CAP438X.   FB_MAN28  CAP438X.   FB_MAN30  CAP438X.
      FB_MAN32  CAP438X.   FB_MAN33  CAP438X.   FB_AGE10  CAP422X.
      FB_AGE12  CAP422X.   FB_AGE14  CAP422X.   FB_AGE15  CAP422X.
      FB_AGE16  CAP422X.   FB_AGE20  CAP422X.   FB_AGE22  CAP422X.
      FB_AGE23  CAP422X.   FB_AGE25  CAP422X.   FB_AGE26  CAP422X.
      FB_AGE28  CAP422X.   FB_AGE30  CAP422X.   FB_AGE32  CAP422X.
      FB_AGE33  CAP422X.   FHS_NUM   CAP422X.   FHS_CAN   CAP422X.
      FHSTYP5   CAP135X.   FHSTYP6   CAP135X.   FHSTYP10  CAP135X.
      FHSTYP12  CAP135X.   FHSTYP14  CAP135X.   FHSTYP15  CAP135X.
      FHSTYP16  CAP135X.   FHSTYP18  CAP135X.   FHSTYP22  CAP135X.
      FHSTYP23  CAP135X.   FHSTYP25  CAP135X.   FHSTYP28  CAP135X.
      FHSTYP29  CAP135X.   FHSTYP30  CAP135X.   FHSTYP32  CAP135X.
      FHSTYP33  CAP135X.   FS_MAN05  CAP438X.   FS_MAN06  CAP438X.
      FS_MAN10  CAP438X.   FS_MAN12  CAP438X.   FS_MAN14  CAP438X.
      FS_MAN15  CAP438X.   FS_MAN16  CAP438X.   FS_MAN18  CAP438X.
      FS_MAN22  CAP438X.   FS_MAN23  CAP438X.   FS_MAN25  CAP438X.
      FS_MAN28  CAP438X.   FS_MAN29  CAP438X.   FS_MAN30  CAP438X.
      FS_MAN32  CAP438X.   FS_MAN33  CAP438X.   FS_AGE05  CAP422X.
      FS_AGE06  CAP422X.   FS_AGE10  CAP422X.   FS_AGE12  CAP422X.
      FS_AGE14  CAP422X.   FS_AGE15  CAP422X.   FS_AGE16  CAP422X.
      FS_AGE18  CAP422X.   FS_AGE22  CAP422X.   FS_AGE23  CAP422X.
      FS_AGE25  CAP422X.   FS_AGE28  CAP422X.   FS_AGE29  CAP422X.
      FS_AGE30  CAP422X.   FS_AGE32  CAP422X.   FS_AGE33  CAP422X.
      FHN_CAN   CAP422X.   FHNTYP10  CAP135X.   FHNTYP12  CAP135X.
      FHNTYP14  CAP135X.   FHNTYP15  CAP135X.   FHNTYP16  CAP135X.
      FHNTYP20  CAP135X.   FHNTYP22  CAP135X.   FHNTYP23  CAP135X.
      FHNTYP25  CAP135X.   FHNTYP26  CAP135X.   FHNTYP28  CAP135X.
      FHNTYP30  CAP135X.   FHNTYP32  CAP135X.   FHNTYP33  CAP135X.
      FN_MAN10  CAP438X.   FN_MAN12  CAP438X.   FN_MAN14  CAP438X.
      FN_MAN15  CAP438X.   FN_MAN16  CAP438X.   FN_MAN20  CAP438X.
      FN_MAN22  CAP438X.   FN_MAN23  CAP438X.   FN_MAN25  CAP438X.
      FN_MAN26  CAP438X.   FN_MAN28  CAP438X.   FN_MAN30  CAP438X.
      FN_MAN32  CAP438X.   FN_MAN33  CAP438X.   FN_AGE10  CAP422X.
      FN_AGE12  CAP422X.   FN_AGE14  CAP422X.   FN_AGE15  CAP422X.
      FN_AGE16  CAP422X.   FN_AGE20  CAP422X.   FN_AGE22  CAP422X.
      FN_AGE23  CAP422X.   FN_AGE25  CAP422X.   FN_AGE26  CAP422X.
      FN_AGE28  CAP422X.   FN_AGE30  CAP422X.   FN_AGE32  CAP422X.
      FN_AGE33  CAP422X.   FHD_CAN   CAP422X.   FHDTYP5   CAP135X.
      FHDTYP6   CAP135X.   FHDTYP10  CAP135X.   FHDTYP12  CAP135X.
      FHDTYP14  CAP135X.   FHDTYP15  CAP135X.   FHDTYP16  CAP135X.
      FHDTYP18  CAP135X.   FHDTYP22  CAP135X.   FHDTYP23  CAP135X.
      FHDTYP25  CAP135X.   FHDTYP28  CAP135X.   FHDTYP29  CAP135X.
      FHDTYP30  CAP135X.   FHDTYP32  CAP135X.   FHDTYP33  CAP135X.
      FD_MAN05  CAP438X.   FD_MAN06  CAP438X.   FD_MAN10  CAP438X.
      FD_MAN12  CAP438X.   FD_MAN14  CAP438X.   FD_MAN15  CAP438X.
      FD_MAN16  CAP438X.   FD_MAN18  CAP438X.   FD_MAN22  CAP438X.
      FD_MAN23  CAP438X.   FD_MAN25  CAP438X.   FD_MAN28  CAP438X.
      FD_MAN29  CAP438X.   FD_MAN30  CAP438X.   FD_MAN32  CAP438X.
      FD_MAN33  CAP438X.   FD_AGE05  CAP422X.   FD_AGE06  CAP422X.
      FD_AGE10  CAP422X.   FD_AGE12  CAP422X.   FD_AGE14  CAP422X.
      FD_AGE15  CAP422X.   FD_AGE16  CAP422X.   FD_AGE18  CAP422X.
      FD_AGE22  CAP422X.   FD_AGE23  CAP422X.   FD_AGE25  CAP422X.
      FD_AGE28  CAP422X.   FD_AGE29  CAP422X.   FD_AGE30  CAP422X.
      FD_AGE32  CAP422X.   FD_AGE33  CAP422X.   FHS_DBR   CAP438X.
      FHS_DBN   CAP438X.   FHS_DOV   CAP438X.;
RUN;

PROC CONTENTS DATA=NHIS.CANCERXX;
   TITLE1 'CONTENTS OF THE 2015 NHIS Sample Adult Cancer FILE';

PROC FREQ DATA=NHIS.CANCERXX NOTITLE;
   TABLES RECTYPE/LIST MISSING;
   TITLE1 'FREQUENCY REPORT FOR 2015 NHIS Sample Adult Cancer FILE';
   TITLE2 '(WEIGHTED)';
   WEIGHT WTFA_SA;

PROC FREQ DATA=NHIS.CANCERXX NOTITLE;
   TABLES RECTYPE/LIST MISSING;
   TITLE1 'FREQUENCY REPORT FOR 2015 NHIS Sample Adult Cancer FILE';
   TITLE2 '(UNWEIGHTED)';

* USER NOTE: TO SEE UNFORMATTED VALUES IN PROCEDURES, ADD THE
             STATEMENT: FORMAT _ALL_;
RUN;
