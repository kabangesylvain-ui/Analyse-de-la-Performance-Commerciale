<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:1e3c72,100:2a5298&height=200&section=header&text=Performance%20Commerciale&fontSize=48&fontColor=ffffff&animation=fadeIn&fontAlignY=38&desc=Tableau%20de%20bord%20interactif%20R%20Shiny%20%C2%B7%20SuperStore%202011-2014&descSize=19&descAlignY=60" alt="Bannière Analyse de la Performance Commerciale" width="100%">

<img src="https://readme-typing-svg.herokuapp.com?font=Fira+Code&weight=600&size=20&pause=1200&color=2A5298&center=true&vCenter=true&width=780&lines=12%2C6+M%E2%82%AC+de+chiffre+d'affaires+analys%C3%A9s;51+290+transactions+%C2%B7+4+ans+de+donn%C3%A9es+(2011-2014);Dashboard+R+Shiny+interactif+en+5+vues;Cat%C3%A9gories+%C2%B7+R%C3%A9gions+%C2%B7+Temps+%C2%B7+Saisonnalit%C3%A9" alt="Texte animé">

<br>

![R](https://img.shields.io/badge/R-4.x-276DC3?logo=r&logoColor=white)
![Shiny](https://img.shields.io/badge/Shiny-Dashboard-1f6feb)
![Plotly](https://img.shields.io/badge/Plotly-Interactif-3F4F75?logo=plotly&logoColor=white)
![ggplot2](https://img.shields.io/badge/ggplot2-Visualisation-E6007A)
![Tidyverse](https://img.shields.io/badge/Tidyverse-Data-1A162D)
![R Markdown](https://img.shields.io/badge/R_Markdown-Rapport-orange)
![ShinyApps.io](https://img.shields.io/badge/H%C3%A9bergement-ShinyApps.io-0E6AC7)

<br>

<a href="https://kabangesylvain-data.shinyapps.io/analyse-commerciale/"><img src="https://img.shields.io/badge/Tester%20la%20d%C3%A9mo%20en%20ligne-ShinyApps.io-1f6feb?style=for-the-badge" alt="Tester la démo en ligne"></a>

*Aucune installation requise : l'application est hébergée sur ShinyApps.io.*

**Projet Master 2 · Data Science · Analyse décisionnelle**

</div>

---

> **En 30 secondes.** Dashboard R Shiny déployé en ligne, bâti sur **51 290 transactions** (2011-2014) : **12,6 M€ de chiffre d'affaires**, **1,47 M€ de profit** (marge d'environ 11,6 %), 3 catégories, 13 régions. Trois constats ressortent : **Technology** tire la rentabilité, **Furniture** dilue la marge, et **Southeast Asia** vend beaucoup pour très peu de profit (2 % de marge).

---

## 📑 Table des matières

| | Section | | Section |
|---|---------|---|---------|
| 1 | [Contexte et objectif](#-contexte-et-objectif) | 8 | [Contrôle de cohérence](#-contrôle-de-cohérence) |
| 2 | [Le problème central](#-le-problème-central) | 9 | [Analyse critique](#-analyse-critique) |
| 3 | [Description du projet](#-description-du-projet) | 10 | [Lancer le projet en local](#-lancer-le-projet-en-local) |
| 4 | [Fonctionnement](#-fonctionnement) | 11 | [Structure du projet](#-structure-du-projet) |
| 5 | [Démonstration commentée](#-démonstration-commentée) | 12 | [Stack technique](#-stack-technique) |
| 6 | [Ce que les données révèlent](#-ce-que-les-données-révèlent) | 13 | [Compétences démontrées](#-compétences-démontrées) |
| 7 | [Pistes métier](#-pistes-métier) | 14 | [Limites et perspectives](#-limites-et-perspectives) |

---

## 🎯 Contexte et objectif

Une équipe commerciale dispose de quatre années de ventes (jeu de données **SuperStore**, 51 290 lignes) mais d'aucun moyen rapide de répondre à des questions simples :

- Quelles **catégories** rapportent vraiment de l'argent ?
- Quelles **régions** sont rentables, et lesquelles ne le sont pas ?
- L'activité **progresse-t-elle** d'une année à l'autre ?
- Existe-t-il une **saisonnalité** à anticiper ?

**Objectif :** concevoir un tableau de bord interactif d'aide à la décision, accessible en ligne sans installation, qui transforme les données brutes en indicateurs lisibles et filtrables en temps réel par période, région et catégorie.

| # | Objectif spécifique |
|---|---------------------|
| 1 | Afficher les indicateurs clés (chiffre d'affaires, profit, transactions) dès l'ouverture |
| 2 | Comparer les catégories de produits sur le CA, le profit et la marge |
| 3 | Comparer les régions et les pays, et repérer les zones peu rentables |
| 4 | Suivre l'évolution dans le temps et mettre en évidence la saisonnalité |
| 5 | Donner accès aux données détaillées derrière chaque chiffre |
| 6 | Déployer l'application en ligne et documenter la méthodologie |

## 🧩 Le problème central

> **Comment transformer 51 290 lignes de ventes en un outil interactif qui permet à un décideur non technique de repérer en quelques clics où l'activité crée de la valeur, et où elle en détruit ?**

| Difficulté | Pourquoi c'est difficile | Réponse apportée |
|------------|--------------------------|------------------|
| **Le CA ne dit pas la rentabilité** | Un chiffre d'affaires élevé peut cacher une marge très faible (Furniture : 7 %, Southeast Asia : 2 %) | CA, profit et marge affichés côte à côte |
| **Données brutes et volumineuses** | 51 290 lignes sont illisibles telles quelles | Agrégation par catégorie, région, pays, mois et année |
| **Utilisateur non technique** | Un script R n'est pas utilisable par une équipe commerciale | Interface Shiny avec filtres et tables recherchables |
| **Accessibilité** | Un outil local reste confidentiel | Déploiement sur ShinyApps.io, accessible par un simple lien |
| **Reproductibilité** | Une analyse non documentée n'est pas vérifiable | Code versionné sur GitHub et rapport R Markdown |

## 📖 Description du projet

L'application est un **tableau de bord R Shiny** (`shinydashboard`) à cinq vues. Trois **filtres globaux** (période, région, catégorie) se trouvent dans le menu latéral et mettent à jour les indicateurs, les graphiques et les tables.

| Vue | Question métier | Contenu |
|-----|-----------------|---------|
| **Vue d'ensemble** | Où en est l'activité ? | 3 KPIs, CA par catégorie, CA par région |
| **Analyse par catégorie** | Quelles catégories rapportent vraiment ? | Tableau CA / profit / marge / transactions / panier moyen, nuage CA vs profit |
| **Analyse géographique** | Où vend-on, et où gagne-t-on ? | CA par région, top pays, tableau de performance par région |
| **Analyse temporelle** | Comment l'activité évolue-t-elle ? | CA mensuel et annuel, évolution du CA, saisonnalité |
| **Données** | Quelles lignes sous-tendent les chiffres ? | Table filtrée avec recherche, tri et pagination |

Un **rapport d'analyse** (R Markdown, exporté en HTML et Word) détaille la méthodologie et les conclusions de l'étude exploratoire.

## 🔄 Fonctionnement

```mermaid
flowchart LR
    A["📄 SuperStore.csv<br/>51 290 lignes · 2011-2014"] --> B["🧹 commerce.R<br/>nettoyage · agrégations"]
    B --> C["⚙️ Application Shiny<br/>interface + serveur"]
    F["🎛️ Filtres<br/>période · région · catégorie"] --> C
    C --> D["📊 KPIs · graphiques Plotly<br/>tables interactives"]
    D --> E["🌐 ShinyApps.io<br/>accès en ligne"]
```

## 📸 Démonstration commentée

Les captures suivent le parcours d'un utilisateur : **vue d'ensemble → catégories → géographie → temps → données**. Chacune est expliquée : ce qu'on **observe**, ce que ça **signifie**, et la **piste métier** qui en découle.

### Étape 1 · Vue d'ensemble

<p align="center">
  <img src="Image/dashboard.png" alt="Vue d'ensemble du dashboard" width="90%">
</p>

| | |
|---|---|
| 👁️ **Observation** | Le menu latéral propose 5 vues et 3 filtres (période du 01/01/2011 au 31/12/2014, région, catégorie). Trois tuiles KPI : **12 643 k€** de chiffre d'affaires, **1 469 k€** de profit, **51 290** transactions. En dessous, deux graphiques en barres : le **CA par catégorie** (Technology > Furniture > Office Supplies) et le **CA par région** (Central en tête avec environ 2,8 M€, Canada en dernier). |
| 🧠 **Interprétation** | En cinq secondes, l'utilisateur sait où en est l'activité. Les trois catégories sont proches en CA, alors que les régions sont **très inégales** : Central pèse à lui seul environ 22 % du total. La marge globale (environ 11,6 %) peut se déduire des KPIs mais n'est pas affichée. |
| 💼 **Piste métier** | Ajouter un quatrième KPI « marge globale », l'indicateur le plus utile pour juger la rentabilité. |

### Étape 2 · Analyse par catégorie

<p align="center">
  <img src="Image/categorie.png" alt="Analyse par catégorie" width="90%">
</p>

| | |
|---|---|
| 👁️ **Observation** | Un tableau triable avec recherche : pour chaque catégorie, le **CA**, le **profit**, la **marge**, le nombre de **transactions** et le **panier moyen**. En dessous, un nuage de points « CA vs Profit par catégorie » avec trois points. |
| 🧠 **Interprétation** | Ces trois catégories racontent trois histoires différentes. **Technology** combine le plus gros CA et la meilleure marge. **Furniture** réalise un CA élevé mais la marge la plus faible. **Office Supplies** fonctionne au volume, avec 31 273 transactions pour un petit panier. Le nuage de points rend visible l'écart entre CA et profit : Furniture est le point le plus bas pour un CA moyen. |
| 💼 **Piste métier** | Auditer les remises et les coûts de Furniture, et chercher à augmenter le panier d'Office Supplies (ventes croisées, lots). |

**Lecture comparée** (calculée à partir des valeurs du tableau) :

| Catégorie | Part du CA | Part du profit | Marge | Transactions | Panier moyen |
|-----------|-----------:|---------------:|------:|-------------:|-------------:|
| **Technology** | 37,5 % | **45,2 %** | 14 % | 10 141 | 467,87 |
| **Furniture** | 32,5 % | **19,5 %** | 7 % | 9 876 | 416,25 |
| **Office Supplies** | 30,0 % | 35,3 % | 13,7 % | 31 273 | 121,11 |

> Furniture représente un tiers du CA mais seulement un cinquième du profit : c'est le point faible de la rentabilité.

### Étape 3 · Analyse géographique

#### 3.1 · CA par région et top pays

<p align="center">
  <img src="Image/cap.png" alt="CA par région et top pays" width="90%">
</p>

| | |
|---|---|
| 👁️ **Observation** | Deux panneaux : « CA par région » (en vert) et « Top pays » (en orange). Les barres s'affichent ici comme de **fines lignes horizontales**, avec les noms sur l'axe du bas. Pour les pays, **United States** est très loin devant (environ 2,3 M€), suivi de l'**Australie** (environ 0,9 M€) et de la **France** (environ 0,86 M€). |
| 🧠 **Interprétation** | Malgré un rendu perfectible, l'information tient : le marché américain pèse environ **18 % du CA total**, tandis que les autres pays se situent entre 0,4 et 0,9 M€. L'activité est donc **concentrée sur un pays dominant** et un groupe de marchés intermédiaires. |
| 💼 **Piste métier** | Mesurer la dépendance au marché américain et évaluer le potentiel des marchés intermédiaires (Australie, France, Chine, Allemagne). |

#### 3.2 · Performance par région

<p align="center">
  <img src="Image/performance.png" alt="Performance par région" width="90%">
</p>

| | |
|---|---|
| 👁️ **Observation** | Un tableau de 13 régions (10 affichées par page) avec CA, profit, marge et transactions. **Central** : 2 822 399 de CA, marge de 11 %. **Southeast Asia** : 884 438 de CA mais seulement **17 852 de profit, soit 2 % de marge**. **North Asia** : 848 349 de CA avec **19,5 % de marge**. **Central Asia** : 17,6 %. **EMEA** : 5,4 %. |
| 🧠 **Interprétation** | C'est la table la plus riche du projet : elle **sépare le volume de la valeur**. Southeast Asia a un CA proche de celui de North Asia, mais génère **dix fois moins de profit**. À l'inverse, North Asia et Central Asia sont modestes en CA mais très rentables. Les 4 premières régions (Central, South, North, Oceania) font environ **54 % du CA**. |
| 💼 **Piste métier** | Investiguer Southeast Asia (remises, coûts logistiques, mix produit) et étudier le potentiel de croissance de North Asia et Central Asia. |

### Étape 4 · Analyse temporelle

#### 4.1 · CA mensuel et annuel

<p align="center">
  <img src="Image/temporelle.png" alt="CA mensuel et annuel" width="90%">
</p>

| | |
|---|---|
| 👁️ **Observation** | À gauche, le **CA mensuel** cumulé par mois de l'année : bas en février (environ 0,55 M€), haut en novembre et décembre (environ 1,55 et 1,58 M€), avec un pic en juin (environ 1,27 M€) suivi d'un creux en juillet. À droite, le **CA annuel** : environ 2,3 M€ en 2011, 2,7 M€ en 2012, 3,4 M€ en 2013 et plus de 4,3 M€ en 2014. |
| 🧠 **Interprétation** | Deux messages. **Une croissance soutenue** : le CA annuel a presque doublé en trois ans (environ ×1,9). **Une saisonnalité marquée** : décembre vaut environ 2,9 fois février, et octobre-décembre concentrent environ **un tiers du CA** annuel. |
| 💼 **Piste métier** | Anticiper les stocks et les campagnes avant le quatrième trimestre, et imaginer des actions pour lisser les creux (février, juillet). |

#### 4.2 · Évolution du CA mois par mois

<p align="center">
  <img src="Image/evaluation.png" alt="Évolution du chiffre d'affaires" width="90%">
</p>

| | |
|---|---|
| 👁️ **Observation** | Une courbe mensuelle de janvier 2011 à décembre 2014. Le CA passe d'environ **100 k€** à plus de **500 k€** par mois, avec un maximum d'environ 555 k€ à l'automne 2014. La courbe est en dents de scie. |
| 🧠 **Interprétation** | La tendance haussière est nette, et les pics se répètent chaque fin d'année (décembre 2011, 2012, 2013, puis fin 2014). Les oscillations régulières confirment le **caractère saisonnier** de l'activité : une moyenne annuelle seule masquerait ces variations. |
| 💼 **Piste métier** | Utiliser cette série pour bâtir une prévision (modèle saisonnier) et fixer des objectifs mensuels réalistes. |

#### 4.3 · Saisonnalité du CA moyen

<p align="center">
  <img src="Image/saisonnalite.png" alt="Saisonnalité du CA moyen" width="90%">
</p>

| | |
|---|---|
| 👁️ **Observation** | La courbe du **CA moyen par mois** (en € par transaction) varie de **228 € en avril** à **260 € en janvier et en octobre**. Août est aussi haut (environ 255 €), et septembre bas (environ 240 €). |
| 🧠 **Interprétation** | L'écart est d'environ 30 € (environ 14 %) : c'est **faible** par rapport à l'écart de CA mensuel (×2,9 entre février et décembre). Cela suggère que le pic de fin d'année vient du **nombre de transactions** et non d'un panier plus élevé. Janvier combine un CA total bas et un montant moyen élevé : peu de ventes, mais de valeur unitaire plus forte. |
| 💼 **Piste métier** | Pour augmenter le CA, agir sur le **volume** en période creuse plutôt que sur la valeur du panier. |

### Étape 5 · Données détaillées

<p align="center">
  <img src="Image/data.png" alt="Données filtrées" width="90%">
</p>

| | |
|---|---|
| 👁️ **Observation** | Une table « Données filtrées » avec recherche : `order_id`, `order_date`, `customer_name`, `category`, `segment` (Consumer, Corporate, Home Office), `region`, `sales` et `profit`. Plusieurs lignes ont un **profit négatif** : par exemple −319,46 pour une vente Technology de 912 en Oceania, ou −122,80 pour une vente de 338 en Southeast Asia. |
| 🧠 **Interprétation** | Cette vue permet de **vérifier les chiffres** : un utilisateur peut descendre jusqu'à la ligne de commande derrière un indicateur. Elle montre aussi qu'une partie des ventes est **déficitaire**, ce qui explique les marges faibles de certaines zones (Southeast Asia en compte plusieurs). On remarque que le même `order_id` apparaît sur plusieurs lignes (par exemple IN-2011-47883) : une « transaction » correspond donc à une **ligne de commande** et non à une commande. |
| 💼 **Piste métier** | Isoler les lignes à profit négatif et chercher leur cause commune (remises trop fortes, produits, régions). |

## 🔑 Ce que les données révèlent

| # | Constat | Chiffres | Lecture |
|---|---------|----------|---------|
| 1 | **Technology tire la rentabilité** | 37,5 % du CA, 45,2 % du profit, marge de 14 % | La catégorie la plus rentable est aussi la plus grosse |
| 2 | **Furniture dilue la marge** | 32,5 % du CA, 19,5 % du profit, marge de 7 % | Beaucoup de CA, peu de valeur créée |
| 3 | **Office Supplies fonctionne au volume** | 61 % des transactions, panier moyen de 121 €, marge de 13,7 % | Petits paniers mais bonne marge |
| 4 | **Concentration géographique** | Central ≈ 22 % du CA, 4 régions ≈ 54 %, États-Unis ≈ 18 % | Activité dépendante de quelques zones |
| 5 | **Southeast Asia : CA sans profit** | 884 k€ de CA, 17,9 k€ de profit, marge de 2 % | Zone à auditer en priorité |
| 6 | **Zones rentables mais modestes** | North Asia 19,5 %, Central Asia 17,6 %, North 15,6 % | Potentiel de développement |
| 7 | **Croissance forte** | ≈ 2,3 M€ (2011) → ≈ 4,3 M€ (2014), soit ×1,9 | Activité en expansion |
| 8 | **Saisonnalité du volume** | Décembre ≈ 2,9 × février, octobre-décembre ≈ ⅓ du CA | À anticiper dans les stocks et les campagnes |
| 9 | **Panier moyen stable** | 228 à 260 € selon le mois | Le pic de fin d'année est un effet de volume |

## 🧭 Pistes métier

> Ces pistes sont des **hypothèses à valider** avec les équipes concernées. Le jeu de données ne contient pas, dans les vues présentées, les remises ni les coûts.

| Axe | Action envisagée |
|-----|------------------|
| **Rentabilité** | Revoir les prix, les remises et les coûts de Furniture ; analyser les lignes à profit négatif |
| **Géographie** | Auditer Southeast Asia ; développer North Asia et Central Asia ; réduire la dépendance au marché américain |
| **Calendrier** | Préparer le quatrième trimestre (stocks, campagnes) ; lancer des actions de relance en février et juillet |
| **Panier** | Augmenter le panier d'Office Supplies par des ventes croisées |

## 🧪 Contrôle de cohérence

Les chiffres des différentes vues se recoupent. Ces vérifications sont calculées à partir des valeurs visibles sur les captures.

| Contrôle | Calcul | Résultat |
|----------|--------|----------|
| CA total = somme des catégories | 4 744 691 + 4 110 884 + 3 787 330 | 12 642 905 ≈ 12 643 k€ ✅ |
| Profit total = somme des catégories | 663 779 + 286 782 + 518 474 | 1 469 035 ≈ 1 469 k€ ✅ |
| Transactions totales | 10 141 + 9 876 + 31 273 | 51 290 ✅ |
| Marge = profit / CA | 14,0 % · 7,0 % · 13,7 % | Identique au tableau ✅ |
| Panier moyen = CA / transactions | 4 744 691 / 10 141 | 467,9 ≈ 467,87 ✅ |
| CA annuel cumulé | ≈ 2,3 + 2,7 + 3,4 + 4,3 | ≈ 12,6 M€ ✅ |
| CA moyen global vs saisonnalité | 12 642 905 / 51 290 | ≈ 246 €, dans la plage 228-260 € ✅ |

## 🔬 Analyse critique

Un bon projet de données documente aussi ses **défauts**. Voici ceux observés sur les captures, avec le correctif prévu.

| Constat | Où | Cause probable | Correctif prévu |
|---------|-----|----------------|-----------------|
| Barres rendues comme de **fines lignes**, étiquette « CA (€) » sous l'axe des catégories | Géographie (`cap.png`) | Orientation horizontale mal paramétrée dans Plotly | Barres verticales, ou `orientation = "h"` avec x et y échangés |
| Axe des années affiché « 2 010,5 / 2 011,5 » | Temporel (`temporelle.png`) | L'année est traitée comme un nombre continu | `factor(year)` ou `dtick = 1` |
| Barres **noires** à partir de la 7ᵉ région | Vue d'ensemble | Palette de 6 couleurs pour 13 régions | Une couleur unique ou une palette étendue |
| « Transactions » = **lignes** de commande, donc « panier moyen » = CA moyen par ligne | Toutes les vues | Comptage des lignes et non des `order_id` distincts | `n_distinct(order_id)` pour compter les commandes |
| Dates au format brut `2011-01-01T00:00:00Z` | Données | Date non formatée à l'affichage | Convertir avec `as.Date()` |
| Décimales non arrondies (−122,8005) | Données | Pas de formatage des nombres | `round(x, 2)` ou formatage monétaire dans DT |
| Nuage CA vs profit **sans étiquettes** | Catégorie | Aucune légende ni couleur par catégorie | Colorer par catégorie et ajouter les noms |
| Unité « € » alors que SuperStore est en général diffusé en **dollars** | Toutes les vues | Unité non vérifiée à la source | Confirmer l'unité et corriger les libellés |
| Fichier `evaluation.png` qui montre l'**évolution du CA** | Captures | Nom de fichier peu explicite | Renommer (facultatif) |
| Filigrane « Activer Windows » | Plusieurs captures | Captures prises sans activation | Recadrer ou refaire les captures |

## 💻 Lancer le projet en local

### Prérequis

- [R](https://cran.r-project.org/) 4.0 ou supérieur
- [RStudio](https://posit.co/download/rstudio-desktop/) (recommandé)
- Git

<details open>
<summary><b>📦 Étapes d'installation</b></summary>

**1. Cloner le dépôt**

```bash
git clone https://github.com/kabangesylvain-ui/Analyse-de-la-Performance-Commerciale.git
cd Analyse-de-la-Performance-Commerciale
```

**2. Installer les packages R** (dans la console R)

```r
install.packages(c(
  "shiny", "shinydashboard", "tidyverse",
  "plotly", "ggplot2", "DT", "rmarkdown"
))
```

**3. Lancer l'application**

```r
shiny::runApp()
```

Ou ouvrez `app.R` dans RStudio et cliquez sur **Run App**.

**4. Ouvrir le tableau de bord** dans le navigateur, à l'adresse affichée dans la console (par défaut : http://127.0.0.1:xxxx).

</details>

> Les données (`SuperStore.csv`) sont incluses dans le dépôt : aucun téléchargement supplémentaire n'est nécessaire.

## 📁 Structure du projet

<details>
<summary><b>Afficher l'arborescence</b></summary>

```
Analyse-de-la-Performance-Commerciale/
├── Image/                                        # Captures d'écran du README
├── rsconnect/                                    # Configuration de déploiement ShinyApps.io
├── app.R                                         # Application Shiny (point d'entrée)
├── ui_dashboard.rds / server_dashboard.rds       # Interface et logique serveur sauvegardées
├── commerce.R                                    # Analyse exploratoire et traitement des données
├── SuperStore.csv                                # Jeu de données source
├── Analyse-de-la-Performance-Commerciale.html    # Rapport d'analyse généré
├── Analyse-de-la-Performance-Commerciale.docx    # Version Word du rapport
├── Analyse de la Performance Commerciale.md      # Version Markdown du rapport
├── COMMERCIALE.Rproj                             # Projet RStudio
├── .gitignore                                    # Fichiers exclus (temporaires R, sessions locales)
└── README.md
```

</details>

## 🔧 Stack technique

| Catégorie | Technologies |
|-----------|--------------|
| **Langage** | R |
| **Application web** | Shiny, shinydashboard |
| **Manipulation de données** | Tidyverse (dplyr, tidyr, readr) |
| **Visualisation** | Plotly, ggplot2 |
| **Tables interactives** | DT |
| **Rapports** | R Markdown (HTML, Word) |
| **Versioning** | Git et GitHub |
| **Hébergement** | ShinyApps.io |

## 🏆 Compétences démontrées

- Développement d'une **application web analytique** avec R Shiny, de la conception au déploiement
- **Nettoyage et agrégation** de données avec le Tidyverse
- **Visualisation interactive** (Plotly, ggplot2) et tables dynamiques (DT)
- **Analyse exploratoire** : rentabilité par catégorie et région, tendance, saisonnalité
- **Esprit critique** : distinction entre CA et profit, contrôle de cohérence des chiffres, identification des défauts de l'outil
- **Reporting reproductible** avec R Markdown
- **Mise en production** sur ShinyApps.io et gestion de version avec Git

## 🚧 Limites et perspectives

**Limites**

- L'analyse est **descriptive** : elle explique le passé, sans modèle de prévision.
- Les remises et les coûts ne sont pas exploités dans les vues présentées, ce qui limite l'explication des marges faibles.
- Quatre années de données permettent de repérer une saisonnalité, mais pas de la **confirmer statistiquement**.
- Les « transactions » comptent des lignes de commande, ce qui fausse légèrement la notion de panier moyen.

**Perspectives**

- Ajouter un **KPI de marge globale** et un indicateur de croissance annuelle
- Corriger les graphiques signalés dans l'analyse critique
- Analyser l'impact des **remises** sur la marge
- Ajouter une analyse par **segment** (Consumer, Corporate, Home Office)
- Intégrer une **prévision** saisonnière du chiffre d'affaires
- Figer l'environnement avec `renv` pour une reproductibilité complète

---

<div align="center">

### 👤 Auteur

**Sylvain Kabange Mbuya** · Master 2 Data Science

[![GitHub](https://img.shields.io/badge/GitHub-kabangesylvain--ui-181717?logo=github)](https://github.com/kabangesylvain-ui)

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:2a5298,100:1e3c72&height=100&section=footer" alt="" width="100%">

</div>
