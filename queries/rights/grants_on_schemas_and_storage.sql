-- Who has rights on schemas, connections and storage?
-- Lists the rights on schemas, connections, credentials and storage locations.
-- Needs: Any user; shows only what the user may see

SELECT 'SCHEMA' AS object_kind, catalog_name || '.' || schema_name AS object_name, grantee, privilege_type
FROM system.information_schema.schema_privileges
UNION ALL
SELECT 'CONNECTION', connection_name, grantee, privilege_type FROM system.information_schema.connection_privileges
UNION ALL
SELECT 'CREDENTIAL', credential_name, grantee, privilege_type FROM system.information_schema.credential_privileges
UNION ALL
SELECT 'STORAGE LOCATION', external_location_name, grantee, privilege_type FROM system.information_schema.external_location_privileges
ORDER BY object_kind, object_name, grantee;
