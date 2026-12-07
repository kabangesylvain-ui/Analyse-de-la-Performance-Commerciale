<h1 align="center">📊 Analyse de la Performance Commerciale</h1>

<p align="center">
  Tableau de bord interactif R Shiny pour explorer les ventes, les marges et les tendances du jeu de données <b>SuperStore</b>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/R-4.x-276DC3?logo=r&logoColor=white" alt="R">
  <img src="https://img.shields.io/badge/Shiny-Dashboard-blue" alt="Shiny">
  <img src="https://img.shields.io/badge/Plotly-Interactif-3F4F75?logo=plotly&logoColor=white" alt="Plotly">
  <img src="https://img.shields.io/badge/R_Markdown-Rapport-orange" alt="R Markdown">
</p>

## 🚀 [**CLIQUEZ ICI POUR TESTER L'APPLICATION EN LIGNE**](https://kabangesylvain-data.shinyapps.io/analyse-commerciale/)

*(Aucune installation requise. L'application est hébergée sur ShinyApps.io)*

---

## 📑 Sommaire

- [Présentation du projet](#-présentation-du-projet)
- [Aperçu](#-aperçu)
- [Fonctionnalités clés](#-fonctionnalités-clés)
- [Captures d'écran](#️-captures-décran)
- [Résultats clés](#-résultats-clés)
- [Stack technique](#️-stack-technique)
- [Structure du projet](#-structure-du-projet)
- [Lancer le projet en local](#-lancer-le-projet-en-local)
- [Compétences démontrées](#-compétences-démontrées)
- [Auteur](#-auteur)

## 📌 Présentation du projet

Ce projet fournit un outil d'aide à la décision pour les équipes commerciales. Il s'appuie sur l'analyse du jeu de données **SuperStore** (2011-2014) pour explorer les performances de vente, identifier les produits et les régions les plus rentables, et comprendre l'évolution de l'activité à travers un tableau de bord interactif.

## 📸 Aperçu

<p align="center">
  <img src="Image/dashboard.png" alt="Vue d'ensemble du dashboard" width="90%">
</p>
<p align="center"><i>Vue d'ensemble : 12 643 k€ de chiffre d'affaires, 1 469 k€ de profit et 51 290 transactions sur la période 2011-2014.</i></p>

## ✨ Fonctionnalités clés

- **Tableau de bord interactif** : développé avec **R Shiny**, il permet de filtrer les données en temps réel (par région, catégorie et période).
- **Indicateurs de performance (KPIs)** : affichage dynamique du chiffre d'affaires, du profit et du nombre de transactions.
- **Cinq vues d'analyse** : vue d'ensemble, analyse par catégorie, analyse géographique, analyse temporelle et données détaillées.
- **Visualisations interactives** : graphiques `plotly` et `ggplot2` (tendances, répartitions, saisonnalité).
- **Tables dynamiques** : recherche, tri et pagination sur les données et les indicateurs.
- **Rapport d'analyse** : document HTML généré via **R Markdown**, détaillant la méthodologie et les conclusions de l'étude exploratoire.

## 🖼️ Captures d'écran

<table>
  <tr>
    <td width="50%" valign="top">
      <b>1. Analyse par catégorie</b><br><br>
      <img src="Image/categorie.png" alt="Analyse par catégorie" width="100%"><br><br>
      <b>Technology</b> génère le plus de CA (4,74 M€) avec une marge de 14 %. <b>Furniture</b> a un CA élevé (4,11 M€) mais la marge la plus faible (7 %). <b>Office Supplies</b> a le plus de transactions (31 273) pour un panier moyen bas (121 €).
    </td>
    <td width="50%" valign="top">
      <b>2. Analyse géographique</b><br><br>
      <img src="Image/cap.png" alt="CA par région et top pays" width="100%"><br><br>
      Chiffre d'affaires par région et classement des pays. Les États-Unis, l'Australie et la France arrivent en tête.
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <b>3. Performance par région</b><br><br>
      <img src="Image/performance.png" alt="Performance par région" width="100%"><br><br>
      <b>Central</b> domine avec 2,82 M€ de CA. <b>Southeast Asia</b> a la marge la plus faible (2 %), alors que <b>North Asia</b> (19,5 %) et <b>Central Asia</b> (17,6 %) sont les plus rentables.
    </td>
    <td width="50%" valign="top">
      <b>4. Analyse temporelle</b><br><br>
      <img src="Image/temporelle.png" alt="CA mensuel et annuel" width="100%"><br><br>
      CA mensuel avec des pics en fin d'année, et CA annuel en forte croissance : d'environ 2,3 M€ en 2011 à plus de 4 M€ en 2014.
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <b>5. Évolution du CA</b><br><br>
      <img src="Image/evaluation.png" alt="Évolution du CA" width="100%"><br><br>
      Courbe mensuelle du CA sur 4 ans : tendance haussière nette avec des pics récurrents en fin d'année.
    </td>
    <td width="50%" valign="top">
      <b>6. Saisonnalité</b><br><br>
      <img src="Image/saisonnalite.png" alt="Saisonnalité" width="100%"><br><br>
      CA moyen par mois : pics en janvier et octobre, creux en avril.
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <b>7. Données filtrées</b><br><br>
      <img src="Image/data.png" alt="Données filtrées" width="100%"><br><br>
      Table interactive avec recherche et tri, filtrée selon la période, la région et la catégorie choisies.
    </td>
    <td width="50%"></td>
  </tr>
</table>

## 🔑 Résultats clés

| Constat | Détail |
|---------|--------|
| **Chiffre d'affaires total** | 12 643 k€ sur 51 290 transactions |
| **Profit total** | 1 469 k€ |
| **Catégorie la plus rentable** | Technology (profit de 663 779 €, marge de 14 %) |
| **Catégorie la moins rentable** | Furniture : CA élevé mais marge de seulement 7 % |
| **Meilleure région en CA** | Central (2,82 M€) |
| **Région la moins rentable** | Southeast Asia (marge de 2 %) |
| **Croissance** | CA annuel en forte hausse entre 2011 et 2014 |
| **Saisonnalité** | Pics en janvier et octobre, creux en avril |

## 🛠️ Stack technique

- **Langage :** R
- **Framework web :** Shiny, shinydashboard
- **Manipulation de données :** Tidyverse (dplyr, tidyr, readr)
- **Visualisation :** Plotly, ggplot2, DT (tables interactives)
- **Génération de rapports :** R Markdown
- **Versioning :** Git & GitHub
- **Hébergement :** ShinyApps.io

## 📁 Structure du projet

```
Analyse-de-la-Performance-Commerciale/
├── Image/                                    # Captures d'écran du README
├── app.R                                     # Application Shiny (point d'entrée)
├── ui_dashboard.rds / server_dashboard.rds   # Interface et logique serveur sauvegardées
├── commerce.R                                # Scripts d'analyse exploratoire et de traitement
├── SuperStore.csv                            # Jeu de données source
├── Analyse-de-la-Performance-Commerciale.html  # Rapport d'analyse généré
├── Analyse-de-la-Performance-Commerciale.docx  # Version Word du rapport
├── COMMERCIALE.Rproj                         # Projet RStudio
├── .gitignore                                # Fichiers exclus (temporaires R, sessions locales)
└── README.md
```

## 💻 Lancer le projet en local

### Prérequis

- [R](https://cran.r-project.org/) 4.0 ou supérieur
- [RStudio](https://posit.co/download/rstudio-desktop/) (recommandé)
- Git

### Étapes

1. **Cloner le dépôt :**
   ```bash
   git clone https://github.com/kabangesylvain-ui/Analyse-de-la-Performance-Commerciale.git
   cd Analyse-de-la-Performance-Commerciale
   ```

2. **Installer les packages R nécessaires** (dans la console R) :
   ```r
   install.packages(c(
     "shiny", "shinydashboard", "tidyverse",
     "plotly", "ggplot2", "DT", "rmarkdown"
   ))
   ```

3. **Lancer l'application :**
   ```r
   shiny::runApp()
   ```
   Ou ouvrez `app.R` dans RStudio et cliquez sur **Run App**.

4. **Accéder au tableau de bord** dans le navigateur à l'adresse affichée dans la console (par défaut : http://127.0.0.1:xxxx).

> Les données (`SuperStore.csv`) sont incluses dans le dépôt, aucun téléchargement supplémentaire n'est nécessaire.

## 🎯 Compétences démontrées

- Développement d'une **application web analytique** avec R Shiny
- **Nettoyage et manipulation de données** avec le Tidyverse
- Création de **visualisations interactives** (Plotly, ggplot2)
- Analyse **exploratoire** : performance par catégorie, région et période, saisonnalité
- **Reporting reproductible** avec R Markdown
- **Déploiement** d'une application sur ShinyApps.io et gestion de version avec Git/GitHub

## 👤 Auteur

**Sylvain Kabange Mbuya** — [Profil GitHub](https://github.com/kabangesylvain-ui)
