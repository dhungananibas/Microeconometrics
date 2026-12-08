clear all 


use "\\fshomes\sdhungan$\Dokumente\Mikroecon_tutorial\Data of microeconometrics\Movies.dta"

*** 1. ***
* People who are inclined to use violence are more likely to attend violent movies. This is due to omitted variable bias.

*** 2. ***
* Interpretation: coefficient times 100 gives you change in percent.
* Think about which of the categories for year & month to omit. I took the 1st one. Experiment with how your results change when you take a different one!

gen lnassault = ln(assault)
label var lnassault "ln(number of assaults & intimidation in a subset of U.S. counties)"
reg lnassault i.year month2 month3 month4 month5 month6 month7 month8 month9 month10 month11 month12, robust
reg lnassault i.year i.month , robust
 


* This also works: more easier but removes first year and first month
reg lnassault i.year i.month, robust
testparm i.month

*** 3. ***
gen attend = attend_v + attend_m + attend_n
reg attend year2-year10 month2-month12, robust
reg attend i.year i.month , robust
* One alternative:
reg attend year1-year9 month1-month11, robust
* Most attendance in July / Summer, plus in November.
test month1 month2 month3 month4 month5 month6 month7 month8 month9 month10 month11

*** 4. ***
2 and 3 shows that therr is seansonality in crime and ommiting would lead to ovb

*** 5. ***
reg lnassault attend_v year2-year10 month2-month12 attend_m attend_n, robust
* If you believe these results are causal, then there is no evidence that attendance of violent movies affects violence levels.
* The point estimate suggests that more violent movie attendance leads to less violence, but this estimate is not significant.


*** 6. ***f omitted variables. For example, if the weather is hot, this may affect both movie-going and violence levels. The month-of-year dummies deal with this partially, but not completely.

*** 7. ***
* Include weather variables:
reg lnassault attend_v year2-year10 month2-month12 w_maxa - w_snow attend_m attend_n, robust
* It makes sense to additionally control for specific holidays:
reg lnassault attend_v year2-year10 month2-month12 w_maxa - w_snow h_chris- h_labor attend_m attend_n, robust

*c.
ivregress 2sls lnassault year2-year10 month2-month12 w_maxa - w_snow h_chris- h_labor attend_m attend_n (attend_v = attend_v_f), robust first


* 8. ***

* a. It seems credible that the instrument is exogenous. Movie attendance next week cannot affect violence this week.

* b. The instrument, attendance in the next week, will 1. be correlated with season, and 2. directly affect violence levels. This follows from your analyses in exercise 2 & 3.
* Therefore, if you do not control for month, there is a direct correlation between attendance in the next week and violence in the current week - that does not run via attend_v.
* A similar argument goes for year: violence levels changed over time, as did movie attendance rates. Therefore, year is correlated with the instrument Z (movie attendance in next week) and directly affects violence (Y). See also the slides on the explanation of which covariates to include.

*c.
ivregress 2sls lnassault year2-year10 month2-month12 w_maxa - w_snow h_chris- h_labor attend_m attend_n (attend_v = attend_v_f), robust first
* The negative effect of violent movie attendance on violent crime even gets stronger - and remains statistically significant.
* An increase in the audience for violent movies by one million reduces violent crime by 0.5%.

* d. The instrument is strong enough, see the t-statistic: t^2 > 10.
 
* e. The standard error increases from 0.0010 to 0.0019. This is because in the 2SLS you do not utilize all variation in attend_v,, but only that part that is correlated with attend_v_f. This costs you precision, which means that the standard error gets larger.

* f. LATE is the effect of violent movie attendance as it is predicted from violent movie attendance in the next week. This description is a bit fuzzy / complicated. But there does not seem to be a strong reason why the LATE would be clearly different from the ATE.

* g. Compliers etc. are very hard to describe, especially since we don't have a binary treatment variable.