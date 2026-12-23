# Walmart Sales Performance & Business Intelligence Dashboard

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-SQL-336791?logo=postgresql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard-F2C811)
![Excel](https://img.shields.io/badge/Excel-Data%20Prep-217346)
![License](https://img.shields.io/badge/License-MIT-green)

An end-to-end data analysis of weekly Walmart sales: preparation in Power Query, analysis in PostgreSQL and reporting in a three-page Power BI dashboard.

## Project overview
The project examines 421,570 weekly records from 45 stores and 81 departments, from February 2010 to October 2012.

## Business problem
Retail managers need to know where sales are concentrated, how they change over time and how they differ between store types and holiday weeks.

## Objectives
- Measure overall sales performance
- Rank stores and departments
- Track the monthly sales trend
- Compare holiday with non-holiday weeks, and store types A, B and C

## Tools
| Tool | Use |
|---|---|
| Microsoft Excel | Data preparation |
| Power Query | Cleaning and transformation |
| PostgreSQL / SQL | Business analysis |
| Power BI | Dashboard and reporting |

## Dataset
Walmart sales forecasting dataset (Kaggle). Each row is a **Store–Department–Week** record, not a customer or product transaction. The raw data files are not included. See the [data dictionary](Documentation/Data_Dictionary.md).

## Data cleaning
Data was cleaned, transformed and combined before analysis. See the [methodology](Documentation/Project_Methodology.md).

## SQL analysis
The queries are reconstructed from the analysis requirements; the original files were not retained.

| Script | Question |
|---|---|
| [Overall performance](SQL/01_Overall_Performance.sql) | What are the headline figures? |
| [Top 10 stores](SQL/02_Top_10_Stores.sql) | Which stores sell most? |
| [Top 10 departments](SQL/03_Top_10_Departments.sql) | Which departments sell most? |
| [Monthly trend](SQL/04_Monthly_Sales_Trend.sql) | How do sales change by month? |
| [Holiday analysis](SQL/05_Holiday_Analysis.sql) | How do holiday weeks compare? |
| [Store type analysis](SQL/06_Store_Type_Analysis.sql) | How do store types compare? |

## Key performance indicators
| Total sales | Stores | Departments | Average weekly sales |
|:---:|:---:|:---:|:---:|
| 6.74bn | 45 | 81 | 15,981.26 |

## Key insights
- **Store 20** leads with 301.4M in sales, closely followed by Store 4 with 299.5M.
- **Department 92** is the top department with 483.9M.
- **Type A** stores account for 4.33bn of total sales.
- **Holiday weeks** average about 7.13% higher than non-holiday weeks. This is an association, not proof of cause.

Full figures: [Business Insights](Documentation/Business_Insights.md).

## Dashboard

### Executive Overview
Headline KPIs, monthly trend, store type totals and holiday comparison.

![Executive Overview](Screenshots/Executive_Overview.png)

### Store & Department Analysis
Top 10 stores and departments, total and average sales by store type, with store type and date slicers.

![Store and Department Analysis](Screenshots/Store_Department_Analysis.png)

### Seasonality Analysis
Monthly trend, holiday comparison, and store-level scatter plots of temperature and fuel price against average weekly sales, with year and holiday slicers.

![Seasonality Analysis](Screenshots/Seasonality_Analysis.png)

## Workflow
```mermaid
flowchart LR
  A[Data collection] --> B[Power Query cleaning] --> C[Integration] --> D[PostgreSQL] --> E[SQL analysis] --> F[Power BI] --> G[Insights]
```

## Repository structure
```text
Walmart-Sales-Analysis/
├── Dashboard/        Power BI file and PDF export
├── SQL/              Six analysis scripts
├── Screenshots/      Dashboard page images
├── Documentation/    Methodology, insights, data dictionary
├── .gitignore
├── LICENSE
└── README.md
```

## How to explore
1. **Quick view:** open the [dashboard PDF](Dashboard/Walmart_Sales_Dashboard.pdf).
2. **Interactive:** download the [Power BI file](Dashboard/Walmart_Sales_Performance_Dashboard.pbix) and open it in Power BI Desktop.
3. **SQL:** download the dataset from Kaggle, prepare the `public.walmart_sales` table as in the data dictionary, then run the scripts.

## Limitations
- No customer-level or product-level transaction data; departments are numbers only.
- Data ends in October 2012.
- Monthly totals are affected by whether a month has four or five reporting weeks.
- Comparisons are descriptive and do not establish cause.

## Future improvements
- Sales per store and per unit of store size
- Year-over-year comparison using matching periods
- Analysis of individual holidays and markdowns
- Sales forecasting

## Author
**Murshid Ahamed**
GitHub: [murshid-ahamed] · LinkedIn: [www.linkedin.com/in/murshidahamed01]

---
*Independent portfolio project, not affiliated with or endorsed by Walmart. The Walmart name and logo belong to their owner. The MIT License covers this project's code and documentation, not the dataset or trademarks.*
