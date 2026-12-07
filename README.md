# 📊 Analyse de la Performance Commerciale

## 🚀 [**CLIQUEZ ICI POUR TESTER L'APPLICATION EN LIGNE**](https://kabangesylvain-data.shinyapps.io/analyse-commerciale/)

*(Aucune installation requise. L'application est hébergée sur ShinyApps.io)*

---

## 📌 Présentation du Projet
Ce projet a pour objectif de fournir un outil d'aide à la décision pour les équipes commerciales. Il s'appuie sur l'analyse du jeu de données **SuperStore** pour explorer les performances de vente, identifier les produits les plus rentables et comprendre le comportement des clients à travers un tableau de bord interactif.

## ✨ Fonctionnalités Clés
*   **Tableau de bord interactif :** Développé avec **R Shiny**, il permet de filtrer les données en temps réel (par région, catégorie, période).
*   **Indicateurs de performance (KPIs) :** Affichage dynamique du chiffre d'affaires, des marges et des volumes de ventes.
*   **Visualisations graphiques :** Utilisation de `plotly` et `ggplot2` pour des graphiques interactifs (tendances, répartitions, etc.).
*   **Rapport d'analyse :** Un document HTML généré via **R Markdown** détaillant la méthodologie et les conclusions de l'étude exploratoire.

## 🛠️ Stack Technique
*   **Langage :** R
*   **Framework Web :** Shiny, Shinydashboard
*   **Manipulation de données :** Tidyverse (dplyr, tidyr, readr)
*   **Visualisation :** Plotly, ggplot2
*   **Génération de rapports :** R Markdown
*   **Versioning :** Git & GitHub
*   **Hébergement :** ShinyApps.io

## 📁 Structure du Projet
*   `app.R` / `ui_dashboard.rds` / `server_dashboard.rds` : Code et données de l'application Shiny (interface et logique serveur).
*   `commerce.R` : Scripts d'analyse exploratoire et de traitement des données.
*   `Analyse-de-la-Performance-Commerciale.Rmd` / `.html` : Fichiers sources et rapport d'analyse généré.
*   `SuperStore.csv` : Jeu de données source utilisé pour les analyses.
*   `.gitignore` : Fichiers exclus du versionnement (fichiers temporaires R, sessions locales).

## 🚀 Lancer le projet en local
Si vous souhaitez exécuter ce projet sur votre propre machine :

1.  **Cloner le dépôt :**
    ```bash
    git clone https://github.com/kabangesylvain-ui/Analyse-de-la-Performance-Commerciale.git
