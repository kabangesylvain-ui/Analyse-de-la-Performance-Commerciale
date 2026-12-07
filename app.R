# ========================================
# PROJET 1 : DASHBOARD COMMERCIAL
# VERSION FINALE - OPTIMISÉE
# ========================================

# 1. Charger les packages
library(shiny)
library(shinydashboard)
library(shinythemes)
library(tidyverse)
library(lubridate)
library(plotly)
library(DT)
library(janitor)
library(scales)

# 2. Charger les données (Version robuste avec parse_date_time)
cat("📥 Chargement des données...\n")

data <- read.csv("SuperStore.csv", stringsAsFactors = FALSE) |> 
  clean_names() |> 
  mutate(
    # Conversion des dates - Version la plus robuste
    order_date = parse_date_time(order_date, orders = c("mdy", "dmy", "ymd", "mdY")),
    ship_date = parse_date_time(ship_date, orders = c("mdy", "dmy", "ymd", "mdY")),
    
    # Conversion des nombres (avec gestion des virgules)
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
  # Supprimer les lignes sans date (optionnel - pour éviter les NA)
  filter(!is.na(order_date))

# Vérification
cat("✅ Données chargées :", nrow(data), "lignes\n")
cat("💰 CA total :", format(sum(data$sales, na.rm = TRUE), big.mark = " "), "€\n")
cat("📅 Période :", min(data$order_date, na.rm = TRUE), "à", max(data$order_date, na.rm = TRUE), "\n")

# 3. UI
ui <- dashboardPage(
  dashboardHeader(
    title = tags$div(
      tags$img(src = "https://www.r-project.org/logo/Rlogo.png", height = "30px"),
      "Dashboard Commercial"
    ),
    titleWidth = 300
  ),
  
  dashboardSidebar(
    width = 300,
    sidebarMenu(
      menuItem("Vue d'ensemble", tabName = "overview", icon = icon("dashboard")),
      menuItem("Analyse par catégorie", tabName = "category", icon = icon("tag")),
      menuItem("Analyse géographique", tabName = "geography", icon = icon("globe")),
      menuItem("Analyse temporelle", tabName = "time", icon = icon("calendar")),
      menuItem("Données", tabName = "data", icon = icon("table")),
      hr(),
      
      dateRangeInput("date_range", "Période",
                     start = min(data$order_date),
                     end = max(data$order_date)),
      
      selectInput("region_filter", "Région",
                  choices = c("Toutes", sort(unique(data$region)))),
      
      selectInput("category_filter", "Catégorie",
                  choices = c("Toutes", sort(unique(data$category))))
    )
  ),
  
  dashboardBody(
    tags$head(
      tags$style(HTML("
        .main-header .logo { 
          font-family: 'Arial Black', sans-serif; 
          font-weight: bold; 
        }
        .content-wrapper, .right-side { 
          background-color: #f4f4f4; 
        }
        .box { 
          border-radius: 10px; 
          box-shadow: 0 2px 5px rgba(0,0,0,0.1); 
        }
        .small-box { 
          border-radius: 10px; 
        }
      "))
    ),
    
    tabItems(
      # Onglet 1: Vue d'ensemble
      tabItem(tabName = "overview",
              fluidRow(
                valueBoxOutput("total_sales"),
                valueBoxOutput("total_profit"),
                valueBoxOutput("total_transactions")
              ),
              fluidRow(
                box(title = "CA par catégorie", 
                    width = 6, 
                    status = "primary", 
                    solidHeader = TRUE,
                    plotlyOutput("sales_by_category")),
                box(title = "CA par région", 
                    width = 6,
                    status = "success", 
                    solidHeader = TRUE,
                    plotlyOutput("sales_by_region"))
              ),
              fluidRow(
                box(title = "Évolution du CA", 
                    width = 12,
                    status = "info", 
                    solidHeader = TRUE,
                    plotlyOutput("sales_trend"))
              )
      ),
      
      # Onglet 2: Analyse par catégorie
      tabItem(tabName = "category",
              fluidRow(
                box(title = "Performance par catégorie",
                    width = 12,
                    status = "primary",
                    solidHeader = TRUE,
                    DTOutput("category_table"))
              ),
              fluidRow(
                box(title = "CA vs Profit par catégorie",
                    width = 12,
                    status = "info",
                    solidHeader = TRUE,
                    plotlyOutput("category_scatter"))
              )
      ),
      
      # Onglet 3: Analyse géographique
      tabItem(tabName = "geography",
              fluidRow(
                box(title = "CA par région",
                    width = 6,
                    status = "primary",
                    solidHeader = TRUE,
                    plotlyOutput("region_bar")),
                box(title = "Top pays",
                    width = 6,
                    status = "success",
                    solidHeader = TRUE,
                    plotlyOutput("top_countries"))
              ),
              fluidRow(
                box(title = "Performance par région",
                    width = 12,
                    status = "info",
                    solidHeader = TRUE,
                    DTOutput("region_table"))
              )
      ),
      
      # Onglet 4: Analyse temporelle
      tabItem(tabName = "time",
              fluidRow(
                box(title = "CA mensuel",
                    width = 6,
                    status = "primary",
                    solidHeader = TRUE,
                    plotlyOutput("monthly_sales")),
                box(title = "CA annuel",
                    width = 6,
                    status = "success",
                    solidHeader = TRUE,
                    plotlyOutput("yearly_sales"))
              ),
              fluidRow(
                box(title = "Saisonnalité",
                    width = 12,
                    status = "info",
                    solidHeader = TRUE,
                    plotlyOutput("seasonality"))
              )
      ),
      
      # Onglet 5: Données
      tabItem(tabName = "data",
              fluidRow(
                box(title = "Données filtrées",
                    width = 12,
                    status = "primary",
                    solidHeader = TRUE,
                    DTOutput("filtered_data"))
              )
      )
    )
  )
)

# 4. SERVER
server <- function(input, output, session) {
  
  # Données filtrées (réactives)
  filtered_data <- reactive({
    df <- data
    
    # Filtrer par date
    df <- df |> 
      filter(order_date >= input$date_range[1],
             order_date <= input$date_range[2])
    
    # Filtrer par région
    if (input$region_filter != "Toutes") {
      df <- df |> filter(region == input$region_filter)
    }
    
    # Filtrer par catégorie
    if (input$category_filter != "Toutes") {
      df <- df |> filter(category == input$category_filter)
    }
    
    df
  })
  
  # Value Boxes
  output$total_sales <- renderValueBox({
    total <- sum(filtered_data()$sales, na.rm = TRUE)
    valueBox(
      value = paste0(round(total / 1000, 0), " k€"),
      subtitle = "Chiffre d'affaires total",
      icon = icon("euro-sign"),
      color = "blue"
    )
  })
  
  output$total_profit <- renderValueBox({
    total <- sum(filtered_data()$profit, na.rm = TRUE)
    valueBox(
      value = paste0(round(total / 1000, 0), " k€"),
      subtitle = "Profit total",
      icon = icon("chart-line"),
      color = "green"
    )
  })
  
  output$total_transactions <- renderValueBox({
    valueBox(
      value = nrow(filtered_data()),
      subtitle = "Nombre de transactions",
      icon = icon("shopping-cart"),
      color = "yellow"
    )
  })
  
  # Graphiques
  output$sales_by_category <- renderPlotly({
    df <- filtered_data() |> 
      group_by(category) |> 
      summarise(CA = sum(sales, na.rm = TRUE)) |> 
      arrange(desc(CA))
    
    plot_ly(df, 
            x = ~reorder(category, -CA), 
            y = ~CA,
            type = "bar",
            marker = list(color = c("#3498db", "#2ecc71", "#f39c12", 
                                    "#e74c3c", "#9b59b6", "#1abc9c"))) |> 
      layout(title = "",
             xaxis = list(title = ""),
             yaxis = list(title = "CA (€)"))
  })
  
  output$sales_by_region <- renderPlotly({
    df <- filtered_data() |> 
      group_by(region) |> 
      summarise(CA = sum(sales, na.rm = TRUE)) |> 
      arrange(desc(CA))
    
    plot_ly(df, 
            x = ~reorder(region, -CA), 
            y = ~CA,
            type = "bar",
            marker = list(color = c("#e74c3c", "#f39c12", "#2ecc71", 
                                    "#3498db", "#9b59b6", "#1abc9c"))) |> 
      layout(title = "",
             xaxis = list(title = ""),
             yaxis = list(title = "CA (€)"))
  })
  
  output$sales_trend <- renderPlotly({
    df <- filtered_data() |> 
      group_by(month = floor_date(order_date, "month")) |> 
      summarise(CA = sum(sales, na.rm = TRUE))
    
    plot_ly(df, 
            x = ~month, 
            y = ~CA,
            type = "scatter",
            mode = "lines+markers",
            line = list(color = "#3498db", width = 3),
            marker = list(color = "#2980b9", size = 8)) |> 
      layout(title = "",
             xaxis = list(title = ""),
             yaxis = list(title = "CA (€)"))
  })
  
  output$category_scatter <- renderPlotly({
    df <- filtered_data() |> 
      group_by(category) |> 
      summarise(
        CA = sum(sales, na.rm = TRUE),
        Profit = sum(profit, na.rm = TRUE)
      )
    
    plot_ly(df, 
            x = ~CA, 
            y = ~Profit,
            type = "scatter",
            mode = "markers",
            text = ~category,
            hoverinfo = "text",
            marker = list(size = 20, color = "#e74c3c")) |> 
      layout(title = "",
             xaxis = list(title = "CA (€)"),
             yaxis = list(title = "Profit (€)"))
  })
  
  output$region_bar <- renderPlotly({
    df <- filtered_data() |> 
      group_by(region) |> 
      summarise(CA = sum(sales, na.rm = TRUE)) |> 
      arrange(desc(CA))
    
    plot_ly(df, 
            x = ~reorder(region, CA), 
            y = ~CA,
            type = "bar",
            orientation = "h",
            marker = list(color = "#2ecc71")) |> 
      layout(title = "",
             xaxis = list(title = "CA (€)"),
             yaxis = list(title = ""))
  })
  
  output$top_countries <- renderPlotly({
    df <- filtered_data() |> 
      group_by(country) |> 
      summarise(CA = sum(sales, na.rm = TRUE)) |> 
      arrange(desc(CA)) |> 
      head(10)
    
    plot_ly(df, 
            x = ~reorder(country, CA), 
            y = ~CA,
            type = "bar",
            orientation = "h",
            marker = list(color = "#f39c12")) |> 
      layout(title = "",
             xaxis = list(title = "CA (€)"),
             yaxis = list(title = ""))
  })
  
  output$monthly_sales <- renderPlotly({
    df <- filtered_data() |> 
      group_by(month = month(order_date, label = TRUE)) |> 
      summarise(CA = sum(sales, na.rm = TRUE))
    
    plot_ly(df, 
            x = ~month, 
            y = ~CA,
            type = "bar",
            marker = list(color = "#3498db")) |> 
      layout(title = "",
             xaxis = list(title = ""),
             yaxis = list(title = "CA (€)"))
  })
  
  output$yearly_sales <- renderPlotly({
    df <- filtered_data() |> 
      group_by(year = year(order_date)) |> 
      summarise(CA = sum(sales, na.rm = TRUE))
    
    plot_ly(df, 
            x = ~year, 
            y = ~CA,
            type = "bar",
            marker = list(color = "#e74c3c")) |> 
      layout(title = "",
             xaxis = list(title = ""),
             yaxis = list(title = "CA (€)"))
  })
  
  output$seasonality <- renderPlotly({
    df <- filtered_data() |> 
      mutate(month = month(order_date, label = TRUE)) |> 
      group_by(month) |> 
      summarise(
        CA_moyen = mean(sales, na.rm = TRUE),
        nb_transactions = n()
      )
    
    plot_ly(df, 
            x = ~month, 
            y = ~CA_moyen,
            type = "scatter",
            mode = "lines+markers",
            line = list(color = "#9b59b6", width = 3),
            marker = list(color = "#8e44ad", size = 8)) |> 
      layout(title = "",
             xaxis = list(title = ""),
             yaxis = list(title = "CA moyen (€)"))
  })
  
  # Tableaux
  output$category_table <- renderDT({
    filtered_data() |> 
      group_by(category) |> 
      summarise(
        CA = round(sum(sales, na.rm = TRUE), 0),
        Profit = round(sum(profit, na.rm = TRUE), 0),
        Marge = round(Profit / CA * 100, 1),
        Transactions = n(),
        `Panier moyen` = round(mean(sales, na.rm = TRUE), 2)
      ) |> 
      arrange(desc(CA)) |> 
      datatable(
        options = list(
          pageLength = 10,
          dom = 'Bfrtip'
        ),
        rownames = FALSE
      )
  })
  
  output$region_table <- renderDT({
    filtered_data() |> 
      group_by(region) |> 
      summarise(
        CA = round(sum(sales, na.rm = TRUE), 0),
        Profit = round(sum(profit, na.rm = TRUE), 0),
        Marge = round(Profit / CA * 100, 1),
        Transactions = n()
      ) |> 
      arrange(desc(CA)) |> 
      datatable(
        options = list(
          pageLength = 10,
          dom = 'Bfrtip'
        ),
        rownames = FALSE
      )
  })
  
  output$filtered_data <- renderDT({
    filtered_data() |> 
      select(order_id, order_date, customer_name, category, 
             segment, region, sales, profit) |> 
      datatable(
        options = list(
          pageLength = 20,
          scrollX = TRUE,
          dom = 'Bfrtip'
        ),
        rownames = FALSE
      )
  })
}


# 5. Lancer l'application
cat("\n🚀 Lancement du dashboard commercial...\n")
cat("📊 Adresse : http://127.0.0.1:4451\n")
cat("🛑 Pour arrêter : Ctrl + C dans la console\n\n")

# Sauvegarder votre dashboard
saveRDS(ui, "ui_dashboard.rds")
saveRDS(server, "server_dashboard.rds")

# Ou sauvegarder tout l'environnement
save.image("projet_commercial.RData")

# Lancer l'application
shinyApp(ui, server)