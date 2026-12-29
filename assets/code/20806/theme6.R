# Introduction à l'économétrie (20806) - Thème 6
# Données : Wooldridge, Introductory Econometrics, https://cran.r-project.org/package=wooldridge
# Données du cours (dossier Dropbox) : https://www.dropbox.com/scl/fo/fe9rcvy6j6m3camz3zjur/AHqp6-cYWvzjM8f19rJmhQE?rlkey=tpshisu0mp4pqd7iasjfn4fr2&dl=0
# Salaires et apparence physique de 1 000 travailleurs (Hamermesh et Biddle, 1994; fichier BEAUTY).
# Téléchargez les données, puis placez le fichier beauty.csv dans votre répertoire de travail.

# install.packages(c("sandwich", "lmtest"))
library(sandwich)
library(lmtest)

beauty = read.table("beauty.csv", header = TRUE, sep = ',')

summary(beauty)

beauty.lm = lm(lwage ~ belavg + abvavg + female + educ + exper + expersq, data=beauty)
summary(beauty.lm)

# Écarts-types robustes (les mêmes que l'option robust de Stata)
coeftest(beauty.lm, vcov = vcovHC(beauty.lm, type = "HC1"))

# Test de Breusch-Pagan (régresseurs du modèle, statistique LM = N x R2)
bptest(beauty.lm)

# Test de Breusch-Pagan à la main
beauty$resid <- residuals(beauty.lm)
beauty$pred <- predict(beauty.lm)

bp.lm = lm(resid^2 ~ belavg + abvavg + female + educ + exper + expersq, data=beauty)
summary(bp.lm)
nrow(beauty) * summary(bp.lm)$r.squared

# Test de White (forme simplifiée)
white.lm = lm(resid^2 ~ pred + I(pred^2), data=beauty)
summary(white.lm)

plot(resid ~ educ, data=beauty)
