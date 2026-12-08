clear all 
use "\\fshomes\sdhungan$\Dokumente\Mikroecon_tutorial\Data of microeconometrics\Job_satisfaction.dta" 
summ
ssc install binscatter
scatter satisfaction time
binscatter satisfaction time , rd(60) line(none)
binscatter satisfaction time , rd(60)
binscatter satisfaction time , rd(60) line(qfit)

*3 a aand bin

reg satisfaction time car, robust
gen ctime = time - 60
reg satisfaction ctime car, robust
gen ctime2 = ctime^2
gen ctime3 = ctime^3
**# Bookmark #1
reg satisfaction ctime ctime2 car, robust
reg satisfaction ctime ctime2 ctime3 car, robust

***3 d

gen Dctime = car * ctime
 
reg satisfaction ctime Dctime car, robust
gen Ttime = car* time
reg satisfaction ctime Ttime car, robust

gen Dctime2 = Dctime^2
reg satisfaction ctime ctime2 Dctime Dctime2 car, robust
reg satisfaction ctime Dctime car if time >=50 & time <=70, robust
reg satisfaction ctime Dctime car if time >=45 & time <=75, robust
reg satisfaction ctime Dctime car if time >=55 & time <=65, robust
reg satisfaction ctime ctime2 Dctime Dctime2 car if time >=50 & time <=70, robust
reg age ctime Dctime car if time >=50 & time <=70 , robust
reg age ctime ctime2 Dctime Dctime2 car if time >=50 & time <=70 , robust
reg age ctime Dctime car if time >=45 & time <=65 , robust


* for education
reg educyr ctime Dctime car if time >=50 & time <=70, robust










