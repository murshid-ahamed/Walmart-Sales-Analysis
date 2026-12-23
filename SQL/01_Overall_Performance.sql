-- =============================================================
-- 01. Overall Performance
-- Reconstructed query (PostgreSQL)
--
-- Question: What are the headline sales figures?
-- Grain: each row is one Store-Department-Week record,
-- not an individual customer transaction.
-- "Weekly sales" figures below are therefore per store,
-- per department, per week.
-- Negative values are kept (they may reflect net returns).
-- =============================================================

SELECT
    COUNT(*)                            AS total_records,
    COUNT(DISTINCT store)               AS total_stores,
    COUNT(DISTINCT dept)                AS total_departments,
    ROUND(SUM(weekly_sales)::numeric, 2) AS total_sales,
    ROUND(AVG(weekly_sales)::numeric, 2) AS avg_weekly_sales,
    ROUND(MAX(weekly_sales)::numeric, 2) AS highest_weekly_sales,
    ROUND(MIN(weekly_sales)::numeric, 2) AS lowest_weekly_sales
FROM public.walmart_sales;
