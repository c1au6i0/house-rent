# app.R
library(shiny)
library(shinydashboard)
library(ggplot2)
library(dplyr)

ui <- dashboardPage(
  dashboardHeader(title = "Buy vs Rent"),
  dashboardSidebar(
    sidebarMenu(
      menuItem("Parameters", tabName = "params", icon = icon("sliders-h")),
      numericInput("price", "House Price", value = 500000, min = 100000, step = 10000),
      numericInput("downpayment", "Downpayment", value = 60000, min = 0, step = 5000),
      numericInput("mortgage", "Monthly Mortgage", value = 2750, min = 500, step = 100),
      numericInput("rent", "Monthly Rent", value = 2000, min = 500, step = 100),
      numericInput("income", "Annual Income (current)", value = 12000*12, min = 10000, step = 5000),
      numericInput("growth_income", "Income Growth Rate", value = 0.025, step = 0.005),
      numericInput("growth_house", "House Growth (net)", value = 0.04, step = 0.005),
      numericInput("funds_rate", "Investment (Funds) Rate", value = 0.05, step = 0.005),
      numericInput("condo", "Annual Condo Fees", value = 0, step = 500),
      numericInput("maintenance", "Maintenance %", value = 0.01, step = 0.005)
    )
  ),
  dashboardBody(
    tabsetPanel(
      tabPanel("Totals",
               plotOutput("plot1"),
               dataTableOutput("table")),
      tabPanel("Expenses",
               plotOutput("plot2")),
      tabPanel("Ratios",
               plotOutput("plot3"))
    )
  )
)

server <- function(input, output, session) {

  results <- reactive({
    years <- 0:40
    # --- parameters ---
    price <- input$price
    mortgage_month <- input$mortgage
    rent_month <- input$rent
    income0 <- input$income
    growth_income <- input$growth_income
    growth_house <- input$growth_house
    funds_rate <- input$funds_rate
    downpayment <- input$downpayment
    condo <- input$condo
    maint <- input$maintenance

    # --- derived values ---
    income <- income0 * (1 + growth_income)^years
    house_value <- price * (1 + growth_house)^years
    residual_mortgage <- pmax(price - price * years/30, 0)
    patrimonio <- house_value - residual_mortgage

    property_tax <- house_value * 0.026
    maintenance <- price * (1 + 0.05)^years * (years^(1/3)) * maint
    mortgage_year <- c(downpayment, rep(mortgage_month*12,30), rep(0,10))
    condo_fee <- c(0, condo * (1 + 0.05)^years[-1])

    total_expenses <- mortgage_year + maintenance + condo_fee + property_tax
    cum_expenses <- cumsum(total_expenses)

    rent <- rent_month*12 * (1+0.025)^years
    cum_rent <- cumsum(rent)

    grand_total <- cum_rent + patrimonio - cum_expenses

    data.frame(year = years,
               income, house_value, residual_mortgage, patrimonio,
               total_expenses, cum_expenses,
               rent, cum_rent, grand_total)
  })

  output$plot1 <- renderPlot({
    df <- results()
    ggplot(df, aes(x=year)) +
      geom_line(aes(y=grand_total, color="Grand Total"), size=1.2) +
      geom_line(aes(y=patrimonio, color="Patrimonio"), size=1) +
      geom_line(aes(y=cum_rent, color="Cumulative Rent"), size=1) +
      geom_line(aes(y=cum_expenses, color="Cumulative Expenses"), size=1) +
      theme_minimal() + labs(y="Dollars", color="")
  })

  output$plot2 <- renderPlot({
    df <- results()
    ggplot(df, aes(x=year)) +
      geom_line(aes(y=total_expenses, color="Annual Expenses")) +
      geom_line(aes(y=rent, color="Annual Rent")) +
      theme_minimal() + labs(y="Dollars", color="")
  })

  output$plot3 <- renderPlot({
    df <- results()
    ggplot(df, aes(x=year)) +
      geom_line(aes(y=total_expenses/income, color="Expenses/Income")) +
      geom_line(aes(y=rent/income, color="Rent/Income")) +
      theme_minimal() + labs(y="Ratio", color="")
  })

  output$table <- renderDataTable({
    results()
  })
}

shinyApp(ui, server)
