-- How many tables and views do we have, and of what type?
-- Counts tables and views per catalog, by type and file format.
-- Needs: Any user; shows only what the user may see

SELECT table_catalog, table_type, data_source_format, COUNT(*) AS tables
FROM system.information_schema.tables
WHERE table_catalog NOT IN ('system', 'samples')
  AND table_schema <> 'information_schema'
GROUP BY ALL
ORDER BY table_catalog, tables DESC;
