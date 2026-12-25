-- Which job, pipeline or notebook writes each table?
-- Shows which job, pipeline, notebook or query writes to which table.
-- Needs: SELECT on system.access

SELECT target_table_full_name AS table_name, entity_type AS written_by, entity_id, COUNT(*) AS times, MAX(event_time) AS last_write
FROM system.access.table_lineage
WHERE event_date >= current_date() - INTERVAL 30 DAYS
  AND target_table_full_name IS NOT NULL
GROUP BY ALL
ORDER BY table_name, times DESC;
