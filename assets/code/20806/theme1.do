* Introduction à l'économétrie (20806) - Thème 1
* Données : World Management Survey, https://worldmanagementsurvey.org/survey-data/
* Téléchargez les données, puis placez le fichier management.dta dans votre répertoire de travail.

capture log close

log using "theme1.log", replace

use "management.dta", clear

describe

summarize

regress management degree_m

log close
