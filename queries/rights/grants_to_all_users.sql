-- What can every user in the account see or change?
-- Lists the rights of the group that contains every user of the account.
-- Needs: Any user; shows only what the user may see

SELECT 'CATALOG' AS object_kind, catalog_name AS object_name, privilege_type
FROM system.information_schema.catalog_privileges
WHERE grantee IN ('account users', 'users')
UNION ALL
SELECT 'SCHEMA', catalog_name || '.' || schema_name, privilege_type
FROM system.information_schema.schema_privileges
WHERE grantee IN ('account users', 'users')
UNION ALL
SELECT 'TABLE', table_catalog || '.' || table_schema || '.' || table_name, privilege_type
FROM system.information_schema.table_privileges
WHERE grantee IN ('account users', 'users')
ORDER BY object_kind, object_name, privilege_type;
