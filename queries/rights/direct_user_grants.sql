-- Which rights go straight to a person, not to a group?
-- Lists table rights given straight to a person.
-- Needs: Any user; shows only what the user may see

SELECT grantee AS user_name, table_catalog, table_schema, privilege_type, COUNT(*) AS tables
FROM system.information_schema.table_privileges
WHERE grantee LIKE '%@%'
  AND (inherited_from IS NULL OR inherited_from = 'NONE')
GROUP BY ALL
ORDER BY tables DESC;
