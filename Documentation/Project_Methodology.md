# Project Methodology

## 1. Data collection
Walmart sales forecasting dataset from Kaggle: 421,570 training records, 45 stores, 81 departments.

## 2. Cleaning and transformation
Data was cleaned and transformed using Power Query.

## 3. Integration and preparation
Sales records, store attributes (type and size) and weekly external factors were combined into a single analysis table.

## 4. Database
Data was analysed in PostgreSQL using the table `public.walmart_sales`. See the [data dictionary](Data_Dictionary.md).

## 5. SQL analysis
The scripts in [`SQL/`](../SQL) are **reconstructed** versions; the original query files were not retained.

## 6. Dashboard (Power BI)
Three pages: Executive Overview, Store & Department Analysis, and Seasonality Analysis. The model uses a `walmart_sales` table with measures including Total Sales, Average Weekly Sales, Total Stores and Total Departments.

## 7. Insights
See [Business Insights](Business_Insights.md).
