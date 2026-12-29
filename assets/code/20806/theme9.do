* Introduction à l'économétrie (20806) - Thème 9
* Données : données du cours (panel de 588 hommes suivis pendant 5 ans)
* Données du cours (dossier Dropbox) : https://www.dropbox.com/scl/fo/fe9rcvy6j6m3camz3zjur/AHqp6-cYWvzjM8f19rJmhQE?rlkey=tpshisu0mp4pqd7iasjfn4fr2&dl=0
* Salaires (lw), statut syndical (union), état matrimonial (sm), scolarité (schl).
* Téléchargez les données, puis placez le fichier union.dta dans votre répertoire de travail.

capture log close

log using "theme9.log", replace

use "union.dta", clear

describe

summarize

xtset obsid year

xtdescribe

** MCO joints
regress lw age agesq schl race sm south1 union

** Effets aléatoires
xtreg lw age agesq schl race sm south1 union, re

estimates store resultats_ea

** Effets fixes
xtreg lw age agesq schl race sm south1 union, fe

estimates store resultats_ef

** Test de Hausman
hausman resultats_ef resultats_ea

** Effets fixes, écarts-types groupés par individu
xtreg lw age agesq schl race sm south1 union, fe vce(cluster obsid)

log close
