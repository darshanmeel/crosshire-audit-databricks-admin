-- Which clustering keys did Databricks choose?
-- Shows which clustering keys Databricks chose for a table, and which it had before.
-- Needs: SELECT on system.storage

SELECT end_time, catalog_name, schema_name, table_name,
       operation_metrics['old_clustering_columns'] AS old_keys,
       operation_metrics['new_clustering_columns'] AS new_keys,
       operation_metrics['has_column_selection_changed'] AS changed
FROM system.storage.predictive_optimization_operations_history
WHERE operation_type = 'AUTO_CLUSTERING_COLUMN_SELECTION'
ORDER BY end_time DESC;
