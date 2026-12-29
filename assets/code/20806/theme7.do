* Introduction à l'économétrie (20806) - Thème 7
* Données : modèle de Klein (1950), États-Unis, 1920-1941; fichier klein de Stata (webuse klein), https://www.stata-press.com/data/r19/r.html
* Données du cours (dossier Dropbox) : https://www.dropbox.com/scl/fo/fe9rcvy6j6m3camz3zjur/AHqp6-cYWvzjM8f19rJmhQE?rlkey=tpshisu0mp4pqd7iasjfn4fr2&dl=0
* Consommation (consump) et salaires du secteur public (wagegovt), données annuelles.
* Téléchargez les données, puis placez le fichier klein.dta dans votre répertoire de travail.

capture log close

log using "theme7.log", replace

use "klein.dta", clear

describe

summarize

tsset yr

regress consump wagegovt

** Test de Durbin-Watson
estat dwatson

** Test de Breusch-Godfrey (1 retard)
estat bgodfrey, lags(1)

** Autocorrélation des résidus
predict eps, resid

regress eps l.eps

** Écarts-types de Newey-West (2 retards)
** Stata multiplie la variance par N/(N-k); l'écart-type est donc un peu plus grand
** que celui de la présentation (0.758 au lieu de 0.723).
newey consump wagegovt, lag(2)

** Autres spécifications
regress consump wagegovt l.wagegovt

regress consump l.consump wagegovt

generate trend = yr - 1919

regress consump trend wagegovt

prais consump wagegovt, corc ssesearch

log close
