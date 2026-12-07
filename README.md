# Analyse de la Performance Commerciale 📊

Ce dépôt contient un projet d'analyse de données commerciales développé en **R** et **RStudio**. Il comprend des scripts d'analyse, des rapports et une application web interactive (Shiny) permettant d'explorer les performances de ventes.

## 📁 Structure du projet

- **`app.R` / `ui_dashboard.rds` / `server_dashboard.rds`** : Code et données de l'application Shiny (tableau de bord interactif).
- **`commerce.R`** : Scripts d'analyse exploratoire et de traitement des données.
- **`Analyse-de-la-Performance-Commerciale.Rmd` / `.html`** : Rapport d'analyse généré (format R Markdown).
- **`SuperStore.csv`** : Jeu de données source utilisé pour les analyses.
- **`.gitignore`** : Fichiers exclus du versionnement (fichiers temporaires R, sessions locales).

## 🚀 Prérequis pour lancer le projet

Pour exécuter ce projet localement, vous aurez besoin de :
- [R](https://cran.r-project.org/) (version 4.0 ou supérieure)
- [RStudio](https://posit.co/download/rstudio-desktop/)

### Packages R nécessaires
Ouvrez RStudio et installez les packages requis (si ce n'est pas déjà fait) :
```R
install.packages(c("shiny", "tidyverse", "DT", "plotly", "readr"))
