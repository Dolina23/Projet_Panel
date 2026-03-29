
*******************************************************************

*************************PROJET PANEL******************************

*************************DOLINA ALFRED*****************************

*******************************************************************

***********************IMPORTATION DE LA BASE**********************

import excel "C:\Users\DOLINA\Desktop\Projet Panel\BDDP.xlsx", sheet("NJDD") firstrow clear

*************INSTALATION DES PACKAGES *******

ssc install asdoc
ssc install pescadf
ssc install xtpmg

*****Analyse en composante principale****

pca cc ge pv rl rq va

predict ICG, score

screeplot

*destring hdi, replace

*****déclaration de panel******

encode code, gen(id_pays)

isid id_pays year

xtset id_pays year

**********Statistique descriptive*******
*********Matrice de corrélation******
pwcorr hdi ICG DepEdu DepSante IDE Infl Ouvert, star(0.05)

asdoc pwcorr hdi ICG DepEdu DepSante IDE Infl Ouvert, star(0.05) replace save(Matrice_Corr.doc) title(Tableau 2 : Matrice de corrélation de Pearson)

**********Visualisation des variables**********

xtline hdi, overlay title("Evolution IDH", size(small)) name(g5, replace) xtitle("") ytitle("") graphregion(color(white)) legend(rows(2) size(vsmall) position(6) region(lcolor(white)))

xtline ICG, overlay title("Ind. gouvernance", size(small)) name(g5, replace) xtitle("") ytitle("") graphregion(color(white)) legend(rows(2) size(vsmall) position(6) region(lcolor(white)))



*******test de racine unitaire*****
*****Test de Levin-Lin-Chu*****
xtunitroot llc hdi
xtunitroot llc ICG
xtunitroot llc DepEdu
xtunitroot llc DepSante
xtunitroot llc Infl
xtunitroot llc Ouvert
xtunitroot llc IDE

******Test de Pesaran CADF******

pescadf hdi, lags(0)
pescadf ICG, lags(0)
pescadf DepEdu, lags(0)
pescadf DepSante, lags(0)
pescadf Infl, lags(0)
pescadf Ouvert, lags(0)
pescadf IDE, lags(0)

******Multicolinéarité********

reg hdi ICG Ouvert Infl IDE DepSante DepEdu
vif

****Test d'hétéroscédasticité de Breusch-Pagan & de White******

regress hdi ICG Ouvert Infl IDE DepSante DepEdu
* Test de Breusch-Pagan
estat hettest
* Test de White
estat imtest, white

**********Test de cointégration***********

xtcointtest pedroni hdi ICG DepEdu DepSante IDE Infl Ouvert

*********Modelisation Panel**************

xtreg hdi ICG DepEdu DepSante IDE Infl Ouvert, fe
estimates store fixed
xtreg hdi ICG DepEdu DepSante IDE Infl Ouvert, re
estimates store random
hausman fixed random

*******Normalité des erreurs*****
xtreg hdi ICG DepEdu DepSante IDE Infl Ouvert, re
predict residus_re, e
sktest residus_re
qnorm residus_re
histogram residus_re, normal


******Estimation final robuste~~Driscoll-Kraay*******
xtscc hdi ICG DepEdu DepSante IDE Infl Ouvert, re


*********Modèle ARDL-PMG************
xtpmg d(hdi DepEdu ICG DepSante IDE Infl Ouvert),lr(ICG DepEdu DepSante IDE Infl Ouvert) ec(ec) replace

xtpmg d(hdi ICG DepEdu DepSante IDE Infl Ouvert),lr(ICG DepEdu DepSante IDE Infl Ouvert) ec(ec) replace
xtpmg d(hdi ICG DepEdu DepSante IDE Infl Ouvert),lr(ICG DepEdu DepSante IDE Infl Ouvert) ec(ec) replace

