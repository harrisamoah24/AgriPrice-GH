# AgriPrice GH
### Agricultural Commodity Pricing & Procurement Intelligence in Ghana

## Project Overview

Food prices in Ghana vary across markets, regions and seasons. For businesses that purchase agricultural commodities, understanding these differences can help reduce procurement costs and improve purchasing decisions.

AgriPrice GH is an end-to-end data analytics project that explores agricultural commodity prices in Ghana from 2007 to 2026.

The project combines Python, SQL and Power BI to transform raw food price data into meaningful business insights and an interactive dashboard.

## Business Problem

Businesses, food processors and agricultural traders need to understand where and when to purchase commodities at favorable prices.

This project seeks to answer five main questions:

- How have agricultural commodity prices changed over time?
- Which markets offer relatively lower estimated prices?
- Which commodities experience the greatest price fluctuations?
- Are there recurring seasonal purchasing opportunities?
- How much could a business potentially save by sourcing from alternative markets?

## Dataset

The project uses the World Bank Real Time Food Prices dataset for Ghana.

| Dataset Information | Details |
|---|---|
| Country | Ghana |
| Period | 2007–2026 |
| Physical markets | 44 |
| Commodities | 10 |
| Raw records | 10,800 |
| Cleaned records | 105,600 |
| Data frequency | Monthly |
| Original price coverage | 13.22% |

The dataset contains both original price records and modeled price estimates.
## Data Source

## Data Source

This project uses the World Bank's Real Time Food Prices (RTFP) dataset for Ghana, covering 44 markets from 2007 to 2026.

**Dataset version:** December 14, 2026.

**Official citation:**

Andrée, B. P. J. (2021). Monthly food price estimates by product and market (Version 2026-12-14). GHA_2021_RTFP_v02_M. Washington, DC: World Bank Microdata Library. https://doi.org/10.48529/2ZH0-JF55

**Source:** https://microdata.worldbank.org/catalog/8646

### Data Usage and Licensing

The dataset of price estimates is published as open data. Its use and redistribution are subject to the World Bank's applicable dataset terms and conditions.

The data has been cleaned, transformed and analyzed independently for this portfolio project.

The source dataset is licensed under the [Creative Commons Attribution 4.0 International License (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/), subject to the [World Bank's additional Terms of Use for Datasets](https://www.worldbank.org/en/about/legal/terms-of-use-for-datasets) and any applicable dataset-specific restrictions.

These attribution and usage requirements also apply to redistribution of the source data and its adaptations.

### Disclaimer

The dataset includes modeled price estimates and is provided without guarantees of accuracy or completeness. The findings are intended for analytical and educational purposes.

This independent portfolio project is not affiliated with or endorsed by the World Bank.
## Tools and Technologies

- **Python:** Data cleaning, transformation and exploratory data analysis.
- **Pandas and NumPy:** Data manipulation and numerical analysis.
- **Matplotlib and Seaborn:** Data visualization.
- **Jupyter Notebook:** Documenting the analytical process.
- **SQL Server:** Data validation, business queries and reusable analytical views.
- **Power BI:** Interactive dashboards, DAX calculations and geographical analysis.
- **Microsoft Excel and Word:** Data dictionary and project documentation.

## Project Workflow

Raw Data → Data Cleaning → SQL & Exploratory Data Analysis → Power BI Dashboard → Business Insights → Documentation

## Data Cleaning and Preparation

The original dataset required restructuring before it could be used effectively for analysis.

The preparation process involved:

- Standardizing column names and date formats.
- Checking for missing values and duplicate records.
- Separating aggregate market records from physical markets.
- Transforming the dataset from wide to long format.
- Converting commodity prices into standardized units.
- Distinguishing original prices from modeled estimates.
- Preparing a cleaned dataset for SQL and Power BI.

## Exploratory Data Analysis

Python was used to investigate historical price movements, market differences, commodity price volatility and seasonal patterns.

The analysis also included a procurement scenario to demonstrate how price differences between markets could translate into potential business savings.

## SQL Analysis

SQL Server was used to validate the cleaned dataset and answer business questions.

The SQL analysis included:

- Data quality and duplicate checks.
- Identification of lower-priced markets.
- Commodity price rankings.
- Year-over-year price comparisons.
- Original price coverage analysis.
- Creation of reusable analytical views.

## Power BI Dashboard

The interactive dashboard consists of three main pages designed to support agricultural procurement decisions.

### 1. Executive Overview

Provides a summary of commodity prices, market coverage, historical price trends and the five lowest-priced markets.

![Executive Overview](05_Dashboard/screenshots/01_Executive_Overview.png)

### 2. Market Intelligence

Helps users compare estimated prices across markets and regions through an interactive geographical map and market ranking table.

![Market Intelligence](05_Dashboard/screenshots/02_Market_Intelligence.png)

### 3. Price Trends & Seasonality

Explores monthly price movements, seasonal purchasing patterns and year-over-year price changes.

![Price Trends and Seasonality](05_Dashboard/screenshots/03_Price_Trends_Seasonality.png)

A hidden data validation page was also created to support calculation checks.
.

## Key Findings

### Commodity Price Volatility

Between 2022 and 2026, tomatoes recorded monthly price volatility of approximately 17.04%, compared with 4.13% for cassava.

This suggests that businesses purchasing tomatoes may need more flexible procurement strategies to manage price fluctuations.

### Seasonal Purchasing Opportunities

October recorded below-average maize prices in four out of five years between 2022 and 2026.

This suggests a potential purchasing opportunity, although historical patterns do not guarantee future prices.

### Geographical Price Differences

Estimated commodity prices varied considerably across Ghanaian markets. Several northern markets appeared among the lower-priced maize sourcing locations.

These differences highlight the importance of comparing markets rather than relying exclusively on local suppliers.

### Procurement Cost Savings

A hypothetical procurement scenario compared purchasing 10,000 kg of maize in Accra and Yendi.

After accounting for an assumed additional logistics cost of GHS 8,000, the analysis indicated potential savings of approximately GHS 16,870, equivalent to 30.60%.

These are estimated savings under specific assumptions, not actual realized business savings.

## Business Recommendations

- Compare prices across multiple markets before making large purchasing decisions.
- Use historical seasonal patterns to support procurement planning.
- Consider alternative sourcing locations when potential savings exceed transportation and other associated costs.
- Monitor highly volatile commodities more frequently.
- Verify estimated prices with actual suppliers before making purchasing commitments.

## Data Limitations

Approximately 86.78% of the cleaned dataset does not contain original price observations.

As a result, the analysis relies heavily on modeled price estimates. These estimates are useful for identifying patterns and exploring potential opportunities but should not be treated as confirmed market quotations.

Seasonal findings describe historical behavior rather than predict future prices.

The procurement scenario also depends on assumed logistics costs and does not account for every commercial risk.

## Project Structure

```text
AgriPrice-GH/
├── 01_Raw_Data/
├── 02_Cleaned_Data/
├── 03_SQL/
├── 04_Python/
├── 05_Dashboard/
│   ├── screenshots/
│   └── reports/
├── 06_Documentation/
│   └── Visualizations/
├── 07_Deployment/
└── README.md
```

## How to Explore This Project

Start with the dashboard screenshots in the `05_Dashboard` folder for a visual overview.

The Python notebooks and SQL scripts provide a more detailed look at the analytical process.

Additional documentation, including the data dictionary and technical documentation, explains the methodology, calculations and limitations.

## Conclusion

AgriPrice GH demonstrates how data analytics can support agricultural procurement and market intelligence in Ghana.

Through data cleaning, statistical exploration, SQL analysis and interactive visualization, the project shows how complex datasets can be transformed into practical business insights.

The goal is not simply to visualize food prices, but to demonstrate how data can help businesses make better-informed purchasing decisions.

## Future Improvements

- Integrate more recent observed market prices.
- Incorporate transportation and storage costs.
- Develop commodity price forecasting models.
- Automate data updates and dashboard refreshes.

## Author

**Harris Nana Ekow Eisifie Amoah**

Data Analytics Portfolio Project

*Turning data into practical business insights.*