-- Which tags do we use, and on how many objects?
-- Counts how many catalogs, schemas, tables and columns carry each tag.
-- Needs: Any user; shows only what the user may see

SELECT 'CATALOG' AS object_kind, tag_name, tag_value, COUNT(*) AS objects FROM system.information_schema.catalog_tags GROUP BY ALL
UNION ALL
SELECT 'SCHEMA', tag_name, tag_value, COUNT(*) FROM system.information_schema.schema_tags GROUP BY ALL
UNION ALL
SELECT 'TABLE', tag_name, tag_value, COUNT(*) FROM system.information_schema.table_tags GROUP BY ALL
UNION ALL
SELECT 'COLUMN', tag_name, tag_value, COUNT(*) FROM system.information_schema.column_tags GROUP BY ALL
UNION ALL
SELECT 'VOLUME', tag_name, tag_value, COUNT(*) FROM system.information_schema.volume_tags GROUP BY ALL
ORDER BY tag_name, tag_value, object_kind;
