* Introduction à l'économétrie (20806) - Thème 3
* Données : Statistique Canada, Recensement de 2021, fichier de microdonnées à grande diffusion (particuliers), https://www150.statcan.gc.ca/n1/en/catalogue/98M0001X2021001
* Données du cours (dossier Dropbox) : https://www.dropbox.com/scl/fo/fe9rcvy6j6m3camz3zjur/AHqp6-cYWvzjM8f19rJmhQE?rlkey=tpshisu0mp4pqd7iasjfn4fr2&dl=0
* Salaires, sexe, groupe d'âge et plus haut diplôme (variables PPSORT, Wages, AGEGRP, Gender, HDGREE).
* Téléchargez les données, puis placez le fichier census2021.dta dans votre répertoire de travail.

capture log close

log using "theme3.log", replace

use "census2021.dta", clear

describe

summarize

** Valeurs manquantes ou non applicables
recode HDGREE 88 = .
recode HDGREE 99 = .
recode Wages 1 = .
recode Wages 88888888 = .
recode Wages 99999999 = .
recode AGEGRP 88 = .

** Échantillon : salariés avec salaire positif, diplôme et groupe d'âge connus
keep if Wages > 0 & Wages < . & HDGREE < . & AGEGRP < .

generate lsalaire = ln(Wages)
label var lsalaire "Logarithme du salaire"

generate bac = (HDGREE >= 9)
label var bac "Diplôme universitaire (baccalauréat ou plus)"

generate male = (Gender == 2)
label var male "Homme"

summarize

** (1)
regress lsalaire bac

** (2)
regress lsalaire bac male

** (3)
regress lsalaire bac male i.AGEGRP

log close
