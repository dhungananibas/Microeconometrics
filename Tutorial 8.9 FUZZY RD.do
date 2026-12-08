clear all 
use "\\fshomes\sdhungan$\Dokumente\Mikroecon_tutorial\Data of microeconometrics\Retirement_health.dta" 



gen age2 = age^2

* this regression equation has reverse causality and ommited variable bias, as unobserved health shocks affects to retire early and loose gripstrength

* qno 1 
reg gripstrength retired age, robust
reg gripstrength retired age age2 , robust

binscatter retired age, rd(65)
binscatter retired age, rd(65) line(qfit)
binscatter gripstrength age, rd(65)
binscatter gripstrength age, rd(65) line(qfit)

gen dum65 = age >= 65 
label var dum65 "Dummy variable indicating whether a person is age 65 or older"

gen cage = age-65
gen Dcage = (age-65) if age >= 65
replace Dcage = 0 if age < 65
gen cage2 = cage^2
gen Dcage2 = Dcage^2 
* alllowing to differ on both sides

gen Docage = cage * dum65
* this all pass f test and somewhat everything is near to 12 kg after retirement

ivregress 2sls gripstrength cage Dcage (retired = dum65), robust first
ivregress 2sls gripstrength cage cage2 Dcage Dcage2 (retired = dum65), robust first
ivreg2 gripstrength cage cage2 Dcage Dcage2 (retired = dum65), robust first

*limiting sample to60 and 70 
ivregress 2sls gripstrength cage Dcage  (retired = dum65) if age >= 60 & age <= 70, robust first


*this give more overparamization, f test doesnot pass by this
ivregress 2sls gripstrength cage cage2 Dcage Dcage2 (retired = dum65) if age >= 60 & age <= 70, robust first

* this equation can be used to interpret, the graph is not good , when we use quadratic
binscatter retired age if age>=60 & age<=70, rd(65) line(qfit)

*adding education as asked in qno6 to check the robustness ( from 12.7 to 12.5 , but )
ivregress 2sls gripstrength cage Dcage educ (retired = dum65) if age >= 60 & age <= 70, robust first
*****************

**# tutorial 9

*qno 7
gen weight = 1-abs(cage)/5
replace weight = 0 if weight<0
ivregress 2sls gripstrength cage Dcage (retired = dum65) if age >=60 & age<= 70 [aweight =weight], first robust



reg edu cage Dcage dum65 if age >=60 & age<=70 , robust
ssc install rdrobust, replace
*this does work
rdrobust gripstrength age, fuzzy(retired) c(65)

* this is reduced form
reg gripstrength cage Dcage dum65  , robust
reg gripstrength cage Dcage dum65 if age>=60 & age<=70 , robust
* this is first stage equation
reg retired cage Dcage dum65 if age>=60 & age<=70 , robust 
predict pred
reg gripstrength cage Dcage pred  if age>=60 & age<=70 , robust

*not useful at there is data gap in many placesh
hist age

histogram age, width(1) discrete

*qno 15 
ivregress 2sls gripstrength cage Dcage (retired = dum65) if educ <= 12, robust first


ivregress 2sls gripstrength cage Dcage (retired = dum65) if educ > 12, robust first







