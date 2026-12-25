-- Where does this column go?
-- Shows into which columns one column was copied or used. Put in your table and column.
-- Needs: SELECT on system.access

SELECT target_table_full_name, target_column_name, entity_type AS moved_by, COUNT(*) AS times, MAX(event_time) AS last_time
FROM system.access.column_lineage
WHERE event_date >= current_date() - INTERVAL 90 DAYS
  AND source_table_full_name = 'my_catalog.my_schema.my_table'
  AND source_column_name = 'my_column'
  AND target_table_full_name IS NOT NULL
GROUP BY ALL
ORDER BY times DESC;
