# Introduction à l'économétrie (20806) - Thème 5
# Données : Wooldridge, Introductory Econometrics, https://cran.r-project.org/package=wooldridge
# Données du cours (dossier Dropbox) : https://www.dropbox.com/scl/fo/fe9rcvy6j6m3camz3zjur/AHqp6-cYWvzjM8f19rJmhQE?rlkey=tpshisu0mp4pqd7iasjfn4fr2&dl=0
# Salaires horaires de 526 travailleurs américains (fichier WAGE1).
# Téléchargez les données, puis placez le fichier wage1.csv dans votre répertoire de travail.

wage1 = read.table("wage1.csv", header = TRUE, sep = ',')

summary(wage1[, c("lwage", "female", "educ", "exper", "expersq")])

wage1.lm = lm(lwage ~ female + educ + exper + expersq, data=wage1)

summary(wage1.lm)

b <- coef(wage1.lm)

# Écart en pourcentage associé à la variable femme
100 * (exp(b['female']) - 1)

# Expérience à laquelle le rendement de l'expérience devient nul
-b['exper'] / (2 * b['expersq'])
