# Introduction à l'économétrie (20806) - Thème 8
# Données : Wooldridge, Introductory Econometrics, https://cran.r-project.org/package=wooldridge
# Données du cours (dossier Dropbox) : https://www.dropbox.com/scl/fo/fe9rcvy6j6m3camz3zjur/AHqp6-cYWvzjM8f19rJmhQE?rlkey=tpshisu0mp4pqd7iasjfn4fr2&dl=0
# Salaires et scolarité de 3 010 hommes américains (Card, 1995; fichier CARD).
# Téléchargez les données, puis placez le fichier card.csv dans votre répertoire de travail.

# install.packages("AER")
library(AER)

card = read.table("card.csv", header = TRUE, sep = ',')

summary(card)

# MCO
card.lm = lm(lwage ~ educ + exper + expersq + black + smsa + south, data=card)
summary(card.lm)

# Première étape
card.firststage = lm(educ ~ nearc4 + exper + expersq + black + smsa + south, data=card)
summary(card.firststage)

# Variable instrumentale : proximité d'un collège de 4 ans
card.iv = ivreg(lwage ~ educ + exper + expersq + black + smsa + south | nearc4 + exper + expersq + black + smsa + south, data=card)
summary(card.iv, diagnostics = TRUE)

# Deux instruments
card.iv2 = ivreg(lwage ~ educ + exper + expersq + black + smsa + south | nearc2 + nearc4 + exper + expersq + black + smsa + south, data=card)
summary(card.iv2, diagnostics = TRUE)
