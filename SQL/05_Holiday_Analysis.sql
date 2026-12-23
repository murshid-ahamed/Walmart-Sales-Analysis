-- =============================================================
-- 05. Holiday Analysis
-- Reconstructed query (PostgreSQL)
--
-- Question: How does average weekly sales differ between
-- holiday and non-holiday weeks?
-- Grain: each row is one Store-Department-Week record,
-- not an individual customer transaction.
-- This is an observed association. It does not show that
-- holidays cause the difference.
-- Assumes isholiday is BOOLEAN.
-- =============================================================

WITH averages AS (
    SELECT
        AVG(weekly_sales::numeric) FILTER (WHERE isholiday)     AS holiday_avg,
        AVG(weekly_sales::numeric) FILTER (WHERE NOT isholiday) AS non_holiday_avg
    FROM public.walmart_sales
)
SELECT
    ROUND(holiday_avg, 2)     AS holiday_avg_weekly_sales,
    ROUND(non_holiday_avg, 2) AS non_holiday_avg_weekly_sales,
    ROUND((holiday_avg - non_holiday_avg)
          / NULLIF(non_holiday_avg, 0) * 100, 2) AS pct_difference
FROM averages;
