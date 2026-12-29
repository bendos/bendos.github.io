* Introduction à l'économétrie (20806) - Thème 2
* Données : Gapminder, https://www.gapminder.org/data/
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
