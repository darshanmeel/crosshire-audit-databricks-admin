-- Who owns our tables?
-- Counts how many tables each person or group owns.
-- Needs: Any user; shows only what the user may see

SELECT table_owner, COUNT(*) AS tables, COUNT(DISTINCT table_catalog, table_schema) AS schemas
FROM system.information_schema.tables
WHERE table_catalog NOT IN ('system', 'samples')
  AND table_schema <> 'information_schema'
GROUP BY table_owner
ORDER BY tables DESC;
