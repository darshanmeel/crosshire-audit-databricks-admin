-- Which Databricks products do we use, and how much?
-- Shows which Databricks products were used in the last 30 days, and how much.
-- Needs: SELECT on system.billing

SELECT billing_origin_product AS product, usage_unit, ROUND(SUM(usage_quantity), 2) AS quantity, COUNT(DISTINCT workspace_id) AS workspaces
FROM system.billing.usage
WHERE usage_date >= current_date() - INTERVAL 30 DAYS
GROUP BY billing_origin_product, usage_unit
ORDER BY quantity DESC;
