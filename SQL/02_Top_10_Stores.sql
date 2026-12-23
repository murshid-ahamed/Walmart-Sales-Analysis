-- =============================================================
-- 02. Top 10 Stores
-- Reconstructed query (PostgreSQL)
--
-- Question: Which stores have the highest total sales?
-- Grain: each row is one Store-Department-Week record,
-- not an individual customer transaction.
-- Sales are summed across all departments and weeks.
-- =============================================================

SELECT
    store,
    ROUND(SUM(weekly_sales)::numeric, 2) AS total_sales
FROM public.walmart_sales
GROUP BY store
ORDER BY total_sales DESC, store
LIMIT 10;
