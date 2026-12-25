-- Which model serving endpoints exist, and who made them?
-- Lists the model endpoints, what they serve and who made them.
-- Needs: SELECT on system.serving

SELECT workspace_id, endpoint_name, served_entity_name, entity_type, entity_name, entity_version, task, created_by, change_time
FROM system.serving.served_entities
WHERE endpoint_delete_time IS NULL
QUALIFY ROW_NUMBER() OVER (PARTITION BY workspace_id, endpoint_id, served_entity_name ORDER BY change_time DESC) = 1
ORDER BY endpoint_name;
