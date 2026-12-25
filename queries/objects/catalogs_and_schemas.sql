-- Which catalogs and schemas exist, and who owns them?
-- Lists all schemas with owner and number of tables.
-- Needs: Any user; shows only what the user may see

SELECT s.catalog_name, s.schema_name, s.schema_owner, s.created, COUNT(t.table_name) AS tables
FROM system.information_schema.schemata s
LEFT JOIN system.information_schema.tables t ON t.table_catalog = s.catalog_name AND t.table_schema = s.schema_name
WHERE s.catalog_name <> 'system'
  AND s.schema_name <> 'information_schema'
GROUP BY ALL
ORDER BY s.catalog_name, s.schema_name;
