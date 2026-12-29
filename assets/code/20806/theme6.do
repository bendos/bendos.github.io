* Introduction à l'économétrie (20806) - Thème 6
* Données : Wooldridge, Introductory Econometrics, https://cran.r-project.org/package=wooldridge
* Données du cours (dossier Dropbox) : https://www.dropbox.com/scl/fo/fe9rcvy6j6m3camz3zjur/AHqp6-cYWvzjM8f19rJmhQE?rlkey=tpshisu0mp4pqd7iasjfn4fr2&dl=0
* Salaires et apparence physique de 1 000 travailleurs (Hamermesh et Biddle, 1994; fichier BEAUTY).
* Téléchargez les données, puis placez le fichier beauty.dta dans votre répertoire de travail.

capture log close

log using "theme6.log", replace

use "beauty.dta", clear

describe lwage belavg abvavg female educ exper expersq

summarize lwage belavg abvavg female educ exper expersq

regress lwage belavg abvavg female educ exper expersq

** Test de Breusch-Pagan (régresseurs du modèle, statistique LM = N x R2)
estat hettest, rhs iid

regress lwage belavg abvavg female educ exper expersq, robust

** Test de Breusch-Pagan à la main
regress lwage belavg abvavg female educ exper expersq

predict eps, resid

generate eps2 = eps * eps

regress eps2 belavg abvavg female educ exper expersq

display e(N)*e(r2)

** Test de White (forme simplifiée)
predict ychapeau

generate ychapeau2 = ychapeau * ychapeau

regress eps2 ychapeau ychapeau2

log close
