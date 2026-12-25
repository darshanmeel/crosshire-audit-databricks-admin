-- How much space did VACUUM free?
-- Shows how many files and gigabytes VACUUM removed per table in the last 30 days.
-- Needs: SELECT on system.storage

SELECT catalog_name, schema_name, table_name, COUNT(*) AS times,
       SUM(CAST(operation_metrics['number_of_deleted_files'] AS BIGINT)) AS files_removed,
       ROUND(SUM(CAST(operation_metrics['amount_of_data_deleted_bytes'] AS BIGINT)) / POWER(1024, 3), 2) AS gb_removed
FROM system.storage.predictive_optimization_operations_history
WHERE start_time >= current_date() - INTERVAL 30 DAYS
  AND operation_type = 'VACUUM'
GROUP BY catalog_name, schema_name, table_name
ORDER BY gb_removed DESC;
