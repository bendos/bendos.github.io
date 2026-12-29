* Introduction à l'économétrie (20806) - Thème 9
* Données : Wooldridge, Introductory Econometrics, https://cran.r-project.org/package=wooldridge
* Données du cours (dossier Dropbox) : https://www.dropbox.com/scl/fo/fe9rcvy6j6m3camz3zjur/AHqp6-cYWvzjM8f19rJmhQE?rlkey=tpshisu0mp4pqd7iasjfn4fr2&dl=0
* Salaires de 545 hommes américains suivis de 1980 à 1987 (Vella et Verbeek, 1998; fichier WAGEPAN).
* Téléchargez les données, puis placez le fichier wagepan.dta dans votre répertoire de travail.

capture log close

log using "theme9.log", replace

use "wagepan.dta", clear

describe lwage union married educ black hisp exper expersq

summarize lwage union married educ black hisp exper expersq

xtset nr year

xtdescribe

** MCO joints
regress lwage union married educ black hisp exper expersq i.year

** Effets aléatoires
xtreg lwage union married educ black hisp exper expersq i.year, re

estimates store resultats_ea

** Effets fixes
xtreg lwage union married educ black hisp exper expersq i.year, fe

estimates store resultats_ef

** Test de Hausman
hausman resultats_ef resultats_ea

** Effets fixes, écarts-types groupés par individu
xtreg lwage union married educ black hisp exper expersq i.year, fe vce(cluster nr)

log close
