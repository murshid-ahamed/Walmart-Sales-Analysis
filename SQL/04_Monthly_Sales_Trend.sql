-- =============================================================
-- 04. Monthly Sales Trend
-- Reconstructed query (PostgreSQL)
--
-- Question: How do total sales change from month to month?
-- Grain: each row is one Store-Department-Week record,
-- not an individual customer transaction.
--
-- Months contain different numbers of reporting weeks
-- (usually 4 or 5), which affects monthly totals. Compare
-- weeks_in_month and avg_sales_per_week before reading a
-- rise or fall as a change in demand.
-- =============================================================

SELECT
    DATE_TRUNC('month', date)::date      AS sales_month,
    COUNT(DISTINCT date)                 AS weeks_in_month,
    ROUND(SUM(weekly_sales)::numeric, 2) AS total_sales,
    ROUND(SUM(weekly_sales)::numeric
          / COUNT(DISTINCT date), 2)     AS avg_sales_per_week
FROM public.walmart_sales
GROUP BY sales_month
ORDER BY sales_month;
