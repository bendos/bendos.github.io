# Introduction à l'économétrie (20806) - Thème 3
# Données : Statistique Canada, Recensement de 2021, fichier de microdonnées à grande diffusion (particuliers), https://www150.statcan.gc.ca/n1/en/catalogue/98M0001X2021001
# Données du cours (dossier Dropbox) : https://www.dropbox.com/scl/fo/fe9rcvy6j6m3camz3zjur/AHqp6-cYWvzjM8f19rJmhQE?rlkey=tpshisu0mp4pqd7iasjfn4fr2&dl=0
# Salaires, sexe, groupe d'âge et plus haut diplôme (variables PPSORT, Wages, AGEGRP, Gender, HDGREE).
# Téléchargez les données, puis placez le fichier census2021.csv dans votre répertoire de travail.

census = read.table("census2021.csv", header = TRUE, sep = ',')

summary(census)

# Échantillon : salariés avec salaire positif, diplôme et groupe d'âge connus
census <- census[census$Wages > 1 & census$Wages < 88888888, ]
census <- census[!(census$HDGREE == 88 | census$HDGREE == 99), ]
census <- census[census$AGEGRP != 88, ]

census$lsalaire <- log(census$Wages)
census$bac <- ifelse(census$HDGREE >= 9, 1, 0)
census$male <- ifelse(census$Gender == 2, 1, 0)
census$age.f <- factor(census$AGEGRP)

# (1)
census1.lm = lm(lsalaire ~ bac, data=census)
summary(census1.lm)

# (2)
census2.lm = lm(lsalaire ~ bac + male, data=census)
summary(census2.lm)

# (3)
census3.lm = lm(lsalaire ~ bac + male + age.f, data=census)
summary(census3.lm)
