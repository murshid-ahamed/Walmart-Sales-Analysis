# Project Methodology

> Items marked **[CONFIRM]** could not be verified from the project files. Edit or delete them before publishing.

## 1. Data collection
Walmart sales forecasting dataset from Kaggle: 421,570 training records, 45 stores, 81 departments.

## 2. Cleaning and transformation (Power Query)
**[CONFIRM]** Replace this list with the steps you actually applied:
- Set data types for dates, numbers and the holiday flag
- Handling of missing markdown values
- Handling of negative weekly sales
- Duplicate checks

## 3. Integration and preparation
The analysis table combines sales, store attributes (type, size) and weekly external factors.
**[CONFIRM]** Join keys and tool used (typically `store` for attributes, `store` + `date` for factors). Describe how Excel was used.

## 4. Database
Data was analysed in PostgreSQL using the table `public.walmart_sales`. See the [data dictionary](Data_Dictionary.md).

## 5. SQL analysis
The scripts in [`SQL/`](../SQL) are **reconstructed** versions; the original query files were not retained.

## 6. Dashboard (Power BI)
Three pages: Executive Overview, Store & Department Analysis, and Seasonality Analysis. The model uses a `walmart_sales` table with measures including Total Sales, Average Weekly Sales, Total Stores and Total Departments.

## 7. Insights
See [Business Insights](Business_Insights.md).
