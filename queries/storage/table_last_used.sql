-- When was each table last read or written?
-- Shows for each table when it was last read and last written, within the last 90 days.
-- Needs: SELECT on system.access

SELECT t.table_catalog, t.table_schema, t.table_name, t.table_owner, r.last_read, w.last_write
FROM system.information_schema.tables t
LEFT JOIN (SELECT source_table_full_name AS full_name, MAX(event_time) AS last_read FROM system.access.table_lineage
           WHERE event_date >= current_date() - INTERVAL 90 DAYS GROUP BY source_table_full_name) r
       ON r.full_name = t.table_catalog || '.' || t.table_schema || '.' || t.table_name
LEFT JOIN (SELECT target_table_full_name AS full_name, MAX(event_time) AS last_write FROM system.access.table_lineage
           WHERE event_date >= current_date() - INTERVAL 90 DAYS GROUP BY target_table_full_name) w
       ON w.full_name = t.table_catalog || '.' || t.table_schema || '.' || t.table_name
WHERE t.table_type IN ('MANAGED', 'EXTERNAL')
  AND t.table_catalog NOT IN ('system', 'samples')
ORDER BY r.last_read NULLS FIRST, w.last_write NULLS FIRST;
