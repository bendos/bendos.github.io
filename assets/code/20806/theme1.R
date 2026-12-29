# Introduction à l'économétrie (20806) - Thème 1
# Données : World Management Survey, https://worldmanagementsurvey.org/survey-data/
# Données du cours (dossier Dropbox) : https://www.dropbox.com/scl/fo/fe9rcvy6j6m3camz3zjur/AHqp6-cYWvzjM8f19rJmhQE?rlkey=tpshisu0mp4pqd7iasjfn4fr2&dl=0
# Téléchargez les données, puis placez le fichier management.csv dans votre répertoire de travail.

donneesextheme1 = read.table("management.csv", header = TRUE, sep = ',')

summary(donneesextheme1)

resultattheme1 = lm(management ~ degree_m, data=donneesextheme1)

summary(resultattheme1)
