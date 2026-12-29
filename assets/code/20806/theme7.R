# Introduction à l'économétrie (20806) - Thème 7
# Données : modèle de Klein (1950), États-Unis, 1920-1941; fichier klein de Stata (webuse klein), https://www.stata-press.com/data/r19/r.html
# Données du cours (dossier Dropbox) : https://www.dropbox.com/scl/fo/fe9rcvy6j6m3camz3zjur/AHqp6-cYWvzjM8f19rJmhQE?rlkey=tpshisu0mp4pqd7iasjfn4fr2&dl=0
# Consommation (consump) et salaires du secteur public (wagegovt), données annuelles.
# Téléchargez les données, puis placez le fichier klein.csv dans votre répertoire de travail.

# install.packages(c("sandwich", "lmtest"))
library(sandwich)
library(lmtest)

klein = read.table("klein.csv", header = TRUE, sep = ',')

summary(klein)

klein.lm = lm(consump ~ wagegovt, data=klein)
summary(klein.lm)

# Test de Durbin-Watson
dwtest(klein.lm)

# Test de Breusch-Godfrey (1 retard)
bgtest(klein.lm, order = 1)

# Autocorrélation des résidus
eps <- residuals(klein.lm)
n <- length(eps)
summary(lm(eps[2:n] ~ eps[1:(n-1)]))

# Écarts-types de Newey-West (2 retards)
coeftest(klein.lm, vcov = NeweyWest(klein.lm, lag = 2, prewhite = FALSE, adjust = FALSE))

# Avec une tendance
klein$trend <- klein$yr - 1919
summary(lm(consump ~ trend + wagegovt, data=klein))
