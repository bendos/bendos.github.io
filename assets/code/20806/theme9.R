# Introduction à l'économétrie (20806) - Thème 9
# Données : données du cours (panel de 588 hommes suivis pendant 5 ans)
# Données du cours (dossier Dropbox) : https://www.dropbox.com/scl/fo/fe9rcvy6j6m3camz3zjur/AHqp6-cYWvzjM8f19rJmhQE?rlkey=tpshisu0mp4pqd7iasjfn4fr2&dl=0
# Salaires (lw), statut syndical (union), état matrimonial (sm), scolarité (schl).
# Téléchargez les données, puis placez le fichier union.csv dans votre répertoire de travail.

# install.packages(c("plm", "lmtest"))
library(plm)
library(lmtest)

union = read.table("union.csv", header = TRUE, sep = ',')

summary(union)

# MCO joints
union.ols = lm(lw ~ age + agesq + schl + race + sm + south1 + union, data=union)
summary(union.ols)

union.p <- pdata.frame(union, index = c("obsid", "year"))

# Effets aléatoires
union.re <- plm(lw ~ age + agesq + schl + race + sm + south1 + union, data = union.p, model = "random")
summary(union.re)

# Effets fixes
union.fe <- plm(lw ~ age + agesq + schl + race + sm + south1 + union, data = union.p, model = "within")
summary(union.fe)

# Test de Hausman
phtest(union.fe, union.re)

# Effets fixes, écarts-types groupés par individu
coeftest(union.fe, vcov = vcovHC(union.fe, type = "HC1", cluster = "group"))
