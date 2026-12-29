# Introduction à l'économétrie (20806) - Thème 1
# Données : World Management Survey, https://worldmanagementsurvey.org/survey-data/
# Téléchargez les données, puis placez le fichier management.csv dans votre répertoire de travail.

donneesextheme1 = read.table("management.csv", header = TRUE, sep = ',')

summary(donneesextheme1)

resultattheme1 = lm(management ~ degree_m, data=donneesextheme1)

summary(resultattheme1)
