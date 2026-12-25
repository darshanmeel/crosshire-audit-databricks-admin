-- For which tables does Databricks do the upkeep?
-- Shows per schema for how many tables Databricks runs the upkeep by itself.
-- Needs: SELECT on system.storage

SELECT catalog_name, schema_name, COUNT(*) AS tables, COUNT_IF(predictive_optimization_enabled) AS with_upkeep
FROM (SELECT * FROM system.storage.table_metrics_history
      WHERE table_dropped_time IS NULL AND table_type = 'MANAGED'
      QUALIFY ROW_NUMBER() OVER (PARTITION BY table_id ORDER BY snapshot_date DESC) = 1)
GROUP BY catalog_name, schema_name
ORDER BY catalog_name, schema_name;
