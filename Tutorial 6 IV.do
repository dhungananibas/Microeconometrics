use "\\fshomes\sdhungan$\Dokumente\Mikroecon_tutorial\Data of microeconometrics\FultonFish_cleaned.dta" 
summ

reg q p , robust

reg q p Mon Tue Wed Thu , robust

reg q p Mon Tue Wed Thu Cold Rainy , robust
ivregress 2sls q Mon Tue Wed Thu Rainy Cold (p = Stormy), robust first

* after using IV , price elasticity is much larger than ols.
ivreg2 q Mon Tue Wed Thu Rainy Cold (p = Stormy), robust first

ivregress 2sls q Mon Tue Wed Thu Rainy Cold (p = Wind), vce(robust) first

ivreg2 q Mon Tue Wed Thu Rainy Cold (p = Wind), robust first

ivregress 2sls q Mon Tue Wed Thu Rainy Cold (p = Wind Wind2), vce(robust) first
ivreg2 q Mon Tue Wed Thu Rainy Cold (p = Wind Wind2), robust first

ivreg2  Mon Tue Wed Thu Rainy Cold (p = Wind Wind2), robust first

ivregress 2sls q  Tue Wed Thu Rainy Cold (p = Stormy Mixed), robust first
ivreg2 q Mon Tue Wed Thu Rainy Cold (p = Stormy Mixed), robust first