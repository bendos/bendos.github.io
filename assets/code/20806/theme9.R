# Introduction à l'économétrie (20806) - Thème 9
# Données : Wooldridge, Introductory Econometrics, https://cran.r-project.org/package=wooldridge
# Données du cours (dossier Dropbox) : https://www.dropbox.com/scl/fo/fe9rcvy6j6m3camz3zjur/AHqp6-cYWvzjM8f19rJmhQE?rlkey=tpshisu0mp4pqd7iasjfn4fr2&dl=0
# Salaires de 545 hommes américains suivis de 1980 à 1987 (Vella et Verbeek, 1998; fichier WAGEPAN).
# Téléchargez les données, puis placez le fichier wagepan.csv dans votre répertoire de travail.

# install.packages(c("plm", "lmtest"))
library(plm)
library(lmtest)

wagepan = read.table("wagepan.csv", header = TRUE, sep = ',')

summary(wagepan[, c("lwage", "union", "married", "educ", "black", "hisp", "exper", "expersq")])

# MCO joints
wagepan.ols = lm(lwage ~ union + married + educ + black + hisp + exper + expersq + factor(year), data=wagepan)
summary(wagepan.ols)

wagepan.p <- pdata.frame(wagepan, index = c("nr", "year"))

# Effets aléatoires
wagepan.re <- plm(lwage ~ union + married + educ + black + hisp + exper + expersq + factor(year), data = wagepan.p, model = "random")
summary(wagepan.re)

# Effets fixes
wagepan.fe <- plm(lwage ~ union + married + educ + black + hisp + exper + expersq + factor(year), data = wagepan.p, model = "within")
summary(wagepan.fe)

# Test de Hausman
phtest(wagepan.fe, wagepan.re)

# Effets fixes, écarts-types groupés par individu
coeftest(wagepan.fe, vcov = vcovHC(wagepan.fe, type = "HC1", cluster = "group"))
