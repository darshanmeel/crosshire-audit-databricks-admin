-- Which tables feed this table, and which depend on it?
-- Shows which tables feed one table and which are filled from it. Put your table name into both filters.
-- Needs: SELECT on system.access

SELECT 'feeds it' AS direction, source_table_full_name AS other_table, entity_type AS moved_by, MAX(event_time) AS last_time
FROM system.access.table_lineage
WHERE event_date >= current_date() - INTERVAL 90 DAYS
  AND target_table_full_name = 'my_catalog.my_schema.my_table' AND source_table_full_name IS NOT NULL
GROUP BY ALL
UNION ALL
SELECT 'is filled from it', target_table_full_name, entity_type, MAX(event_time)
FROM system.access.table_lineage
WHERE event_date >= current_date() - INTERVAL 90 DAYS
  AND source_table_full_name = 'my_catalog.my_schema.my_table' AND target_table_full_name IS NOT NULL
GROUP BY ALL
ORDER BY direction, other_table;
