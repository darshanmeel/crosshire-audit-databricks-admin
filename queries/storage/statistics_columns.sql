-- For which columns did Databricks collect statistics?
-- Shows for which columns Databricks collected statistics, so that queries can skip files.
-- Needs: SELECT on system.storage

SELECT end_time, catalog_name, schema_name, table_name,
       operation_metrics['added_data_skipping_columns'] AS added,
       operation_metrics['removed_data_skipping_columns'] AS removed,
       operation_metrics['new_data_skipping_columns'] AS now_with_statistics
FROM system.storage.predictive_optimization_operations_history
WHERE operation_type = 'DATA_SKIPPING_COLUMN_SELECTION'
ORDER BY end_time DESC;
