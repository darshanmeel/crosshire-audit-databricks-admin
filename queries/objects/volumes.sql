-- Which volumes exist, and who owns them?
-- Lists the volumes, the folders for files, with owner and place.
-- Needs: Any user; shows only what the user may see

SELECT volume_catalog, volume_schema, volume_name, volume_type, volume_owner, storage_location, created
FROM system.information_schema.volumes
ORDER BY volume_catalog, volume_schema, volume_name;
