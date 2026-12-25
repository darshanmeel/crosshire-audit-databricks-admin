-- Who read this table?
-- Shows who read one table in the last 30 days. Put your table name into the filter.
-- Needs: SELECT on system.access

SELECT created_by AS user_name, entity_type AS read_with, COUNT(*) AS reads, MAX(event_time) AS last_read
FROM system.access.table_lineage
WHERE event_date >= current_date() - INTERVAL 30 DAYS
  AND source_table_full_name = 'my_catalog.my_schema.my_table'
GROUP BY created_by, entity_type
ORDER BY reads DESC;
