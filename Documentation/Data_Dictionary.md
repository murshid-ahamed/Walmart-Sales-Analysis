# Data Dictionary

**Table:** `public.walmart_sales`
**Grain:** one row per Store–Department–Week. There is no customer-level or product-level transaction data.
**Source:** Walmart sales forecasting dataset (Kaggle).

Types are the expected PostgreSQL types; check them against your database.

| Column | Expected type | Description |
|---|---|---|
| `store` | integer | Anonymised store number |
| `dept` | integer | Anonymised department number |
| `date` | date | Week of the sales record |
| `weekly_sales` | numeric | Sales for that department in that store and week; can be negative |
| `isholiday` | boolean | Whether the week is flagged as a holiday week |
| `temperature` | numeric | Average temperature in the region (°F) |
| `fuel_price` | numeric | Fuel price in the region |
| `markdown1`–`markdown5` | numeric | Anonymised promotional markdowns; often missing |
| `cpi` | numeric | Consumer Price Index |
| `unemployment` | numeric | Unemployment rate |
| `type` | text | Store type: A, B or C |
| `size` | integer | Store size |
