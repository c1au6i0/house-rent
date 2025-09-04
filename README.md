# House Purchase vs Rent Scenario Dashboard

This project provides an **interactive Shiny Dashboard** to explore the
financial trade-offs between purchasing a house and renting.\
The app is based on a model originally developed in IDL by Andrea and
translated into R, allowing users to adjust parameters such as:

-   House price\
-   Down payment\
-   Monthly mortgage\
-   Rent\
-   Income and growth rate\
-   House appreciation rate\
-   Fund (investment) growth rate\
-   Property tax, maintenance, and condo fees

The app dynamically updates plots and tables, helping users visualize
long-term costs, asset growth, and expense/income ratios.

------------------------------------------------------------------------

## Features

-   **Interactive parameters** in the sidebar.\
-   **Three main plots**:
    1.  **Totals**: Grand total, patrimonio, cumulative rent, cumulative
        expenses.\
    2.  **Expenses**: Annual breakdown of house vs rent costs.\
    3.  **Ratios**: Expense/income and rent/income over time.\
-   **Data table**: View year-by-year values.

------------------------------------------------------------------------

## Installation

Clone or download this repository, then in R run:

``` r
install.packages(c("shiny", "shinydashboard", "ggplot2", "dplyr", "DT"))
shiny::runApp("path/to/app")
```

------------------------------------------------------------------------

## Usage

1.  Adjust financial parameters in the left sidebar.\
2.  Switch between tabs to see totals, expense components, ratios, or
    the detailed data table.\
3.  Compare long-term outcomes of buying vs renting, under different
    assumptions.

------------------------------------------------------------------------

## Acknowledgments

This app builds on a financial model for comparing house purchase vs
rent scenarios.\
Special thanks to **Andrea**, who developed the original model and
inspired this interactive version.
