-- Who has which right on tables and catalogs?
-- Counts the rights of each person or group on tables and catalogs.
-- Needs: Any user; shows only what the user may see

SELECT 'TABLE' AS object_kind, grantee, privilege_type, COUNT(*) AS objects
FROM system.information_schema.table_privileges
WHERE inherited_from IS NULL OR inherited_from = 'NONE'
GROUP BY ALL
UNION ALL
SELECT 'CATALOG', grantee, privilege_type, COUNT(*)
FROM system.information_schema.catalog_privileges
GROUP BY ALL
ORDER BY objects DESC;
