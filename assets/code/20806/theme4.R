# Introduction à l'économétrie (20806) - Thème 4
# Données : Brooks, Introductory Econometrics for Finance, https://www.cambridge.org/highereducation/books/introductory-econometrics-for-finance/75E9C608EA95A3AD87FB3BC683B9EBBF/resources/student-resources/10387D9567DA978F7E5DC6565F57F04F
# Données du cours (dossier Dropbox) : https://www.dropbox.com/scl/fo/fe9rcvy6j6m3camz3zjur/AHqp6-cYWvzjM8f19rJmhQE?rlkey=tpshisu0mp4pqd7iasjfn4fr2&dl=0
# Rendements excédentaires mensuels de Microsoft et du S&P 500 (CAPM).
# Téléchargez les données, puis placez le fichier capm.csv dans votre répertoire de travail.

capm = read.table("capm.csv", header = TRUE, sep = ',')

summary(capm)

capm.lm = lm(ermicrosoft ~ ersandp, data=capm)

summary(capm.lm)

confint(capm.lm, 'ersandp', level=0.95)

# H0 : le bêta de Microsoft est égal à 1
b <- coef(summary(capm.lm))['ersandp', ]
t1 <- (b['Estimate'] - 1) / b['Std. Error']
t1
2 * pt(-abs(t1), df = capm.lm$df.residual)
