* Introduction à l'économétrie (20806) - Thème 2
* Données : Gapminder, https://www.gapminder.org/data/
* Données du cours (dossier Dropbox) : https://www.dropbox.com/scl/fo/fe9rcvy6j6m3camz3zjur/AHqp6-cYWvzjM8f19rJmhQE?rlkey=tpshisu0mp4pqd7iasjfn4fr2&dl=0
* Consommation d'alcool (litres par habitant) et PIB par habitant, par pays.
* Téléchargez les données, puis placez le fichier alcohol.dta dans votre répertoire de travail.

capture log close

log using "theme2.log", replace

use "alcohol.dta", clear

describe

summarize

replace GDP = GDP/1000
label var GDP "PIB en milliers de dollars américains"

graph twoway scatter Alcohol GDP

regress Alcohol GDP

graph twoway (scatter Alcohol GDP) (lfit Alcohol GDP)

predict double ychapeau
predict double epsilonchapeau, res

** P1
total epsilonchapeau

generate double xeps = GDP * epsilonchapeau

** P2
total xeps

log close
