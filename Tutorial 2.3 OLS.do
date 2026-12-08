clear all
use "\\fshomes\sdhungan$\Dokumente\Mikroecon_tutorial\Data of microeconometrics\CollegeDistance_adapted.dta"
replace ed = . if ed >= 99
replace female = . if female >= 10
replace black = . if black >= 10
replace hispanic = . if hispanic >= 10
replace white = . if white >= 10
replace other = . if other >=10
replace dadcoll = . if dadcoll >= 97
replace momcoll = . if momcoll >= 97
replace dist = . if dist == 70000
replace ownhome = . if ownhome >=99
replace urban = . if urban >= 97
summ ed
summ
tab ed
replace ed = . if ed > 18
reg ed female black hispanic other, robust
gen f_black = female*black

label var f_black "dummy for female and black"
reg ed female black f_black if white == 1 |  black ==1, robust
tab dist
replace dist = . if dist == 7000
reg ed dist, robust
summarize
tab bytest
tab urban
reg ed dist female black hispanic other incomehi ownhome momcoll dadcoll bytest urban, robust
set seed 24233
gen noise = rnormal(0,2)
gen ed_neww = ed + noise
reg ed dist , robust
reg ed_neww dist , robust
gen noise2 = rnormal(0,2)
gen dist_new = dist + noise2
sum noise2 dist dist_new
reg ed dist , robust
reg ed dist_new, robust
reg ed dist female black hispanic other incomehi ownhome momcoll dadcoll bytest urban, robust
reg ed dist female black hispanic other incomehi ownhome momcoll dadcoll bytest urban


