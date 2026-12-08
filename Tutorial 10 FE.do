use "\\fshomes\sdhungan$\Dokumente\Mikroecon_tutorial\Data of microeconometrics\Seatbelts.dta" 

xtset stateid year
xtdescribe
sum 

replace fatalrate = . if fatalrate < 0
replace speed65 = 1 if speed65 == 100
replace speed70 = 1 if speed70 == 100
replace drinkage21 = 1 if drinkage21
replace primary = 1 if primary == 100
replace secondary = 1 if secondary == 100
replace blood08 = 1 if blood08 == 100
replace age = . if age == 99
gen lnincome = ln(income)
summ

reg fatalrate sb_useage speed65 speed70 blood08 drinkage21 lnincome age year , cluster(stateid)
reg fatalrate sb_useage speed65 speed70 blood08 drinkage21 lnincome age year , robust

reg fatalrate sb_useage speed65 speed70 blood08 drinkage21 lnincome age year  


*3 

xtreg  fatalrate sb_useage speed65 speed70 blood08 drinkage21 lnincome age year , i(stateid) fe cluster(stateid)

*4
reg  fatalrate sb_useage speed65 speed70 blood08 drinkage21 lnincome age year i.stateid, cluster(stateid)

*5 
xtreg  fatalrate sb_useage speed65 speed70 blood08 drinkage21 lnincome age i.year, i(stateid) fe cluster(stateid)

  