* Introduction à l'économétrie (20806) - Thème 8
* Données : Wooldridge, Introductory Econometrics, https://cran.r-project.org/package=wooldridge
* Données du cours (dossier Dropbox) : https://www.dropbox.com/scl/fo/fe9rcvy6j6m3camz3zjur/AHqp6-cYWvzjM8f19rJmhQE?rlkey=tpshisu0mp4pqd7iasjfn4fr2&dl=0
* Salaires et scolarité de 3 010 hommes américains (Card, 1995; fichier CARD).
* Téléchargez les données, puis placez le fichier card.dta dans votre répertoire de travail.

capture log close

log using "theme8.log", replace

use "card.dta", clear

describe lwage educ exper expersq black smsa south nearc2 nearc4

summarize lwage educ exper expersq black smsa south nearc2 nearc4

** MCO
regress lwage educ exper expersq black smsa south

** Première étape
regress educ nearc4 exper expersq black smsa south

** Variable instrumentale : proximité d'un collège de 4 ans
ivregress 2sls lwage (educ = nearc4) exper expersq black smsa south, small

estat firststage

estat endogenous

** Deux instruments
ivregress 2sls lwage (educ = nearc2 nearc4) exper expersq black smsa south, small

estat firststage

estat overid

log close
