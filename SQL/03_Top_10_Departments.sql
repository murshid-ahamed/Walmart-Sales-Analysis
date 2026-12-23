-- =============================================================
-- 03. Top 10 Departments
-- Reconstructed query (PostgreSQL)
--
-- Question: Which departments have the highest total sales?
-- Grain: each row is one Store-Department-Week record,
-- not an individual customer transaction.
-- Departments are identified by number only; the data has
-- no department names.
-- =============================================================

SELECT
    dept,
    ROUND(SUM(weekly_sales)::numeric, 2) AS total_sales
FROM public.walmart_sales
GROUP BY dept
ORDER BY total_sales DESC, dept
LIMIT 10;
