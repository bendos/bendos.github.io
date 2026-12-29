# Introduction à l'économétrie (20806) - Thème 2
# Données : Gapminder, https://www.gapminder.org/data/
# Données du cours (dossier Dropbox) : https://www.dropbox.com/scl/fo/fe9rcvy6j6m3camz3zjur/AHqp6-cYWvzjM8f19rJmhQE?rlkey=tpshisu0mp4pqd7iasjfn4fr2&dl=0
# Consommation d'alcool (litres par habitant) et PIB par habitant, par pays.
# Téléchargez les données, puis placez le fichier alcohol.csv dans votre répertoire de travail.

alcohol = read.table("alcohol.csv", header = TRUE, sep = ',')

summary(alcohol)

alcohol$GDP000 <- alcohol$GDP/1000

plot(alcohol$Alcohol ~ alcohol$GDP000)

alcohol.lm = lm(Alcohol ~ GDP000, data=alcohol)

summary(alcohol.lm)

abline(alcohol.lm)

alcohol$resid <- residuals(alcohol.lm)
alcohol$pred <- predict(alcohol.lm)

# P1
round(sum(alcohol$resid))

# P2
alcohol$xeps <- alcohol$GDP000 * alcohol$resid
round(sum(alcohol$xeps))
