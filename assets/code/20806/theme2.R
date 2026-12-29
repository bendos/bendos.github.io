# Introduction à l'économétrie (20806) - Thème 2
# Données : Gapminder, https://www.gapminder.org/data/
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
