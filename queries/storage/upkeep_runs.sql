-- What upkeep did Databricks run, and did it work?
-- Lists the upkeep that Databricks ran per table in the last 30 days, with result and usage.
-- Needs: SELECT on system.storage

SELECT catalog_name, schema_name, table_name, operation_type, operation_status, COUNT(*) AS times,
       ROUND(SUM(usage_quantity), 2) AS usage, MAX(end_time) AS last_time
FROM system.storage.predictive_optimization_operations_history
WHERE start_time >= current_date() - INTERVAL 30 DAYS
GROUP BY ALL
ORDER BY usage DESC;
