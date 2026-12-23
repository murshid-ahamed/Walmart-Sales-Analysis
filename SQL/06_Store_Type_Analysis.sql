-- =============================================================
-- 06. Store Type Analysis
-- Reconstructed query (PostgreSQL)
--
-- Question: How do sales compare across store types?
-- Grain: each row is one Store-Department-Week record,
-- not an individual customer transaction.
-- Types have different numbers of stores, so read total
-- sales together with store_count.
-- avg_weekly_sales is per Store-Department-Week record,
-- not per store.
-- =============================================================

SELECT
    type                                 AS store_type,
    COUNT(DISTINCT store)                AS store_count,
    ROUND(SUM(weekly_sales)::numeric, 2) AS total_sales,
    ROUND(AVG(weekly_sales)::numeric, 2) AS avg_weekly_sales
FROM public.walmart_sales
GROUP BY type
ORDER BY total_sales DESC;
