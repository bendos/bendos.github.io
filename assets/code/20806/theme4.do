* Introduction à l'économétrie (20806) - Thème 4
* Données : Brooks, Introductory Econometrics for Finance, https://www.cambridge.org/features/economics/brooks/lEviews.html
* Données du cours (dossier Dropbox) : https://www.dropbox.com/scl/fo/fe9rcvy6j6m3camz3zjur/AHqp6-cYWvzjM8f19rJmhQE?rlkey=tpshisu0mp4pqd7iasjfn4fr2&dl=0
* Rendements excédentaires mensuels de Microsoft, Oracle, GE, Ford et du S&P 500 (CAPM).
* Téléchargez les données, puis placez le fichier capm.dta dans votre répertoire de travail.

capture log close

log using "theme4.log", replace

use "capm.dta", clear

describe

summarize

regress ermicrosoft ersandp

** H0 : le bêta de Microsoft est égal à 1
test ersandp = 1

regress eroracle ersandp

regress erge ersandp

regress erford ersandp

log close
