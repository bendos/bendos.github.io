* Introduction à l'économétrie (20806) - Thème 5
* Données : Wooldridge, Introductory Econometrics, https://cran.r-project.org/package=wooldridge
* Données du cours (dossier Dropbox) : https://www.dropbox.com/scl/fo/fe9rcvy6j6m3camz3zjur/AHqp6-cYWvzjM8f19rJmhQE?rlkey=tpshisu0mp4pqd7iasjfn4fr2&dl=0
* Salaires horaires de 526 travailleurs américains (fichier WAGE1).
* Téléchargez les données, puis placez le fichier wage1.dta dans votre répertoire de travail.

capture log close

log using "theme5.log", replace

use "wage1.dta", clear

describe lwage female educ exper expersq

summarize lwage female educ exper expersq

regress lwage female educ exper expersq

** Écart en pourcentage associé à la variable femme
display 100*(exp(_b[female]) - 1)

** Expérience à laquelle le rendement de l'expérience devient nul
display -_b[exper]/(2*_b[expersq])

log close
