---
output:
  word_document: default
  html_document: default
---
# 2. Structure du rapport

---
title: "Analyse de la Performance Commerciale"
author: "ARCHANGE MICHAEL"
date: "`r Sys.Date()`"
output:
  html_document:
    theme: flatly
    toc: true
    toc_float: true
    code_folding: show
---

```{r setup, include=FALSE}
# Configuration du rapport
knitr::opts_chunk$set(
  echo = TRUE,
  warning = FALSE,
  message = FALSE,
  fig.width = 10,
  fig.height = 6
)

library(tidyverse)
library(lubridate)
library(janitor)
library(knitr)
library(kableExtra)
library(patchwork)

# 2.1 Description des données
# Charger les données
data <- read.csv("SuperStore.csv") |> 
  clean_names() |> 
  mutate(
    order_date = mdy(order_date),
    ship_date = mdy(ship_date),
    sales = as.numeric(sales),
    category = as.factor(category),
    segment = as.factor(segment),
    region = as.factor(region)
  )
  
  # 2.2 Statistiques descriptives
# Aperçu des données
head(data, 10) |> 
  kable(caption = "Aperçu des données") |> 
  kable_styling(bootstrap_options = c("striped", "hover"))

# Statistiques globales
glimpse(data)

# 2.3 Volume des données
cat("Nombre de transactions :", nrow(data), "\n")
cat("Nombre de clients :", n_distinct(data$customer_name), "\n")
cat("Nombre de produits :", n_distinct(data$product_id), "\n")
cat("Période : de", min(data$order_date), "à", max(data$order_date))

# 3.1 Indicateurs clés
kpi <- tibble(
  Indicateur = c(
    "CA Total",
    "Profit Total",
    "Marge Globale",
    "Nombre Transactions",
    "Nombre Clients",
    "Nombre Produits",
    "Panier Moyen"
  ),
  Valeur = c(
    format(sum(data$sales), big.mark = " "),
    format(sum(data$profit), big.mark = " "),
    paste0(round(sum(data$profit)/sum(data$sales)*100, 1), "%"),
    format(nrow(data), big.mark = " "),
    format(n_distinct(data$customer_name), big.mark = " "),
    format(n_distinct(data$product_id), big.mark = " "),
    format(round(mean(data$sales), 2), big.mark = " ")
  )
)

kpi |> 
  kable(caption = "Indicateurs clés de performance") |> 
  kable_styling(bootstrap_options = c("striped", "hover"))
  
  
### Options de sortie

| Format | Commande |
|--------|----------|
| **HTML** | `rmarkdown::render("rapport.Rmd", output_format = "html_document")` |
| **PDF** | `rmarkdown::render("rapport.Rmd", output_format = "pdf_document")` |
| **Word** | `rmarkdown::render("rapport.Rmd", output_format = "word_document")` |

---

## 📂 Sauvegarder mon rapport

```r
# Si vous voulez sauvegarder le rapport avec les graphiques

ggsave("dashboard_ventes.png", last_plot(), width = 12, height = 8, dpi = 300)

install.packages("rmarkdown")
# Charger rmarkdown
library(rmarkdown)


## 
# 1. Installer si ce n'est pas déjà fait
if (!require(rmarkdown)) {
  install.packages("rmarkdown")
}

# 2. Charger
library(rmarkdown)

# 3. Générer le rapport
rmarkdown::render(
  input = "commerce.R",                    # Votre fichier source
  output_format = "html_document",          # Format de sortie
  output_file = "Analyse_Commerciale.html", # Nom du fichier final
  output_dir = "D:/R_Analyse/COMMERCIALE/"  # Dossier de destination
)


