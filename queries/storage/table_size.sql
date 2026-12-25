-- How big is each table, and how many files does it have?
-- Lists the tables by size, with the number of files.
-- Needs: SELECT on system.storage

SELECT catalog_name, schema_name, table_name, table_type, ROUND(active_bytes / POWER(1024, 3), 2) AS live_gb,
       ROUND(total_bytes / POWER(1024, 3), 2) AS total_gb, active_files AS files, snapshot_date
FROM system.storage.table_metrics_history
WHERE table_dropped_time IS NULL
QUALIFY ROW_NUMBER() OVER (PARTITION BY table_id ORDER BY snapshot_date DESC) = 1
ORDER BY total_gb DESC;
