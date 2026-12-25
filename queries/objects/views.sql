-- Which views exist?
-- Lists the views and materialized views with owner.
-- Needs: Any user; shows only what the user may see

SELECT table_catalog, table_schema, table_name AS view_name, table_type, table_owner, created, last_altered
FROM system.information_schema.tables
WHERE table_type IN ('VIEW', 'MATERIALIZED_VIEW')
  AND table_catalog NOT IN ('system', 'samples')
  AND table_schema <> 'information_schema'
ORDER BY table_catalog, table_schema, view_name;
