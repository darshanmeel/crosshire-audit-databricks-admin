-- Which tables were clustered?
-- Shows which tables Databricks clustered in the last 30 days, and how much data it rewrote.
-- Needs: SELECT on system.storage

SELECT catalog_name, schema_name, table_name, COUNT(*) AS times,
       SUM(CAST(operation_metrics['number_of_clustered_files'] AS BIGINT)) AS files_written,
       ROUND(SUM(CAST(operation_metrics['amount_of_clustered_data_bytes'] AS BIGINT)) / POWER(1024, 3), 2) AS gb_written
FROM system.storage.predictive_optimization_operations_history
WHERE start_time >= current_date() - INTERVAL 30 DAYS
  AND operation_type = 'CLUSTERING'
GROUP BY catalog_name, schema_name, table_name
ORDER BY gb_written DESC;
