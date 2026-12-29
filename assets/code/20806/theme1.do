* Introduction à l'économétrie (20806) - Thème 1
* Données : World Management Survey, https://worldmanagementsurvey.org/survey-data/
* Données du cours (dossier Dropbox) : https://www.dropbox.com/scl/fo/fe9rcvy6j6m3camz3zjur/AHqp6-cYWvzjM8f19rJmhQE?rlkey=tpshisu0mp4pqd7iasjfn4fr2&dl=0
* Téléchargez les données, puis placez le fichier management.dta dans votre répertoire de travail.

capture log close

log using "theme1.log", replace

use "management.dta", clear

describe

summarize

regress management degree_m

log close
