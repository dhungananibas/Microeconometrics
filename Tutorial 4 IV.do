clear all 
use "\\fshomes\sdhungan$\Dokumente\Mikroecon_tutorial\Data of microeconometrics\Fertility_Tutorial.dta"
test samesex
summarize


reg weeksworked morekids, robust


reg morekids samesex, robust


ivregress 2sls weeksworked (morekids = samesex), robust first

ivregress 2sls weeksworked (morekids = samesex), vce(robust) first

reg morekids samesex, robust
test samesex
ivregress 2sls weeksworked (morekids = samesex), robust first 

reg morekids samesex, robust


ivregress 2sls weeksworked agem1 black hispan othrace highschool (morekids = samesex), robust first


ivregress 2sls weeksworked agem1 black hispan othrace highschool wage (morekids = samesex), robust first

reg morekids samesex agem1 black hispan othrace highschool, rob
predict pred
reg weeksworked pred agem1 black hispan othrace highschool, robust
ivregress 2sls weeksworked agem1 black hispan othrace highschool (morekids = samesex), robust first
ivreg2 weeksworked agem1 black hispan othrace highschool (morekids = samesex), robust first