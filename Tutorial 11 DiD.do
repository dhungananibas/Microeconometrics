clear all 
use "\\fshomes\sdhungan$\Dokumente\Mikroecon_tutorial\Data of microeconometrics\Work from Home.dta" 

tab state wfh_state
gen wfh = 0
relplace wfh = 1 if wfh_state == 1 & post == 1

label var wfh = "Working from home allowed in this state and year"

* qno 2 
ttest satisfaction if (state == 1 | state == 2 ) & year == 2016, by(wfh)


*qno 3 
reg satisfaction wfh i.year i.state if (state == 1 | state == 2) & (year == 2015 | year == 2016 ) , robust

*q no 4 

by year state, sort: egen meansat = mean(satisfaction)

twoway (line meansat year if state == 1, lcolor(red)) (line meansat year if state == 2, lcolor(green)), legend(order(1 "State 1" 2 "State 2")) xline(2015.5)

* qno 5 

reg satisfaction wfh i.state i.year if state == 1 | state ==2 , robust 

* qno6a

reg satisfaction wfh i.year i.state, robust

* qno 6 b

reg satisfaction wfh i.year i.male i.education i.male, robust 

* 7 a 

tab wfh_state education , row chi2
 
tab wfh_state male, row chi2

ttest education, by(wfh_state)
ttest male, by(wfh_state)

* 7 b 

gen year_group = year * wfh_state
reg satisfaction year year_group male i.education i.state if year < 2016 , robust






