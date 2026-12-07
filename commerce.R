# ========================================
# PROJET 1 : ANALYSE DE LA PERFORMANCE COMMERCIALE
# SCRIPT COMPLET - EXÉCUTION EN UNE SEULE FOIS
# ========================================

# 1. CHARGEMENT DES PACKAGES
cat("========================================\n")
cat("📦 CHARGEMENT DES PACKAGES\n")
cat("========================================\n\n")

suppressPackageStartupMessages({
  library(tidyverse)
  library(lubridate)
  library(corrplot)
  library(plotly)
  library(patchwork)
  library(scales)
})

cat("✅ Packages chargés avec succès\n\n")

# 2. IMPORT ET NETTOYAGE DES DONNÉES
cat("========================================\n")
cat("📥 IMPORT ET NETTOYAGE DES DONNÉES\n")
cat("========================================\n\n")

data <- read.csv("SuperStore.csv", stringsAsFactors = FALSE) |> 
  mutate(
    # Conversion des dates
    order_date = as.Date(order_date, format = "%m/%d/%Y"),
    ship_date = as.Date(ship_date, format = "%m/%d/%Y"),
    
    # Conversion des nombres
    sales = as.numeric(gsub(",", "", sales)),
    profit = as.numeric(profit),
    quantity = as.numeric(quantity),
    discount = as.numeric(discount),
    shipping_cost = as.numeric(shipping_cost),
    
    # Facteurs
    category = as.factor(category),
    segment = as.factor(segment),
    region = as.factor(region),
    ship_mode = as.factor(ship_mode),
    
    # Variables dérivées
    month = month(order_date, label = TRUE),
    year = year(order_date)
  ) |> 
  filter(!is.na(sales), !is.na(order_date))

cat("✅ Données chargées :", nrow(data), "lignes\n")
cat("💰 CA total :", format(sum(data$sales, na.rm = TRUE), big.mark = " "), "€\n")
cat("📅 Période :", min(data$order_date), "à", max(data$order_date), "\n\n")

# 3. CRÉATION DES OBJETS POUR LES GRAPHIQUES
cat("========================================\n")
cat("📊 CRÉATION DES OBJETS\n")
cat("========================================\n\n")

# CA par catégorie
ca_categorie <- data |> 
  group_by(category) |> 
  summarise(ca_total = sum(sales, na.rm = TRUE)) |> 
  arrange(desc(ca_total))

# CA par segment
ca_segment <- data |> 
  group_by(segment) |> 
  summarise(ca = sum(sales, na.rm = TRUE)) |> 
  arrange(desc(ca))

# CA par région
ca_region <- data |> 
  group_by(region) |> 
  summarise(ca = sum(sales, na.rm = TRUE)) |> 
  arrange(desc(ca))

# CA par mois
ca_mois <- data |> 
  mutate(mois = floor_date(order_date, "month")) |> 
  group_by(mois) |> 
  summarise(ca = sum(sales, na.rm = TRUE))

cat("✅ Objets créés : ca_categorie, ca_segment, ca_region, ca_mois\n\n")

# 4. EXPLORATION DES DONNÉES (EDA)
cat("========================================\n")
cat("🔍 EXPLORATION DES DONNÉES (EDA)\n")
cat("========================================\n\n")

cat("📊 Structure des données :\n")
glimpse(data)

cat("\n📊 Aperçu des données :\n")
print(head(data))

cat("\n📊 Statistiques descriptives :\n")
print(summary(data))

cat("\n📊 Noms des colonnes :\n")
print(names(data))

cat("\n📊 Dimension du dataset :", dim(data), "\n\n")

# 5. VISUALISATIONS EXPLORATOIRES
cat("========================================\n")
cat("📈 VISUALISATIONS EXPLORATOIRES\n")
cat("========================================\n\n")

# 5.1 Distribution des ventes
p1 <- ggplot(data, aes(x = sales)) +
  geom_histogram(bins = 50, fill = "steelblue", color = "white") +
  labs(
    title = "Distribution des montants des ventes",
    x = "Montant des ventes (€)",
    y = "Nombre de transactions"
  ) +
  theme_minimal()
print(p1)

# 5.2 Distribution des profits
p2 <- ggplot(data, aes(x = profit)) +
  geom_histogram(bins = 50, fill = "darkgreen", color = "white") +
  labs(
    title = "Distribution des profits",
    x = "Profit (€)",
    y = "Nombre de transactions"
  ) +
  theme_minimal()
print(p2)

# 5.3 Boxplot des ventes par catégorie
p3 <- ggplot(data, aes(x = category, y = sales, fill = category)) +
  geom_boxplot() +
  labs(
    title = "Distribution des ventes par catégorie de produit",
    x = "Catégorie",
    y = "Ventes (€)"
  ) +
  theme_minimal() +
  theme(legend.position = "none")
print(p3)

# 5.4 CA par catégorie
p4 <- ggplot(ca_categorie, aes(x = reorder(category, ca_total), y = ca_total, fill = category)) +
  geom_col(show.legend = FALSE) +
  geom_text(aes(label = round(ca_total/1000, 1)), hjust = -0.1) +
  coord_flip() +
  labs(
    title = "Chiffre d'affaires par catégorie de produit",
    x = "",
    y = "Chiffre d'affaires (k€)"
  ) +
  theme_minimal()
print(p4)

# 5.5 Évolution du CA mensuel
p5 <- ggplot(ca_mois, aes(x = mois, y = ca)) +
  geom_line(color = "steelblue", size = 1.2) +
  geom_smooth(method = "loess", color = "red", se = FALSE) +
  labs(
    title = "Évolution du chiffre d'affaires mensuel",
    x = "Date",
    y = "Chiffre d'affaires (€)"
  ) +
  theme_minimal()
print(p5)

# 5.6 Matrice de corrélation
data_num <- data |> 
  select(sales, quantity, discount, profit, shipping_cost)

cor_matrix <- cor(data_num, use = "complete.obs")

corrplot(cor_matrix, 
         method = "color", 
         type = "upper",
         tl.col = "black",
         addCoef.col = "black",
         number.cex = 0.8)

# 5.7 CA par segment client
p6 <- ggplot(ca_segment, aes(x = reorder(segment, ca), y = ca, fill = segment)) +
  geom_col(show.legend = FALSE) +
  geom_text(aes(label = round(ca/1000, 1)), hjust = -0.1) +
  coord_flip() +
  labs(
    title = "Chiffre d'affaires par segment client",
    x = "",
    y = "Chiffre d'affaires (k€)"
  ) +
  theme_minimal()
print(p6)

# 5.8 CA par région
p7 <- ggplot(ca_region, aes(x = reorder(region, ca), y = ca, fill = region)) +
  geom_col(show.legend = FALSE) +
  geom_text(aes(label = round(ca/1000, 1)), hjust = -0.1) +
  coord_flip() +
  labs(
    title = "Chiffre d'affaires par région",
    x = "",
    y = "Chiffre d'affaires (k€)"
  ) +
  theme_minimal()
print(p7)

# 5.9 Dashboard des graphiques
(p1 + p2) / (p3 + p4) +
  plot_annotation(
    title = "Tableau de bord des ventes - Partie 1",
    subtitle = "Analyse des performances commerciales"
  )

(p5 + p6) / (p7 + plot_spacer()) +
  plot_annotation(
    title = "Tableau de bord des ventes - Partie 2",
    subtitle = "Analyse des performances commerciales"
  )

# 6. ANALYSE APPROFONDIE
cat("========================================\n")
cat("📊 ANALYSE APPROFONDIE\n")
cat("========================================\n\n")

# 6.1 Performance par catégorie
performance_categorie <- data |> 
  group_by(category) |> 
  summarise(
    nb_transactions = n(),
    ca_total = sum(sales, na.rm = TRUE),
    profit_total = sum(profit, na.rm = TRUE),
    marge_moyenne = mean(profit / sales, na.rm = TRUE) * 100,
    quantite_totale = sum(quantity),
    panier_moyen = mean(sales, na.rm = TRUE),
    profit_moyen = mean(profit, na.rm = TRUE),
    remise_moyenne = mean(discount, na.rm = TRUE) * 100
  ) |> 
  arrange(desc(ca_total))

cat("\n📊 Performance par catégorie :\n")
print(performance_categorie)

# 6.2 Performance par segment
performance_segment <- data |> 
  group_by(segment) |> 
  summarise(
    nb_clients = n_distinct(customer_name),
    nb_transactions = n(),
    ca_total = sum(sales, na.rm = TRUE),
    profit_total = sum(profit, na.rm = TRUE),
    marge_moyenne = mean(profit / sales, na.rm = TRUE) * 100,
    panier_moyen = mean(sales, na.rm = TRUE)
  ) |> 
  arrange(desc(ca_total))

cat("\n📊 Performance par segment :\n")
print(performance_segment)

# 6.3 Performance par région
performance_region <- data |> 
  group_by(region) |> 
  summarise(
    nb_transactions = n(),
    ca_total = sum(sales, na.rm = TRUE),
    profit_total = sum(profit, na.rm = TRUE),
    marge_moyenne = mean(profit / sales, na.rm = TRUE) * 100,
    panier_moyen = mean(sales, na.rm = TRUE)
  ) |> 
  arrange(desc(ca_total))

cat("\n📊 Performance par région :\n")
print(performance_region)

# 6.4 Top pays
top_pays <- data |> 
  group_by(country) |> 
  summarise(ca = sum(sales, na.rm = TRUE)) |> 
  arrange(desc(ca)) |> 
  head(10)

cat("\n📊 Top 10 pays :\n")
print(top_pays)

# 6.5 CA par année
ca_annee <- data |> 
  group_by(year) |> 
  summarise(
    ca = sum(sales, na.rm = TRUE),
    profit = sum(profit, na.rm = TRUE),
    nb_transactions = n()
  ) |> 
  mutate(
    variation_ca = (ca - lag(ca)) / lag(ca) * 100,
    variation_profit = (profit - lag(profit)) / lag(profit) * 100
  )

cat("\n📊 CA par année :\n")
print(ca_annee)

# 6.6 Top produits
top_produits <- data |> 
  group_by(product_name, category, sub_category) |> 
  summarise(
    ca = sum(sales, na.rm = TRUE),
    profit = sum(profit, na.rm = TRUE),
    nb_ventes = n(),
    marge = mean(profit / sales, na.rm = TRUE) * 100
  ) |> 
  arrange(desc(ca)) |> 
  head(10)

cat("\n📊 Top 10 produits par CA :\n")
print(top_produits)

# 6.7 Matrice BCG
performance_categorie <- performance_categorie |> 
  mutate(
    part_ca = ca_total / sum(ca_total) * 100,
    part_profit = profit_total / sum(profit_total) * 100
  )

p8 <- ggplot(performance_categorie, aes(x = part_ca, y = part_profit, size = profit_total, color = category)) +
  geom_point(alpha = 0.7) +
  geom_hline(yintercept = mean(performance_categorie$part_profit), linetype = "dashed") +
  geom_vline(xintercept = mean(performance_categorie$part_ca), linetype = "dashed") +
  geom_text(aes(label = category), vjust = -0.5, size = 3) +
  labs(
    title = "Matrice CA vs Profit par catégorie",
    x = "Part du CA (%)",
    y = "Part du Profit (%)",
    size = "Profit (€)"
  ) +
  theme_minimal()
print(p8)

# 7. INDICATEURS CLÉS (KPI)
cat("========================================\n")
cat("📋 INDICATEURS CLÉS (KPI)\n")
cat("========================================\n\n")

indicateurs <- list(
  ca_total = sum(data$sales, na.rm = TRUE),
  profit_total = sum(data$profit, na.rm = TRUE),
  nb_transactions = nrow(data),
  nb_clients = n_distinct(data$customer_name),
  nb_produits = n_distinct(data$product_id),
  nb_categories = n_distinct(data$category),
  nb_regions = n_distinct(data$region),
  marge_globale = sum(data$profit, na.rm = TRUE) / sum(data$sales, na.rm = TRUE) * 100,
  panier_moyen = mean(data$sales, na.rm = TRUE),
  profit_moyen = mean(data$profit, na.rm = TRUE)
)

kpi <- tibble(
  Indicateur = names(indicateurs),
  Valeur = unlist(indicateurs)
)

print(kpi)

cat("\n=== SYNTHÈSE GLOBALE ===\n")
cat("CA total :", format(kpi$Valeur[kpi$Indicateur == "ca_total"], big.mark = " "), "€\n")
cat("Profit total :", format(kpi$Valeur[kpi$Indicateur == "profit_total"], big.mark = " "), "€\n")
cat("Marge globale :", round(kpi$Valeur[kpi$Indicateur == "marge_globale"], 1), "%\n")
cat("Nombre de transactions :", format(kpi$Valeur[kpi$Indicateur == "nb_transactions"], big.mark = " "), "\n")
cat("Nombre de clients :", format(kpi$Valeur[kpi$Indicateur == "nb_clients"], big.mark = " "), "\n")
cat("Panier moyen :", format(round(kpi$Valeur[kpi$Indicateur == "panier_moyen"], 2), big.mark = " "), "€\n")

# 8. RECOMMANDATIONS
cat("========================================\n")
cat("💡 RECOMMANDATIONS BUSINESS\n")
cat("========================================\n\n")

# 8.1 Top catégories
top_categories <- performance_categorie |> 
  arrange(desc(ca_total)) |> 
  head(3)

cat("=== RECOMMANDATION 1 : DÉVELOPPER LES CATÉGORIES STARS ===\n\n")
cat("📌 Constat :\n")
for (i in 1:nrow(top_categories)) {
  cat("  - ", top_categories$category[i], ": ", 
      format(top_categories$ca_total[i], big.mark = " "), "€ CA",
      " (marge de ", round(top_categories$marge_moyenne[i], 1), "%)\n")
}

cat("\n💡 Recommandations :\n")
cat("  ✓ Augmenter l'investissement marketing sur ces catégories\n")
cat("  ✓ Développer des gammes complémentaires\n")
cat("  ✓ Mettre en avant ces produits en vitrine\n")
cat("  ✓ Proposer des offres groupées premium\n")

# 8.2 Tableau des recommandations
recommandations <- tibble(
  Axe = c(
    "Produit",
    "Produit",
    "Client",
    "Client",
    "Géographique",
    "Géographique",
    "Prix",
    "Opérations",
    "Digital"
  ),
  Recommandation = c(
    "Développer les catégories stars",
    "Optimiser les catégories sous-performantes",
    "Fidéliser les segments clés",
    "Développer les segments à potentiel",
    "Renforcer les régions performantes",
    "Développer les régions en croissance",
    "Optimiser la stratégie prix et promos",
    "Optimiser les opérations",
    "Développer le digital"
  ),
  Priorite = c(1:9)
) |> 
  mutate(
    Impact = case_when(
      Priorite <= 3 ~ "Élevé",
      Priorite <= 6 ~ "Moyen",
      TRUE ~ "Faible"
    ),
    Delai = case_when(
      Priorite <= 3 ~ "Court terme (1-3 mois)",
      Priorite <= 6 ~ "Moyen terme (3-6 mois)",
      TRUE ~ "Long terme (6-12 mois)"
    )
  )

print(recommandations)

p9 <- ggplot(recommandations, aes(x = reorder(Recommandation, Priorite), y = Priorite, fill = Impact)) +
  geom_col(show.legend = TRUE) +
  coord_flip() +
  labs(
    title = "Recommandations business prioritaires",
    subtitle = "Axe stratégique et niveau d'impact",
    x = "",
    y = "Priorité (1 = plus urgent)"
  ) +
  theme_minimal() +
  scale_fill_manual(values = c("Élevé" = "#E74C3C", "Moyen" = "#F39C12", "Faible" = "#2ECC71"))
print(p9)

# 9. CONCLUSION
cat("\n========================================\n")
cat("✅ ANALYSE TERMINÉE AVEC SUCCÈS !\n")
cat("========================================\n")
cat("📊", nrow(data), "lignes analysées\n")
cat("💰", format(sum(data$sales, na.rm = TRUE), big.mark = " "), "€ de CA\n")
cat("📈", n_distinct(data$category), "catégories\n")
cat("🌍", n_distinct(data$region), "régions\n")
cat("👥", n_distinct(data$customer_name), "clients\n")
cat("========================================\n")

# 10. LANCEMENT DU DASHBOARD (optionnel)
cat("\n========================================\n")
cat("🚀 LANCEMENT DU DASHBOARD (optionnel)\n")
cat("========================================\n\n")

# Pour lancer le dashboard, décommentez la ligne ci-dessous :
# source("commerce.R")


cat("🚀 Lancement du dashboard...\n")
source("commerce.R")
