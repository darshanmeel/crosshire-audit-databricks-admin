-- Which sensitive columns have no mask?
-- Lists columns with personal data found by Databricks that have no mask.
-- Needs: SELECT on system.data_classification

SELECT DISTINCT c.catalog_name, c.schema_name, c.table_name, c.column_name, c.class_tag
FROM system.data_classification.results c
LEFT ANTI JOIN system.information_schema.column_masks m
  ON m.table_catalog = c.catalog_name AND m.table_schema = c.schema_name
 AND m.table_name = c.table_name AND m.column_name = c.column_name
WHERE c.confidence = 'HIGH'
  AND c.class_tag IS NOT NULL
ORDER BY c.catalog_name, c.schema_name, c.table_name, c.column_name;
