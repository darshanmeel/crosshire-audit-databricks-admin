-- Which tables exist, as one flat list?
-- Lists all tables with owner, type and the last change of the definition.
-- Needs: Any user; shows only what the user may see

SELECT table_catalog, table_schema, table_name, table_type, data_source_format, table_owner, created, last_altered
FROM system.information_schema.tables
WHERE table_catalog NOT IN ('system', 'samples')
  AND table_schema <> 'information_schema'
  AND table_type NOT IN ('VIEW', 'METRIC_VIEW')
ORDER BY table_catalog, table_schema, table_name;
